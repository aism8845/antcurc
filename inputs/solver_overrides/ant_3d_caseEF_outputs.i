[Postprocessors]
  [V_over_V0_solver]
    type = ParsedPostprocessor
    expression = 'avg_J'
    pp_names = 'avg_J'
    execute_on = 'initial timestep_end'
    outputs = 'solver_watch console'
  []
  [dV_over_V0_solver]
    type = ParsedPostprocessor
    expression = 'avg_J - 1'
    pp_names = 'avg_J'
    execute_on = 'initial timestep_end'
    outputs = 'solver_watch console'
  []
[]

[Outputs]
  [console]
    execute_postprocessors_on = 'initial timestep_end final'
    show = 'V_over_V0_solver dV_over_V0_solver'
    max_rows = 20
  []
  [csv]
    execute_on = none
  []
  [solver_watch]
    show = 'dt nonlinear_its linear_its avg_n n_min n_max avg_phi_cell min_phi_cell max_phi_cell avg_phi_cell_nutr avg_ke max_ke avg_kh max_kh avg_kT1 avg_k_diss avg_eta avg_fa min_fa avg_gp min_gp avg_press min_press max_press avg_J min_J avg_J_nutr avg_Jdot_nutr avg_D_phys min_D_phys avg_n_sink V_over_V0_solver dV_over_V0_solver'
  []
  [analysis_csv]
    execute_on = none
  []
  [surface_profile_csv]
    execute_on = none
    execute_vector_postprocessors_on = none
  []
[]
