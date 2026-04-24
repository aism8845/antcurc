#!/bin/bash
#SBATCH --job-name=ant_40k_nogpnoD36r2
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --mem=28G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_puck_040um_no_pressure_gate_no_nutrient_diffusion/slurm_40k.%j.out
#SBATCH --mail-type=END,FAIL

mkdir -p /projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_puck_040um_no_pressure_gate_no_nutrient_diffusion
export CASE_TAG=caseK150N005D05K30_end36_q24_aphi002_puck_040um_no_pressure_gate_no_nutrient_diffusion_continue_r2
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_puck_040um_no_pressure_gate_no_nutrient_diffusion
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_40k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/ics/40k/spectral/aphi002/phi_40k_lcorr_040um.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK150N005D1K30_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK150N005D05K30_end30.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_no_pressure_gate_no_nutrient_diffusion.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_bulletproof_solver_watch.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_exodus_every_0p1h.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_turing_diagnostics.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_disable_profiles.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_continue_to_36.i"
export EXTRA_ARGS="Problem/restart_file_base=/projects/$USER/projects/ant/outputs/3d/puck_40k_caseK150N005D05K30_end30_q24_aphi002_puck_040um_no_pressure_gate_no_nutrient_diffusion/cp/puck_cp/0170"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
