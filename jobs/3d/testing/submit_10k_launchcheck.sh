#!/usr/bin/env bash
#SBATCH --job-name=ant_10k_chk
#SBATCH --account=ucb-general
#SBATCH --partition=atesting
#SBATCH --qos=testing
#SBATCH --nodes=1
#SBATCH --ntasks=8
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=00:20:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/testing/puck_10k_caseA/slurm_10k.%j.out
#SBATCH --error=/projects/%u/projects/ant/outputs/3d/testing/puck_10k_caseA/slurm_10k.%j.err

set -euo pipefail

export CASE_TAG="ant_10k_caseA_testing"
export OUTDIR="/projects/${USER}/projects/ant/outputs/3d/testing/puck_10k_caseA"
export MESH_SRC="/projects/${USER}/projects/ant/inputs/3d/puck_refined_symmetric_10k.msh"
export PHI_SRC="/projects/${USER}/projects/ant/inputs/3d/phi_10k.e"
export EXTRA_ARGS="Executioner/end_time=0.04"

/projects/${USER}/projects/ant/scripts/run_puck_case_3d.sh
