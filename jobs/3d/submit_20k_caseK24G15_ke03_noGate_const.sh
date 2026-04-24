#!/bin/bash
#SBATCH --job-name=ant_20k_K24k3NGc
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=12
#SBATCH --mem=32G
#SBATCH --time=20:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_20k_caseK24G15_ke03_noGate_const/slurm_20k.%j.out
#SBATCH --mail-type=END,FAIL

export CASE_TAG=caseK24G15_ke03_noGate_const
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_20k_caseK24G15_ke03_noGate_const
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_20k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/phi_20k.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseK24G15_stack.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_k24_ke03.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_caseEF_outputs.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_no_compression_gate.i /projects/$USER/projects/ant/inputs/solver_overrides/ant_3d_constant_phi008_ic.i"
exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
