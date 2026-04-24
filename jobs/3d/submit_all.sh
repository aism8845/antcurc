#!/usr/bin/env bash
set -euo pipefail

ANT_ROOT="/projects/${USER}/projects/ant"
OUTROOT="${ANT_ROOT}/outputs/3d"

mkdir -p \
  "${OUTROOT}/puck_10k_caseA" \
  "${OUTROOT}/puck_20k_caseA" \
  "${OUTROOT}/puck_50k_caseA"

for required in \
  "${ANT_ROOT}/inputs/3d/puck_refined_symmetric_10k.msh" \
  "${ANT_ROOT}/inputs/3d/puck_refined_symmetric_20k.msh" \
  "${ANT_ROOT}/inputs/3d/puck_refined_symmetric_50k.msh" \
  "${ANT_ROOT}/inputs/3d/phi_10k.e" \
  "${ANT_ROOT}/inputs/3d/phi_20k.e" \
  "${ANT_ROOT}/inputs/3d/phi_50k.e"; do
  if [[ ! -f "${required}" ]]; then
    echo "Missing required file: ${required}" >&2
    exit 2
  fi
done

cd "${ANT_ROOT}"
sbatch jobs/3d/submit_10k.sh
sbatch jobs/3d/submit_20k.sh
sbatch jobs/3d/submit_50k.sh
