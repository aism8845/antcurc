#!/bin/bash
#SBATCH --job-name=phi40k_lcorr_a001
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=4
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=/projects/%u/projects/ant/inputs/3d/phi40k_lcorr_a001.%j.out

export OMPI_MCA_btl=self,vader,tcp
export OMPI_MCA_btl_openib_allow_ib=0
export OMPI_MCA_orte_tmpdir_base=${SLURM_TMPDIR:-/tmp}/ompi_${SLURM_JOB_ID}
mkdir -p "${OMPI_MCA_orte_tmpdir_base}"

cd /projects/$USER/projects/ant
./scripts/generate_phi_corr_sweep_40k_aphi001.sh
