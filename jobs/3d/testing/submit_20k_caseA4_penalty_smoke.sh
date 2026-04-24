#!/bin/bash
#SBATCH --job-name=ant_20k_A4_smoke
#SBATCH --partition=atesting
#SBATCH --qos=testing
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=00:20:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/testing/puck_20k_caseA4_penalty_smoke/slurm_20k.%j.out
#SBATCH --mail-type=FAIL

export CASE_TAG=caseA4_smoke
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/testing/puck_20k_caseA4_penalty_smoke
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_20k.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseA2_penalty_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_outputs.i"
export EXTRA_ARGS="Executioner/end_time=0.05"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
