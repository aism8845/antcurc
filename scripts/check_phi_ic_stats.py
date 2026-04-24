#!/usr/bin/env python3
"""Quick stats check for generated 40k phi IC Exodus files."""

from __future__ import annotations

import glob

import numpy as np
from scipy.io import netcdf_file


def _decode_name(row):
    return "".join(row.astype(str)).strip("\x00").strip()


for fpath in sorted(glob.glob("inputs/3d/phi_40k_lcorr_*.e")):
    with netcdf_file(fpath, "r", mmap=False) as ds:
        raw_names = ds.variables["name_nod_var"].data
        names = [_decode_name(row) for row in raw_names]
        idx = next(i + 1 for i, name in enumerate(names) if "phi_ref" in name.lower())
        phi = ds.variables[f"vals_nod_var{idx}"].data[-1, :]
    print(
        f"{fpath:40s} mean={np.mean(phi):.4f} std={np.std(phi):.5f} "
        f"min={np.min(phi):.4f} max={np.max(phi):.4f}"
    )
