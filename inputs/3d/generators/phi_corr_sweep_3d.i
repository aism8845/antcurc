# 3D correlated phi_ref IC generator for length-scale sweeps.
#
# Method matches the existing tracked 3D IC workflow in this repo:
#   1. Seed phi_ref_ic with RandomIC on [phi0 - Aphi, phi0 + Aphi]
#   2. Diffuse that field with Dflt = 1.0
#   3. Stop at t_end = lcorr^2 / Dflt
#
# Notes:
# - This keeps consistency with the existing `phi_match2d_caseA*.i` files.
# - We intentionally keep the repo's historical `t_end = lcorr^2 / Dflt`
#   convention instead of introducing a new factor-of-2 definition.
# - Use the same seed across the sweep so only the smoothing scale changes.
#
# Example:
#   ./ant-opt -i inputs/3d/phi_corr_sweep_3d.i \
#     mesh_file=inputs/3d/puck_refined_symmetric_20k.msh \
#     phi0=0.08 Aphi=0.01 lcorr=0.20 seed=12345 \
#     Outputs/out/file_base=inputs/3d/phi_20k_phi008_lcorr020_aphi001

mesh_file = puck_refined_symmetric_20k.msh
phi0 = 0.08
Aphi = 0.01
lcorr = 0.20
seed = 12345

phi_min = ${fparse phi0 - Aphi}
phi_max = ${fparse phi0 + Aphi}

Dflt = 1.0
t_end = ${fparse lcorr * lcorr / Dflt}

[Mesh]
  parallel_type = distributed
  file = ${mesh_file}
[]

[Variables]
  [phi_ref_ic]
    family = LAGRANGE
    order = FIRST
  []
[]

[ICs]
  [phi_ref_rand]
    type = RandomIC
    variable = phi_ref_ic
    min = ${phi_min}
    max = ${phi_max}
    seed = ${seed}
  []
[]

[Kernels]
  [td]
    type = TimeDerivative
    variable = phi_ref_ic
  []
  [diff]
    type = Diffusion
    variable = phi_ref_ic
  []
[]

[Dampers]
  [bounds]
    type = BoundingValueNodalDamper
    variable = phi_ref_ic
    min_value = 1e-8
    max_value = 0.9999
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = LINEAR

  dt = ${fparse t_end / 20}
  dtmin = ${fparse t_end / 200}
  dtmax = ${fparse t_end / 10}
  end_time = ${t_end}

  petsc_options_iname = '-ksp_type -pc_type -ksp_rtol'
  petsc_options_value = 'cg hypre 1e-12'
[]

[Outputs]
  [out]
    type = Exodus
    file_base = outputs/3d/phi_corr_sweep_3d
    time_step_interval = 1
  []
[]
