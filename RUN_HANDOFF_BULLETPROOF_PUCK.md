# Bulletproof 3D Puck Run Handoff

This handoff captures the run pattern that avoids the repeated failure modes from the 20k/40k CURC runs: missing Exodus files, missing CSVs, lost partial volume data after a failed job, bad scratch/output paths, OpenMPI startup errors, and missing checkpoints.

## Current state and lesson

The current direct-output runner is the right base:

- `scripts/run_puck_case_3d.sh`
- It copies large input mesh/IC files to node-local scratch for reading.
- It writes all simulation outputs directly to the persistent project output directory, not scratch:
  - `Outputs/exodus/file_base=${OUTDIR}/puck_out`
  - `Outputs/csv/file_base=${OUTDIR}/puck_out`
  - `Outputs/solver_watch/file_base=${OUTDIR}/puck_out_solver_watch`
  - `Outputs/analysis_csv/file_base=${OUTDIR}/puck_out_analysis`
  - `Outputs/surface_profile_csv/file_base=${OUTDIR}/puck_out_profiles`
  - `Outputs/chk/file_base=${OUTDIR}/cp/puck`
- It sets the OpenMPI options needed on CURC:
  - `OMPI_MCA_btl=self,vader,tcp`
  - `OMPI_MCA_btl_openib_allow_ib=0`
  - `OMPI_MCA_orte_tmpdir_base=${RUN_DIR}/ompi`

However, `inputs/solver_overrides/ant_3d_caseEF_outputs.i` is not fully bulletproof as currently written. It disables the regular CSV, analysis CSV, and surface-profile CSV outputs:

```text
Outputs/csv/execute_on = none
Outputs/analysis_csv/execute_on = none
Outputs/surface_profile_csv/execute_on = none
```

That override is why the 40k runs only had `puck_out.e`, a Slurm log, and a `puck_out_solver_watch.csv`. The failed 20k p10000 jobs kept nonzero `puck_out_solver_watch.csv` files, but the failed 40k jobs left `puck_out_solver_watch.csv` at `0 bytes`. The accurate lesson is not that every failed MOOSE job loses CSV output; it is that MOOSE-managed CSV output is not failure-proof across all failure modes. The console fallback preserved `V/V0` rows in the Slurm logs for both cases and must be treated as a required second copy.

Future runs must use the corrected pattern below.

## Required outputs

Each production run must produce, at minimum:

- `puck_out.e`: Exodus output, written directly to `${OUTDIR}`.
- `puck_out_solver_watch.csv`: step-by-step solver/nutrient/volume CSV, written directly to `${OUTDIR}`.
- `puck_out_analysis.csv`: reduced analysis CSV including `V_over_V0`, `dV_over_V0`, and `dV_percent`, written directly to `${OUTDIR}`.
- `cp/`: checkpoint directory under `${OUTDIR}`, not scratch.
- `slurm_*.out`: Slurm log containing console postprocessor fallback rows for `V_over_V0_solver` and `dV_over_V0_solver`.

For checkpoint restarts, `scripts/run_puck_case_3d.sh` now auto-appends a unique continuation suffix such as `_cont_<jobid>` to all output file bases unless `OUTPUT_SUFFIX` is explicitly set. That prevents restart runs from overwriting the original `puck_out.e` and CSV history in the same folder.

Do not accept a run setup unless `puck_out.e`, at least one CSV, and `cp/` are all configured to write under `${OUTDIR}` before submission.

## Correct output override for future runs

Use an output override that keeps CSVs enabled and adds console fallback. The important principle is: do not disable the normal CSV outputs. Add `V_over_V0_solver` and `dV_over_V0_solver` to both `solver_watch` and `console`.

Recommended override content:

```ini
[Postprocessors]
  [V_over_V0_solver]
    type = ParsedPostprocessor
    expression = 'avg_J'
    pp_names = 'avg_J'
    execute_on = 'initial timestep_end'
    outputs = 'solver_watch console csv'
  []
  [dV_over_V0_solver]
    type = ParsedPostprocessor
    expression = 'avg_J - 1'
    pp_names = 'avg_J'
    execute_on = 'initial timestep_end'
    outputs = 'solver_watch console csv'
  []
[]

[Outputs]
  [console]
    execute_postprocessors_on = 'initial timestep_end final'
    show = 'V_over_V0_solver dV_over_V0_solver'
    max_rows = 20
  []

  # Keep regular CSV enabled. Do not set execute_on = none.
  [csv]
    execute_on = 'initial timestep_end final'
    show = 'V_over_V0_solver dV_over_V0_solver'
  []

  # Keep solver_watch enabled and include volume columns.
  [solver_watch]
    execute_on = 'initial timestep_end final'
    show = 'dt nonlinear_its linear_its avg_n n_min n_max avg_phi_cell min_phi_cell max_phi_cell avg_phi_cell_nutr avg_ke max_ke avg_kh max_kh avg_kT1 avg_k_diss avg_eta avg_fa min_fa avg_gp min_gp avg_press min_press max_press avg_J min_J avg_J_nutr avg_Jdot_nutr avg_D_phys min_D_phys avg_n_sink V_over_V0_solver dV_over_V0_solver'
  []

  # Keep analysis CSV enabled if ant_3d_profiles_analysis.i is included.
  [analysis_csv]
    execute_on = 'initial timestep_end final'
  []

  # Surface profile CSV can be expensive. Only disable it deliberately.
  # If disabled for performance, say so in the case notes.
  [surface_profile_csv]
    execute_on = none
    execute_vector_postprocessors_on = none
  []
[]
```

If surface profiles are required, remove the `surface_profile_csv` disabling block.

## Submit script template

Use this structure for new 3D puck jobs. Keep `EXTRA_INPUTS` ordered from general stack to specific overrides. Put the output override last enough that it cannot be overwritten by later output blocks.

```bash
#!/bin/bash
#SBATCH --job-name=ant_40k_CASE
#SBATCH --partition=amilan
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks=16
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH --output=/projects/%u/projects/ant/outputs/3d/puck_40k_CASE/slurm_40k.%j.out
#SBATCH --mail-type=END,FAIL

export CASE_TAG=CASE
export OUTDIR=/projects/$USER/projects/ant/outputs/3d/puck_40k_CASE
export MESH_SRC=/projects/$USER/projects/ant/inputs/3d/puck_refined_symmetric_40k.msh
export PHI_SRC=/projects/$USER/projects/ant/inputs/3d/PHI_FILE.e
export EXTRA_INPUTS="/projects/$USER/projects/ant/inputs/solver_overrides/STACK.i /projects/$USER/projects/ant/inputs/solver_overrides/KE_OR_OTHER_OVERRIDE.i /projects/$USER/projects/ant/inputs/solver_overrides/BULLETPROOF_OUTPUTS.i"

exec /projects/$USER/projects/ant/scripts/run_puck_case_3d.sh
```

For 20k, the prior efficient baseline was `12` tasks and `32G`. For 40k, use `16` tasks and `32G` unless memory data suggests otherwise. The 40k failures used about `22G` peak, so `32G` was enough memory; the failure was nonlinear convergence/output policy, not OOM.

## Runner pre-submit checks

Before every `sbatch`, run these checks:

```bash
bash -n jobs/3d/submit_CASE.sh

for f in \
  inputs/3d/puck.i \
  inputs/solver_overrides/ant_prod_fsp_3d.i \
  inputs/solver_overrides/ant_3d_checkpoint.i \
  inputs/solver_overrides/ant_3d_caseA_match2d.i \
  inputs/solver_overrides/ant_3d_profiles_analysis.i \
  inputs/solver_overrides/BULLETPROOF_OUTPUTS.i \
  inputs/3d/MESH.msh \
  inputs/3d/PHI.e; do
  test -f "$f" || { echo "missing $f"; exit 2; }
done

grep -H "OUTDIR\|MESH_SRC\|PHI_SRC\|EXTRA_INPUTS\|ntasks\|mem" jobs/3d/submit_CASE.sh
```

After submission, within the first few minutes verify:

```bash
squeue -j JOBID -o "%.18i %.32j %.8T %.10M %.10l %.6D %C %R"
ls -lh outputs/3d/puck_CASE
find outputs/3d/puck_CASE -maxdepth 2 -type f -printf '%s %p\n' | sort -n | tail
```

Expected early files:

- `slurm_*.out` nonzero and growing.
- `puck_out.e` appears and grows after output begins.
- `puck_out_solver_watch.csv` appears and should become nonzero during normal operation.
- `puck_out_analysis.csv` should appear if `analysis_csv` is enabled.
- `cp/` appears and checkpoint files appear after the checkpoint interval.

## Checkpoints

The checkpoint override is currently:

```ini
[Outputs]
  [chk]
    type = Checkpoint
    file_base = outputs/3d/puck_chk
    num_files = 8
    time_step_interval = 10
    min_simulation_time_interval = 1.0
  []
[]
```

The runner redirects it to `${OUTDIR}/cp/puck` via:

```text
Outputs/chk/file_base=${OUTDIR}/cp/puck
```

Keep this. It means checkpoints live in the project output folder and survive scratch cleanup. If the user asks for approximately one checkpoint per simulation hour or second, change `min_simulation_time_interval` accordingly in an explicit override and document it in the case notes.

MOOSE checkpoint contents are nested. For the redirected base above, the actual restart base is:

```text
${OUTDIR}/cp/puck_cp/<checkpoint_prefix>
```

Do not judge checkpoint presence from a shallow `cp/` listing. Verify with:

```bash
find "${OUTDIR}/cp/puck_cp" -maxdepth 1 -name '*-mesh.cpa.gz' -printf '%f\n' | sort | tail -1
du -sh "${OUTDIR}/cp"
```

## Failure-proof volume recovery

Even with CSV enabled, keep the Slurm console fallback. Some failed 20k jobs kept nonzero MOOSE CSVs, but the failed 40k jobs left `puck_out_solver_watch.csv` at `0 bytes`. If a job fails and MOOSE leaves a CSV empty, missing, or corrupted, recover `time,V_over_V0_solver,dV_over_V0_solver` from the Slurm log with:

```bash
log=outputs/3d/puck_CASE/slurm_JOBID.out
out=outputs/3d/puck_CASE/puck_out_vv_from_slurm.csv
printf 'time,V_over_V0_solver,dV_over_V0_solver\n' > "$out"
sed -r 's/\x1B\[[0-9;]*[A-Za-z]//g' "$log" \
  | awk -F'|' '/^[[:space:]]*\|[[:space:]]*[0-9.+-]+e[+-][0-9]+[[:space:]]*\|/ { t=$2; v=$3; dv=$4; gsub(/[[:space:]]/,"",t); gsub(/[[:space:]]/,"",v); gsub(/[[:space:]]/,"",dv); print t "," v "," dv }' \
  | awk -F, '!seen[$1]++' >> "$out"
```

This recovered the 40k failed runs after `puck_out_solver_watch.csv` was left at `0 bytes`. Keep both paths: use MOOSE CSV when it survives, and use Slurm-log CSV recovery when it does not.

## Do not do these things

- Do not write Exodus or checkpoint outputs to scratch and then copy at job end. If the job fails, the copy-out may never happen.
- Do not use output overrides that set all CSV outputs to `execute_on = none` unless the user explicitly accepts losing those CSVs.
- Do not rely on `puck_out_solver_watch.csv` alone as the only copy of `V/V0`. Keep console fallback in the Slurm log.
- Do not put `BULLETPROOF_OUTPUTS.i` before another override that later disables or changes outputs.
- Do not use SNESVI/bounds with the current FSP stack unless explicitly retested; it caused PETSc/MOOSE DM conflicts in prior runs.
- Do not reintroduce the stiff nutrient penalty source; it made previously completing runs fail earlier.

## Quick rsync reminder

From WSL/local machine, copy a completed case like this. Keep a space between source and destination:

```bash
mkdir -p ~/projects/CURCRESULTS/puck_CASE
rsync -avP aism8845@dtn.rc.colorado.edu:/projects/aism8845/projects/ant/outputs/3d/puck_CASE/puck_out.e ~/projects/CURCRESULTS/puck_CASE/
rsync -avP aism8845@dtn.rc.colorado.edu:/projects/aism8845/projects/ant/outputs/3d/puck_CASE/'*.csv' ~/projects/CURCRESULTS/puck_CASE/
rsync -avP aism8845@dtn.rc.colorado.edu:/projects/aism8845/projects/ant/outputs/3d/puck_CASE/slurm_*.out ~/projects/CURCRESULTS/puck_CASE/
```

Do not quote a destination containing `~` unless you mean a literal directory named `~`.
