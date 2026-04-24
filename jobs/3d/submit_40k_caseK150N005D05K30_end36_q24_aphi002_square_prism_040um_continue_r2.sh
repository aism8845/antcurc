#!/bin/bash
#SBATCH --job-name=ant_40k_sq_D05_36r2
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --mem=28G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_square_prism_040um/slurm_40k.%j.out
#SBATCH --mail-type=END,FAIL

mkdir -p /projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_square_prism_040um
export CASE_TAG=caseK150N005D05K30_end36_q24_aphi002_square_prism_040um_continue_r2
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_square_prism_040um
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/meshes/square_prism_40k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/ics/40k/spectral/aphi002/phi_square_prism_40k_lcorr_040um.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK150N005D1K30_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK150N005D05K30_end30.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_bulletproof_solver_watch.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_exodus_every_0p1h.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_turing_diagnostics.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_disable_profiles.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_continue_to_36.i"
export EXTRA_ARGS="Problem/restart_file_base=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_square_prism_040um/cp/puck_cp/3395"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
