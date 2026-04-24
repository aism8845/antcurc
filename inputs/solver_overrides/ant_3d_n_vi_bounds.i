n_min_guard = 0.0
petsc_snes_type = vinewtonrsls

[AuxVariables]
  [bounds_dummy]
    family = LAGRANGE
    order = FIRST
  []
[]

[Bounds]
  active = 'n_lower_bound'
  [n_lower_bound]
    type = ConstantBounds
    variable = bounds_dummy
    bounded_variable = n
    bound_type = lower
    bound_value = ${n_min_guard}
  []
[]
