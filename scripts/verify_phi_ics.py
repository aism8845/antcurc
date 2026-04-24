#!/usr/bin/env python3
"""Quick stats and surface autocorrelation check for generated phi IC files."""

from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np
from scipy.io import netcdf_file


def _decode_name(row: np.ndarray) -> str:
    return "".join(ch.decode() if isinstance(ch, bytes) else str(ch) for ch in row).strip("\x00").strip()


def _find_phi_var(ds) -> str:
    raw_names = ds.variables["name_nod_var"].data
    names = [_decode_name(row) for row in raw_names]
    for idx, name in enumerate(names, start=1):
        if "phi_ref" in name.lower():
            return f"vals_nod_var{idx}"
    raise RuntimeError(f"phi_ref_ic not found. Available nodal vars: {names}")


def _estimate_corr_length(x: np.ndarray, y: np.ndarray, z: np.ndarray, phi: np.ndarray, seed: int) -> float:
    z_top = np.max(z)
    zmask = np.abs(z - z_top) < 1e-6 * max(z_top - np.min(z), 1.0)
    xs = x[zmask]
    ys = y[zmask]
    ps = phi[zmask]

    n = len(xs)
    if n < 10:
        return float("nan")

    rng = np.random.default_rng(seed)
    ns = min(2000, n)
    idx = rng.choice(n, size=ns, replace=False)
    xs = xs[idx]
    ys = ys[idx]
    ps = ps[idx]

    mu = np.mean(ps)
    sig = np.std(ps)
    if sig < 1e-15:
        return float("nan")

    dx = xs[:, None] - xs[None, :]
    dy = ys[:, None] - ys[None, :]
    dr = np.sqrt(dx * dx + dy * dy)
    corr = ((ps[:, None] - mu) * (ps[None, :] - mu)) / (sig * sig)

    r_edges = np.linspace(0.0, 0.5, 30)
    r_mid = 0.5 * (r_edges[:-1] + r_edges[1:])
    c_r = np.full_like(r_mid, np.nan)
    for i in range(len(r_mid)):
        mask = (dr >= r_edges[i]) & (dr < r_edges[i + 1])
        if np.any(mask):
            c_r[i] = np.mean(corr[mask])

    target = 1.0 / np.e
    for i in range(1, len(c_r)):
        if np.isfinite(c_r[i - 1]) and np.isfinite(c_r[i]) and c_r[i - 1] >= target and c_r[i] < target:
            frac = (target - c_r[i - 1]) / (c_r[i] - c_r[i - 1])
            return float(r_mid[i - 1] + frac * (r_mid[i] - r_mid[i - 1]))

    return float("nan")


def verify_file(path: Path, seed: int) -> None:
    with netcdf_file(path, "r", mmap=False) as ds:
        var_name = _find_phi_var(ds)
        phi = ds.variables[var_name].data[-1, :].copy()
        x = ds.variables["coordx"].data.copy()
        y = ds.variables["coordy"].data.copy()
        z = ds.variables["coordz"].data.copy()

    ell_est = _estimate_corr_length(x, y, z, phi, seed)
    ell_um = ell_est * 1000.0 if np.isfinite(ell_est) else float("nan")
    print(
        f"{str(path):45s}  mean={np.mean(phi):.4f}  std={np.std(phi):.5f}  "
        f"range=[{np.min(phi):.4f},{np.max(phi):.4f}]  ell_est={ell_um:.0f}um"
    )


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("files", nargs="+")
    parser.add_argument("--seed", type=int, default=12345)
    args = parser.parse_args()

    for name in sorted(args.files):
        verify_file(Path(name), args.seed)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
