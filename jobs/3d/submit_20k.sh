#!/usr/bin/env bash
#SBATCH --job-name=ant_20k_caseA
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=20:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_20k_caseA/slurm_20k.%j.out
#SBATCH --mail-type=END,FAIL

set -euo pipefail

export CASE_TAG="ant_20k_caseA"
export OUTDIR="/projects/${USER}/projects/ant/outputs/3d/puck_20k_caseA"
export MESH_SRC="/projects/${USER}/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh"
export PHI_SRC="/projects/${USER}/projects/ant/inputs/3d/phi_20k.e"

/projects/${USER}/projects/ant/scripts/run_puck_case_3d.sh
