#!/usr/bin/env bash
#SBATCH --job-name=ant_smoke
#SBATCH --account=ucb-general
#SBATCH --partition=atesting
#SBATCH --qos=testing
#SBATCH --nodes=1
#SBATCH --ntasks=8
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=00:30:00
#SBATCH --output=/projects/%u/projects/ant/logs/%x-%j.out
#SBATCH --error=/projects/%u/projects/ant/logs/%x-%j.err

set -euo pipefail

USER_NAME="${USER:?USER must be set}"
PROJECTS_ROOT="/projects/${USER_NAME}/projects"
SCRATCH_ROOT="${SLURM_SCRATCH:-/scratch/alpine/${USER_NAME}}"
JOB_TMP="${SCRATCH_ROOT}/ant_tmp/${SLURM_JOB_ID}"
ANT_DIR="${PROJECTS_ROOT}/ant"
ENV_PREFIX="/projects/${USER_NAME}/conda_envs/moose-hpc-2025.09.18"
EXTERNAL_LIBMESH_DIR="${ENV_PREFIX}/libmesh"
EXTERNAL_PETSC_DIR="${ENV_PREFIX}/petsc"
EXTERNAL_WASP_DIR="${ENV_PREFIX}/wasp"

mkdir -p "${JOB_TMP}" "${ANT_DIR}/logs" "${ANT_DIR}/outputs"
export TMPDIR="${JOB_TMP}"
export MOOSE_DIR="${PROJECTS_ROOT}/moose"
export OMP_NUM_THREADS=1
unset LIBMESH_DIR PETSC_DIR PETSC_ARCH WASP_DIR CC CXX FC F77 MPICC MPICXX MPIFC MPIF77 || true
unset CFLAGS CXXFLAGS CPPFLAGS FFLAGS LDFLAGS CMAKE_PREFIX_PATH PKG_CONFIG_PATH || true

set +u
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${ENV_PREFIX}"
set -u

export PATH="${ENV_PREFIX}/bin:${PATH}"
export LIBMESH_DIR="${EXTERNAL_LIBMESH_DIR}"
export PETSC_DIR="${EXTERNAL_PETSC_DIR}"
export WASP_DIR="${EXTERNAL_WASP_DIR}"
hash -r

cd "${ANT_DIR}"
make clean
BUILD=1 ./scripts/smoke_ant.sh
