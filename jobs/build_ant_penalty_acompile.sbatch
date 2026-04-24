#!/usr/bin/env bash
#SBATCH --job-name=ant_build_penalty
#SBATCH --account=ucb-general
#SBATCH --partition=acompile
#SBATCH --qos=compile
#SBATCH --nodes=1
#SBATCH --ntasks=8
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=01:30:00
#SBATCH --output=/projects/%u/projects/ant/logs/%x-%j.out
#SBATCH --error=/projects/%u/projects/ant/logs/%x-%j.err

set -euo pipefail

USER_NAME="${USER:?USER must be set}"
PROJECTS_ROOT="/projects/${USER_NAME}/projects"
ANT_DIR="${PROJECTS_ROOT}/ant"
ENV_PREFIX="/projects/${USER_NAME}/conda_envs/moose-hpc-2025.09.18"

export TMPDIR="${SLURM_SCRATCH:-/tmp}/ant_build_${SLURM_JOB_ID}"
mkdir -p "${TMPDIR}" "${ANT_DIR}/logs"
export MOOSE_DIR="${PROJECTS_ROOT}/moose"
export OMP_NUM_THREADS=1
unset LIBMESH_DIR PETSC_DIR PETSC_ARCH WASP_DIR CC CXX FC F77 MPICC MPICXX MPIFC MPIF77 || true
unset CFLAGS CXXFLAGS CPPFLAGS FFLAGS LDFLAGS CMAKE_PREFIX_PATH PKG_CONFIG_PATH || true

set +u
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${ENV_PREFIX}"
set -u

export PATH="${ENV_PREFIX}/bin:${PATH}"
export LIBMESH_DIR="${ENV_PREFIX}/libmesh"
export PETSC_DIR="${ENV_PREFIX}/petsc"
export WASP_DIR="${ENV_PREFIX}/wasp"
hash -r

cd "${ANT_DIR}"
make -j "${SLURM_NTASKS}"
