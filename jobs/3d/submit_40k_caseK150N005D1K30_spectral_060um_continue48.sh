#!/bin/bash
#SBATCH --job-name=ant_40k_K150_060um48
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --mem=28G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_40k_caseK150N005D1K30_spectral_060um/slurm_40k.%j.out
#SBATCH --mail-type=END,FAIL

mkdir -p /projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D1K30_spectral_060um
export CASE_TAG=caseK150N005D1K30_spectral_060um_continue48
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D1K30_spectral_060um
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_40k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/ics/40k/spectral/phi_40k_lcorr_060um.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK150N005D1K30_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_bulletproof_solver_watch.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_exodus_every_0p1h.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_turing_diagnostics.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_disable_profiles.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_continue_to_48.i"
export EXTRA_ARGS="Problem/restart_file_base=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D1K30_spectral_060um/cp/puck_cp/3510"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
