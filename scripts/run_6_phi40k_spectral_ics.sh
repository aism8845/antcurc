#!/usr/bin/env bash
set -euo pipefail

cd /projects/aism8845/projects/ant

ENV_PREFIX=${ENV_PREFIX:-/projects/${USER}/conda_envs/moose-hpc-2025.09.18}
set +u
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "$ENV_PREFIX"
set -u
export PATH="$ENV_PREFIX/bin:$PATH"

export OMP_NUM_THREADS=1
export MKL_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1

RUN_DIR=${TMPDIR:-/tmp}/phi_ic_run_${USER}
mkdir -p "$RUN_DIR/tmp" "$RUN_DIR/ompi"
export TMPDIR="$RUN_DIR/tmp"
export TEMP="$RUN_DIR/tmp"
export TEMPDIR="$RUN_DIR/tmp"
export OMPI_MCA_orte_tmpdir_base="$RUN_DIR/ompi"
export OMPI_MCA_btl=self,vader,tcp
export OMPI_MCA_btl_openib_allow_ib=0
unset SLURM_MEM_PER_CPU SLURM_MEM_PER_GPU
hash -r

TEMPLATE=inputs/3d/ics/40k/spectral/phi_40k_template.e
OUTDIR=inputs/3d/ics/40k/spectral
SEED=12345
NP="${SLURM_NTASKS:-4}"

if [ ! -f "$TEMPLATE" ]; then
  echo "Creating template with num_steps=0..."
  mpirun --bind-to core --map-by slot -np "$NP" ./ant-opt \
    -i inputs/3d/phi_corr_sweep_3d.i \
    mesh_file=puck_refined_symmetric_40k.msh \
    phi0=0.08 Aphi=0.01 lcorr=0.001 seed="$SEED" \
    Executioner/end_time=0 Executioner/num_steps=0 \
    Outputs/out/file_base="${TEMPLATE%.e}"
fi

for row in \
  "white 0.000" \
  "010um 0.010" \
  "020um 0.020" \
  "040um 0.040" \
  "060um 0.060" \
  "080um 0.080" \
  "120um 0.120" \
  "200um 0.200"
do
  read -r tag ell <<< "$row"
  out="${OUTDIR}/phi_40k_lcorr_${tag}.e"
  echo "=== Generating: ${tag} (ell = ${ell} mm) ==="
  python3 scripts/spectral_phi_ic.py "$TEMPLATE" "$ell" "$out" --seed "$SEED"
  ln -sfn "ics/40k/spectral/$(basename "$out")" "inputs/3d/$(basename "$out")"
done

echo
echo "=== Verification ==="
python3 scripts/verify_phi_ics.py \
  ${OUTDIR}/phi_40k_lcorr_white.e \
  ${OUTDIR}/phi_40k_lcorr_010um.e \
  ${OUTDIR}/phi_40k_lcorr_020um.e \
  ${OUTDIR}/phi_40k_lcorr_040um.e \
  ${OUTDIR}/phi_40k_lcorr_060um.e \
  ${OUTDIR}/phi_40k_lcorr_080um.e \
  ${OUTDIR}/phi_40k_lcorr_120um.e \
  ${OUTDIR}/phi_40k_lcorr_200um.e
