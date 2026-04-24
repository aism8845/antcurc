#!/bin/bash
#SBATCH --job-name=ant_20k_Xvv_smoke2
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=00:20:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_20k_caseX_vv_smoke2/slurm_20k.%j.out
#SBATCH --mail-type=FAIL

export CASE_TAG=caseX_vv_smoke2
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_20k_caseX_vv_smoke2
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_20k.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseX_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_outputs.i"
export EXTRA_ARGS="end_time=0.06"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
