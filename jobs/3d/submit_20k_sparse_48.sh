#!/bin/bash
#SBATCH --job-name=ant_20k_sparse_48
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=20:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_20k_sparse_48/slurm_20k.%j.out
#SBATCH --mail-type=END,FAIL

export CASE_TAG=sparse_48
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_20k_sparse_48
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_20k_phi0008_aphi0004.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_outputs.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_continue_to_48.i"
export EXTRA_ARGS="Problem/restart_file_base=/projects/$USER/projects/ant/outputs/3d/puck_20k_sparse/cp/puck_cp/0080"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
