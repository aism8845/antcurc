#!/bin/bash
#SBATCH --job-name=ant_40k_K30_lc00225
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_40k_caseK24G15K30_lc00225_a002/slurm_40k.%j.out
#SBATCH --mail-type=END,FAIL

export CASE_TAG=caseK24G15K30_lc00225_a002
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK24G15K30_lc00225_a002
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_40k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_40k_phi008_lcorr00225_aphi002.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK24G15_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_k24_ke03.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_outputs.i"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
