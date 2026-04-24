#!/usr/bin/env bash
#SBATCH --job-name=ant_50k_caseB
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --cpus-per-task=1
#SBATCH --mem=64G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_50k_caseB/slurm_50k.%j.out
#SBATCH --mail-type=END,FAIL

set -euo pipefail

export CASE_TAG="ant_50k_caseB"
export OUTDIR="/projects/${USER}/projects/ant/outputs/3d/puck_50k_caseB"
export MESH_SRC="/projects/${USER}/projects/ant/inputs/3d/puck_refined_symmetric_50k.msh"
export PHI_SRC="/projects/${USER}/projects/ant/inputs/3d/phi_50k_phi008_aphi0005.e"
export EXTRA_ARGS="Executioner/end_time=35"

/projects/${USER}/projects/ant/scripts/run_puck_case_3d.sh
