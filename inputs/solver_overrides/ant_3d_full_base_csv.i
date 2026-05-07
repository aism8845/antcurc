# Also write the solver-watch postprocessor set to the base CSV output.
# This makes puck_out.csv exist in addition to puck_out_solver_watch.csv,
# puck_out_analysis.csv, and the surface profile CSV files.
[Postprocessors]
  [dt]
    outputs = 'solver_watch csv'
  []
  [nonlinear_its]
    outputs = 'solver_watch csv'
  []
  [linear_its]
    outputs = 'solver_watch csv'
  []
  [avg_n]
    outputs = 'solver_watch csv'
  []
  [n_min]
    outputs = 'solver_watch csv'
  []
  [n_max]
    outputs = 'solver_watch csv'
  []
  [avg_phi_cell]
    outputs = 'solver_watch csv'
  []
  [min_phi_cell]
    outputs = 'solver_watch csv'
  []
  [max_phi_cell]
    outputs = 'solver_watch csv'
  []
  [avg_phi_cell_nutr]
    outputs = 'solver_watch csv'
  []
  [avg_ke]
    outputs = 'solver_watch csv'
  []
  [max_ke]
    outputs = 'solver_watch csv'
  []
  [avg_kh]
    outputs = 'solver_watch csv'
  []
  [max_kh]
    outputs = 'solver_watch csv'
  []
  [avg_kT1]
    outputs = 'solver_watch csv'
  []
  [avg_k_diss]
    outputs = 'solver_watch csv'
  []
  [avg_eta]
    outputs = 'solver_watch csv'
  []
  [avg_fa]
    outputs = 'solver_watch csv'
  []
  [min_fa]
    outputs = 'solver_watch csv'
  []
  [avg_gp]
    outputs = 'solver_watch csv'
  []
  [min_gp]
    outputs = 'solver_watch csv'
  []
  [avg_press]
    outputs = 'solver_watch csv'
  []
  [min_press]
    outputs = 'solver_watch csv'
  []
  [max_press]
    outputs = 'solver_watch csv'
  []
  [avg_J]
    outputs = 'solver_watch csv'
  []
  [min_J]
    outputs = 'solver_watch csv'
  []
  [avg_J_nutr]
    outputs = 'solver_watch csv'
  []
  [avg_Jdot_nutr]
    outputs = 'solver_watch csv'
  []
  [avg_D_phys]
    outputs = 'solver_watch csv'
  []
  [min_D_phys]
    outputs = 'solver_watch csv'
  []
  [avg_n_sink]
    outputs = 'solver_watch csv'
  []
  [V_over_V0_solver]
    outputs = 'solver_watch console csv'
  []
  [dV_over_V0_solver]
    outputs = 'solver_watch console csv'
  []
[]

[Outputs]
  [csv]
    type = CSV
    execute_on = 'initial timestep_end final'
    show = 'dt nonlinear_its linear_its avg_n n_min n_max avg_phi_cell min_phi_cell max_phi_cell avg_phi_cell_nutr avg_ke max_ke avg_kh max_kh avg_kT1 avg_k_diss avg_eta avg_fa min_fa avg_gp min_gp avg_press min_press max_press avg_J min_J avg_J_nutr avg_Jdot_nutr avg_D_phys min_D_phys avg_n_sink V_over_V0_solver dV_over_V0_solver'
  []
[]
