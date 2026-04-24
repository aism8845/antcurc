#!/bin/bash
#SBATCH --job-name=ant_20k_caseD
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=20:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_20k_caseD/slurm_20k.%j.out
#SBATCH --mail-type=END,FAIL

export CASE_TAG=caseD
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_20k_caseD
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_20k_phi008_aphi004.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_match_matlab_elm.i"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
