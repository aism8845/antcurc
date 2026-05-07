#!/bin/bash
#SBATCH --job-name=ant_40k_fixphi
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --mem=28G
#SBATCH --time=24:00:00
#SBATCH --array=0-8
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/fixed_phi_ref_logs/slurm_%A_%a.out
#SBATCH --mail-type=END,FAIL

set -euo pipefail

ANT_ROOT="/projects/${USER}/projects/ant"
SOLVER_DIR="${ANT_ROOT}/inputs/solver_overrides"
IC_DIR="${ANT_ROOT}/inputs/3d/ics/40k/spectral"
MESH="${ANT_ROOT}/inputs/3d/puck_refined_symmetric_40k.msh"

COMMON_INPUTS="${SOLVER_DIR}/ant_3d_caseK150N005D1K30_stack.i ${SOLVER_DIR}/ant_3d_caseK150N005D05K30_end30.i ${SOLVER_DIR}/ant_3d_bulletproof_solver_watch.i ${SOLVER_DIR}/ant_3d_full_base_csv.i ${SOLVER_DIR}/ant_3d_exodus_every_0p25h.i ${SOLVER_DIR}/ant_3d_turing_diagnostics.i ${SOLVER_DIR}/ant_3d_buckling_strain_outputs.i"

case "${SLURM_ARRAY_TASK_ID}" in
  0)
    TAG="fixedphi_end48_qnormal_aphi001_white"
    PHI="${IC_DIR}/aphi001/phi_40k_lcorr_white.e"
    EXTRA="${COMMON_INPUTS}"
    ;;
  1)
    TAG="fixedphi_end48_qnormal_const08"
    PHI="${IC_DIR}/aphi001/phi_40k_lcorr_white.e"
    EXTRA="${COMMON_INPUTS} ${SOLVER_DIR}/ant_3d_constant_phi008_ic.i"
    ;;
  2)
    TAG="fixedphi_end48_qnormal_aphi001_white_no_pressure_gate"
    PHI="${IC_DIR}/aphi001/phi_40k_lcorr_white.e"
    EXTRA="${COMMON_INPUTS} ${SOLVER_DIR}/ant_3d_no_compression_gate.i"
    ;;
  3)
    TAG="fixedphi_end48_qnormal_aphi001_lcorr020um"
    PHI="${IC_DIR}/aphi001/phi_40k_lcorr_020um.e"
    EXTRA="${COMMON_INPUTS}"
    ;;
  4)
    TAG="fixedphi_end48_qnormal_aphi001_lcorr040um"
    PHI="${IC_DIR}/aphi001/phi_40k_lcorr_040um.e"
    EXTRA="${COMMON_INPUTS}"
    ;;
  5)
    TAG="fixedphi_end48_qnormal_aphi001_lcorr060um"
    PHI="${IC_DIR}/aphi001/phi_40k_lcorr_060um.e"
    EXTRA="${COMMON_INPUTS}"
    ;;
  6)
    TAG="fixedphi_end48_qnormal_phi0_001_white_rel10"
    PHI="${IC_DIR}/rel10_phi0_001/phi_40k_lcorr_white.e"
    EXTRA="${COMMON_INPUTS} ${SOLVER_DIR}/ant_3d_phi0_001.i"
    ;;
  7)
    TAG="fixedphi_end48_qnormal_phi0_010_white_rel10"
    PHI="${IC_DIR}/rel10_phi0_010/phi_40k_lcorr_white.e"
    EXTRA="${COMMON_INPUTS} ${SOLVER_DIR}/ant_3d_phi0_010.i"
    ;;
  8)
    TAG="fixedphi_end48_qnormal_phi0_050_white_rel10"
    PHI="${IC_DIR}/rel10_phi0_050/phi_40k_lcorr_white.e"
    EXTRA="${COMMON_INPUTS} ${SOLVER_DIR}/ant_3d_phi0_050.i"
    ;;
  *)
    echo "Unknown SLURM_ARRAY_TASK_ID=${SLURM_ARRAY_TASK_ID}" >&2
    exit 2
    ;;
esac

OUT="/projects/${USER}/projects/ant/outputs/3d/puck_40k_${TAG}"
mkdir -p "${OUT}" "/projects/${USER}/projects/ant/outputs/3d/fixed_phi_ref_logs"

export CASE_TAG="${TAG}"
export OUTDIR="${OUT}"
export MESH_SRC="${MESH}"
export PHI_SRC="${PHI}"
export EXTRA_INPUTS="${EXTRA}"
export EXTRA_ARGS="Executioner/end_time=48"
export DISABLE_CHECKPOINTS=1

exec "${ANT_ROOT}/scripts/run_puck_case_3d.sh"
