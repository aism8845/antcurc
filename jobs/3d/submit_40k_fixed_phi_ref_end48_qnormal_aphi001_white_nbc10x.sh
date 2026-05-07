#!/bin/bash
#SBATCH --job-name=ant_40k_nbc10x
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --mem=28G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_40k_fixedphi_end48_qnormal_aphi001_white_nbc10x/slurm_%j.out
#SBATCH --mail-type=END,FAIL

set -euo pipefail

ANT_ROOT="/projects/${USER}/projects/ant"
SOLVER_DIR="${ANT_ROOT}/inputs/solver_overrides"
IC_DIR="${ANT_ROOT}/inputs/3d/ics/40k/spectral"

TAG="fixedphi_end48_qnormal_aphi001_white_nbc10x"
OUT="/projects/${USER}/projects/ant/outputs/3d/puck_40k_${TAG}"
mkdir -p "${OUT}"

export CASE_TAG="${TAG}"
export OUTDIR="${OUT}"
export MESH_SRC="${ANT_ROOT}/inputs/3d/puck_refined_symmetric_40k.msh"
export PHI_SRC="${IC_DIR}/aphi001/phi_40k_lcorr_white.e"
export EXTRA_INPUTS="${SOLVER_DIR}/ant_3d_caseK150N005D1K30_stack.i ${SOLVER_DIR}/ant_3d_caseK150N005D05K30_end30.i ${SOLVER_DIR}/ant_3d_n_supply_10x.i ${SOLVER_DIR}/ant_3d_bulletproof_solver_watch.i ${SOLVER_DIR}/ant_3d_full_base_csv.i ${SOLVER_DIR}/ant_3d_exodus_every_0p25h.i ${SOLVER_DIR}/ant_3d_turing_diagnostics.i ${SOLVER_DIR}/ant_3d_buckling_strain_outputs.i"
export EXTRA_ARGS="Executioner/end_time=48"
export DISABLE_CHECKPOINTS=1

exec "${ANT_ROOT}/scripts/run_puck_case_3d.sh"
