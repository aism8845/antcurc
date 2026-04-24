# ANT 3D Puck Jobs

Prepared for CURC Alpine `amilan` runs on the current `ant` checkout.

Files:
- `jobs/3d/submit_10k.sh`
- `jobs/3d/submit_20k.sh`
- `jobs/3d/submit_50k.sh`
- `jobs/3d/submit_all.sh`
- `scripts/run_puck_case_3d.sh`

Important implementation details:
- Uses `/projects/$USER/projects/ant` because that is the live Alpine checkout path.
- Uses `srun --cpu-bind=cores --hint=nomultithread`, not `mpiexec`.
- Activates `/projects/$USER/conda_envs/moose-hpc-2025.09.18`.
- Forces `Mesh/parallel_type=replicated` on the command line for production runs.
- Overrides the live input object paths:
  - `Mesh/base/file=...`
  - `UserObjects/phi_ref_solution/mesh=...`
- Writes runtime I/O to `$SLURM_SCRATCH`, then copies outputs back to:
  - `/projects/$USER/projects/ant/outputs/3d/puck_<size>_caseA`

Expected prerequisite files:
- `inputs/3d/puck_refined_symmetric_10k.msh`
- `inputs/3d/puck_refined_symmetric_20k.msh`
- `inputs/3d/puck_refined_symmetric_50k.msh`
- `inputs/3d/phi_10k.e`
- `inputs/3d/phi_20k.e`
- `inputs/3d/phi_50k.e`

Submit all three after the ANT build/test path is clean:

```bash
cd /projects/$USER/projects/ant
bash jobs/3d/submit_all.sh
```

Monitor:

```bash
squeue -u "$USER"
```
