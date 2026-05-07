#!/usr/bin/env python3
"""Generate correlated random phi_ref_ic directly on an Exodus mesh."""

from __future__ import annotations

import argparse
import shutil
from pathlib import Path

import numpy as np
from scipy.io import netcdf_file


DEFAULT_PHI0 = 0.08
DEFAULT_APHI = 0.01
DEFAULT_SEED = 12345
DEFAULT_NMODES = 3000
CLIP_MIN = 0.0
CLIP_MAX = 0.90
WHITE_THRESHOLD_MM = 0.005


def _decode_name(row: np.ndarray) -> str:
    return "".join(ch.decode() if isinstance(ch, bytes) else str(ch) for ch in row).strip("\x00").strip()


def _find_phi_var(ds) -> tuple[str, str]:
    raw_names = ds.variables["name_nod_var"].data
    names = [_decode_name(row) for row in raw_names]
    for idx, name in enumerate(names, start=1):
        if "phi_ref" in name.lower():
            return name, f"vals_nod_var{idx}"
    raise RuntimeError(f"phi_ref_ic not found. Available nodal vars: {names}")


def _rescale(phi_raw: np.ndarray, phi0: float, aphi: float) -> np.ndarray:
    mu = float(np.mean(phi_raw))
    centered = phi_raw - mu
    extreme = float(np.max(np.abs(centered)))
    if extreme < 1e-15:
        phi = np.full_like(phi_raw, phi0)
    else:
        # Preserve the exact mean while mapping the realized largest deviation
        # to +/- aphi. The opposite tail may land slightly inside the bound.
        phi = phi0 + aphi * centered / extreme
    return np.clip(phi, CLIP_MIN, CLIP_MAX)


def _generate_white(n_nodes: int, rng: np.random.Generator) -> np.ndarray:
    half = n_nodes // 2
    vals = rng.standard_normal(half)
    if n_nodes % 2:
        raw = np.concatenate([vals, -vals, np.zeros(1)])
    else:
        raw = np.concatenate([vals, -vals])
    rng.shuffle(raw)
    return raw


def _generate_correlated(coords: np.ndarray,
                         ell_mm: float,
                         rng: np.random.Generator,
                         n_modes: int) -> np.ndarray:
    n_nodes = coords.shape[0]
    field = np.zeros(n_nodes, dtype=np.float64)
    chunk = 500

    # Each k component ~ N(0, 1/ell^2), so |k| follows the 3D Maxwell law.
    # This is the correct distribution for a Gaussian correlation function in 3D.
    k_vectors = rng.standard_normal((n_modes, 3)) / ell_mm
    phases = rng.uniform(0.0, 2.0 * np.pi, size=n_modes)

    for start in range(0, n_modes, chunk):
        end = min(start + chunk, n_modes)
        k_chunk = k_vectors[start:end]
        theta_chunk = phases[start:end]

        phases_chunk = coords @ k_chunk.T + theta_chunk[None, :]
        field += np.cos(phases_chunk, dtype=np.float64).sum(axis=1)

    field /= np.sqrt(float(n_modes))
    return field


def generate_field(coords: np.ndarray,
                   ell_mm: float,
                   rng: np.random.Generator,
                   n_modes: int,
                   phi0: float,
                   aphi: float) -> np.ndarray:
    if ell_mm < WHITE_THRESHOLD_MM:
        raw = _generate_white(coords.shape[0], rng)
    else:
        raw = _generate_correlated(coords, ell_mm, rng, n_modes)
    return _rescale(raw, phi0, aphi)


def write_field(template_path: Path,
                output_path: Path,
                ell_mm: float,
                seed: int,
                phi0: float,
                aphi: float,
                n_modes: int) -> None:
    shutil.copy2(template_path, output_path)

    rng = np.random.default_rng(seed)

    with netcdf_file(output_path, "a", mmap=False) as ds:
        _, var_name = _find_phi_var(ds)
        x = ds.variables["coordx"].data.copy()
        y = ds.variables["coordy"].data.copy()
        z = ds.variables["coordz"].data.copy()
        coords = np.column_stack([x, y, z])

        phi = generate_field(coords, ell_mm, rng, n_modes, phi0, aphi)
        phi_var = ds.variables[var_name]
        nt = phi_var.data.shape[0]
        for t in range(nt):
            phi_var.data[t, :] = phi
        ds.flush()

    print(f"Case: ell={ell_mm:.3f} mm")
    print(f"  mean  = {np.mean(phi):.4f}")
    print(f"  std   = {np.std(phi):.5f}")
    print(f"  min   = {np.min(phi):.4f}")
    print(f"  max   = {np.max(phi):.4f}")
    print(f"  range = {np.max(phi) - np.min(phi):.4f} (target: 0.02)")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Generate correlated random phi_ref_ic on an Exodus mesh."
    )
    parser.add_argument("template", help="Template Exodus file with mesh + phi_ref_ic nodal variable")
    parser.add_argument("ell_corr_mm", type=float, help="Correlation length in mm (0 = white noise)")
    parser.add_argument("output", help="Output Exodus file")
    parser.add_argument("--seed", type=int, default=DEFAULT_SEED)
    parser.add_argument("--phi0", type=float, default=DEFAULT_PHI0)
    parser.add_argument("--aphi", type=float, default=DEFAULT_APHI)
    parser.add_argument("--n-modes", type=int, default=DEFAULT_NMODES)
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    write_field(
        Path(args.template),
        Path(args.output),
        args.ell_corr_mm,
        args.seed,
        args.phi0,
        args.aphi,
        args.n_modes,
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
