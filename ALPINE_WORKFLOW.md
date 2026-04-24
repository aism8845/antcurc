# Alpine Workflow

## Canonical locations

- Source repo: `/projects/$USER/projects/ant`
- Shared MOOSE: `/projects/$USER/projects/moose`
- Runtime scratch root: `/scratch/alpine/$USER/ant_runs`
- Scratch logs: `/scratch/alpine/$USER/ant_logs`
- Scratch tmp: `/scratch/alpine/$USER/ant_tmp`
- Persistent outputs: `outputs/`, `results/`, `logs/` in repo as needed

## Symlinks in repo

- `runs -> /scratch/alpine/$USER/ant_runs`
- `scratch_logs -> /scratch/alpine/$USER/ant_logs`
- `scratch_tmp -> /scratch/alpine/$USER/ant_tmp`

## Build/test policy

- Compile only on `acompile` or an allocated compute node.
- MPI smoke only on `atesting`.
- Production CPU runs on `amilan`.

## MOOSE compatibility

- App source imported from GitHub `main`.
- Expected MOOSE commit: `854afd15a7f8a930dbf7bb399b2a80a2f8d0111c`
- Current Alpine MOOSE does not yet match this pin.

## Typical sequence

1. Compile:
   - `make -j8`
2. Smoke:
   - run the app smoke script from `scripts/`
