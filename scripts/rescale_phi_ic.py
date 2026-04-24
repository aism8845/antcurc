#!/usr/bin/env python3
"""Rescale diffused phi_ref_ic Exodus fields using scipy's classic NetCDF reader."""

from __future__ import annotations

import shutil
import sys
from pathlib import Path

import numpy as np
from scipy.io import netcdf_file


PHI0 = 0.08
APHI = 0.01
N_SIGMA = 3.0
CLIP_MIN = 0.005
CLIP_MAX = 0.50


def _decode_name(row: np.ndarray) -> str:
    return "".join(ch.decode() if isinstance(ch, bytes) else str(ch) for ch in row).strip("\x00").strip()


def _find_phi_var(ds) -> tuple[str, str]:
    raw_names = ds.variables["name_nod_var"].data
    names = [_decode_name(row) for row in raw_names]
    for idx, name in enumerate(names, start=1):
        if "phi_ref" in name.lower():
            return name, f"vals_nod_var{idx}"
    raise RuntimeError(f"phi_ref_ic not found. Available nodal vars: {names}")


def rescale_file(path_str: str) -> None:
    path = Path(path_str)
    if not path.exists():
        raise FileNotFoundError(path)

    print(f"\n--- Rescaling: {path} ---")
    backup = path.with_name(path.stem + "_prediffusion" + path.suffix)
    shutil.copy2(path, backup)
    print(f"  Backed up to: {backup}")

    with netcdf_file(path, "a", mmap=False) as ds:
        var_label, var_name = _find_phi_var(ds)
        print(f"  Found '{var_label}' as {var_name}")

        phi_var = ds.variables[var_name]
        nt = phi_var.data.shape[0]
        phi_raw = phi_var.data[nt - 1, :].copy()

        mu = float(np.mean(phi_raw))
        sigma = float(np.std(phi_raw))
        print(
            f"  Raw:  mean={mu:.6f}, std={sigma:.6f}, "
            f"min={float(phi_raw.min()):.6f}, max={float(phi_raw.max()):.6f}"
        )

        if sigma < 1e-15:
            print("  WARNING: zero variance. Writing uniform phi0 field.")
            phi_new = np.full_like(phi_raw, PHI0)
        else:
            phi_new = PHI0 + APHI * (phi_raw - mu) / (N_SIGMA * sigma)
            phi_new = np.clip(phi_new, CLIP_MIN, CLIP_MAX)

        mu_new = float(np.mean(phi_new))
        sigma_new = float(np.std(phi_new))
        print(
            f"  New:  mean={mu_new:.6f}, std={sigma_new:.6f}, "
            f"min={float(phi_new.min()):.6f}, max={float(phi_new.max()):.6f}"
        )

        for t in range(nt):
            phi_var.data[t, :] = phi_new

        ds.flush()

        print(f"  Done. Wrote rescaled field to all {nt} timesteps.")


def main(argv: list[str]) -> int:
    if len(argv) < 2:
        print("Usage: python3 scripts/rescale_phi_ic.py <file1.e> [file2.e] ...", file=sys.stderr)
        return 2

    for fpath in argv[1:]:
        rescale_file(fpath)

    print("\nAll files rescaled.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
