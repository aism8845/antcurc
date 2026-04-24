#!/usr/bin/env bash
#SBATCH --job-name=ant_20k_chk
#SBATCH --account=ucb-general
#SBATCH --partition=atesting
#SBATCH --qos=testing
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=00:20:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/testing/puck_20k_caseA/slurm_20k.%j.out
#SBATCH --error=/projects/%u/projects/ant/outputs/3d/testing/puck_20k_caseA/slurm_20k.%j.err

set -euo pipefail

export CASE_TAG="ant_20k_caseA_testing"
export OUTDIR="/projects/${USER}/projects/ant/outputs/3d/testing/puck_20k_caseA"
export MESH_SRC="/projects/${USER}/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh"
export PHI_SRC="/projects/${USER}/projects/ant/inputs/3d/phi_20k.e"
export EXTRA_ARGS="Executioner/end_time=0.04"

/projects/${USER}/projects/ant/scripts/run_puck_case_3d.sh
