#!/usr/bin/env bash
#SBATCH --job-name=ant_50k_chk
#SBATCH --account=ucb-general
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --cpus-per-task=1
#SBATCH --mem=64G
#SBATCH --time=00:30:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/testing/puck_50k_caseA/slurm_50k.%j.out
#SBATCH --error=/projects/%u/projects/ant/outputs/3d/testing/puck_50k_caseA/slurm_50k.%j.err

set -euo pipefail

export CASE_TAG="ant_50k_caseA_testing"
export OUTDIR="/projects/${USER}/projects/ant/outputs/3d/testing/puck_50k_caseA"
export MESH_SRC="/projects/${USER}/projects/ant/inputs/3d/puck_refined_symmetric_50k.msh"
export PHI_SRC="/projects/${USER}/projects/ant/inputs/3d/phi_50k.e"
export EXTRA_ARGS="Executioner/end_time=0.04"

/projects/${USER}/projects/ant/scripts/run_puck_case_3d.sh
