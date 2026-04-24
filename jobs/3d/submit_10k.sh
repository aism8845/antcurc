#!/usr/bin/env bash
#SBATCH --job-name=ant_10k_caseA
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=8
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G
#SBATCH --time=08:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_10k_caseA/slurm_10k.%j.out
#SBATCH --mail-type=END,FAIL

set -euo pipefail

export CASE_TAG="ant_10k_caseA"
export OUTDIR="/projects/${USER}/projects/ant/outputs/3d/puck_10k_caseA"
export MESH_SRC="/projects/${USER}/projects/ant/inputs/3d/puck_refined_symmetric_10k.msh"
export PHI_SRC="/projects/${USER}/projects/ant/inputs/3d/phi_10k.e"

/projects/${USER}/projects/ant/scripts/run_puck_case_3d.sh
