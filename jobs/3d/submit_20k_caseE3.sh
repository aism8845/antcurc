#!/bin/bash
#SBATCH --job-name=ant_20k_caseE3
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=20:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_20k_caseE3/slurm_20k.%j.out
#SBATCH --mail-type=END,FAIL

export CASE_TAG=caseE3
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_20k_caseE3
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_20k_phi008_aphi004.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseE2F2_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_n_vi_bounds.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_outputs.i"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
