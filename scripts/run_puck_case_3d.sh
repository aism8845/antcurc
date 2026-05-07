#!/usr/bin/env bash
set -euo pipefail

USER_NAME="${USER:?USER must be set}"
ANT_ROOT="${ANT_ROOT:-/projects/${USER_NAME}/projects/ant}"
INPUTS_DIR="${INPUTS_DIR:-${ANT_ROOT}/inputs}"
ENV_PREFIX="${ENV_PREFIX:-/projects/${USER_NAME}/conda_envs/moose-hpc-2025.09.18}"
MOOSE_DIR="${MOOSE_DIR:-/projects/${USER_NAME}/projects/moose}"
OUTDIR="${OUTDIR:?OUTDIR must be set}"
CASE_TAG="${CASE_TAG:?CASE_TAG must be set}"
MESH_SRC="${MESH_SRC:?MESH_SRC must be set}"
PHI_SRC="${PHI_SRC:?PHI_SRC must be set}"
SCRATCH_PARENT="${SLURM_SCRATCH:-${TMPDIR:-/tmp}}"
RUN_DIR="${SCRATCH_PARENT}/${CASE_TAG}_${SLURM_JOB_ID:-manual}"
EXTRA_ARGS="${EXTRA_ARGS:-}"
EXTRA_INPUTS="${EXTRA_INPUTS:-}"
SKIP_PROFILE_ANALYSIS="${SKIP_PROFILE_ANALYSIS:-0}"
DISABLE_CHECKPOINTS="${DISABLE_CHECKPOINTS:-0}"
OUTPUT_SUFFIX="${OUTPUT_SUFFIX:-}"

if [[ -z "${OUTPUT_SUFFIX}" ]]; then
  if [[ "${EXTRA_ARGS}" == *"Problem/restart_file_base="* ]] || \
     [[ "${EXTRA_INPUTS}" == *"ant_3d_force_restart.i"* ]] || \
     [[ "${EXTRA_INPUTS}" == *"ant_3d_continue_to_"* ]]; then
    OUTPUT_SUFFIX="_cont_${SLURM_JOB_ID:-manual}"
  fi
fi

if [[ ! -x "${ANT_ROOT}/ant-opt" ]]; then
  echo "Missing executable: ${ANT_ROOT}/ant-opt" >&2
  exit 2
fi

REQUIRED_FILES=(
  "${INPUTS_DIR}/3d/puck.i" \
  "${INPUTS_DIR}/solver_overrides/ant_prod_fsp_3d.i" \
  "${INPUTS_DIR}/solver_overrides/ant_3d_caseA_match2d.i" \
  "${MESH_SRC}" \
  "${PHI_SRC}"
)

if [[ "${DISABLE_CHECKPOINTS}" != "1" ]]; then
  REQUIRED_FILES+=("${INPUTS_DIR}/solver_overrides/ant_3d_checkpoint.i")
fi

for required in "${REQUIRED_FILES[@]}"; do
  if [[ ! -f "${required}" ]]; then
    echo "Missing required file: ${required}" >&2
    exit 2
  fi
done

if [[ "${SKIP_PROFILE_ANALYSIS}" != "1" && ! -f "${INPUTS_DIR}/solver_overrides/ant_3d_profiles_analysis.i" ]]; then
  echo "Missing required file: ${INPUTS_DIR}/solver_overrides/ant_3d_profiles_analysis.i" >&2
  exit 2
fi

mkdir -p "${RUN_DIR}" "${RUN_DIR}/cp" "${OUTDIR}"
mkdir -p "${RUN_DIR}/tmp" "${RUN_DIR}/ompi"
if [[ "${DISABLE_CHECKPOINTS}" != "1" ]]; then
  mkdir -p "${OUTDIR}/cp"
fi

set +u
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${ENV_PREFIX}"
set -u

export PATH="${ENV_PREFIX}/bin:${PATH}"
export MOOSE_DIR
export OMP_NUM_THREADS=1
export MKL_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1
export TMPDIR="${RUN_DIR}/tmp"
export TEMP="${RUN_DIR}/tmp"
export TEMPDIR="${RUN_DIR}/tmp"
export OMPI_MCA_orte_tmpdir_base="${RUN_DIR}/ompi"
export OMPI_MCA_btl="self,vader,tcp"
export OMPI_MCA_btl_openib_allow_ib=0
unset SLURM_MEM_PER_CPU SLURM_MEM_PER_GPU
hash -r

LOCAL_MESH="${RUN_DIR}/$(basename "${MESH_SRC}")"
LOCAL_PHI="${RUN_DIR}/$(basename "${PHI_SRC}")"
cp "${MESH_SRC}" "${LOCAL_MESH}"
cp "${PHI_SRC}" "${LOCAL_PHI}"

cd "${RUN_DIR}"

EXTRA_ARGV=()
if [[ -n "${EXTRA_ARGS}" ]]; then
  read -r -a EXTRA_ARGV <<< "${EXTRA_ARGS}"
fi

EXTRA_INPUT_ARGV=()
if [[ -n "${EXTRA_INPUTS}" ]]; then
  read -r -a EXTRA_INPUT_ARGV <<< "${EXTRA_INPUTS}"
fi

PROFILE_INPUT_ARGV=()
if [[ "${SKIP_PROFILE_ANALYSIS}" != "1" ]]; then
  PROFILE_INPUT_ARGV+=("${INPUTS_DIR}/solver_overrides/ant_3d_profiles_analysis.i")
fi

CHECKPOINT_INPUT_ARGV=()
if [[ "${DISABLE_CHECKPOINTS}" != "1" ]]; then
  CHECKPOINT_INPUT_ARGV+=("${INPUTS_DIR}/solver_overrides/ant_3d_checkpoint.i")
fi

OUTPUT_STEM="puck_out"
SOLVER_WATCH_STEM="puck_out_solver_watch"
ANALYSIS_STEM="puck_out_analysis"
PROFILE_STEM="puck_out_profiles"
CHK_STEM="puck"
if [[ -n "${OUTPUT_SUFFIX}" ]]; then
  OUTPUT_STEM="${OUTPUT_STEM}${OUTPUT_SUFFIX}"
  SOLVER_WATCH_STEM="${SOLVER_WATCH_STEM}${OUTPUT_SUFFIX}"
  ANALYSIS_STEM="${ANALYSIS_STEM}${OUTPUT_SUFFIX}"
  PROFILE_STEM="${PROFILE_STEM}${OUTPUT_SUFFIX}"
  CHK_STEM="${CHK_STEM}${OUTPUT_SUFFIX}"
fi

CHECKPOINT_OUTPUT_ARGV=()
if [[ "${DISABLE_CHECKPOINTS}" != "1" ]]; then
  CHECKPOINT_OUTPUT_ARGV+=("Outputs/chk/file_base=${OUTDIR}/cp/${CHK_STEM}")
fi

set +e
mpirun --bind-to core --map-by slot -np "${SLURM_NTASKS}" \
  "${ANT_ROOT}/ant-opt" \
  --allow-unused \
  -i "${INPUTS_DIR}/3d/puck.i" \
  "${INPUTS_DIR}/solver_overrides/ant_prod_fsp_3d.i" \
  "${CHECKPOINT_INPUT_ARGV[@]}" \
  "${INPUTS_DIR}/solver_overrides/ant_3d_caseA_match2d.i" \
  "${PROFILE_INPUT_ARGV[@]}" \
  "${EXTRA_INPUT_ARGV[@]}" \
  "Mesh/parallel_type=replicated" \
  "Mesh/base/file=${LOCAL_MESH}" \
  "UserObjects/phi_ref_solution/mesh=${LOCAL_PHI}" \
  "Outputs/exodus/file_base=${OUTDIR}/${OUTPUT_STEM}" \
  "Outputs/csv/file_base=${OUTDIR}/${OUTPUT_STEM}" \
  "Outputs/solver_watch/file_base=${OUTDIR}/${SOLVER_WATCH_STEM}" \
  "Outputs/analysis_csv/file_base=${OUTDIR}/${ANALYSIS_STEM}" \
  "Outputs/surface_profile_csv/file_base=${OUTDIR}/${PROFILE_STEM}" \
  "${CHECKPOINT_OUTPUT_ARGV[@]}" \
  "${EXTRA_ARGV[@]}" \
  --timing
rc=$?
set -e

sync || true
exit "${rc}"
