[AuxVariables]
  [p_cell_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [J_Ec_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [b_E_cell_trace_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [chi_cell_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [E_mix_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [dke_dpc_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [feedback_strength_aux]
    family = MONOMIAL
    order = CONSTANT
  []

  [stress_xx_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [stress_yy_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [stress_zz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [stress_xy_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [stress_xz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [stress_yz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [vonmises_aux]
    family = MONOMIAL
    order = CONSTANT
  []

  [cell_stress_xx_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [cell_stress_yy_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [cell_stress_zz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [cell_stress_xy_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [cell_stress_xz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [cell_stress_yz_aux]
    family = MONOMIAL
    order = CONSTANT
  []

  [gel_stress_xx_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [gel_stress_yy_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [gel_stress_zz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [gel_stress_xy_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [gel_stress_xz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
  [gel_stress_yz_aux]
    family = MONOMIAL
    order = CONSTANT
  []
[]

[AuxKernels]
  [p_cell_out]
    type = MaterialRealAux
    variable = p_cell_aux
    property = p_cell
    execute_on = 'initial timestep_end'
  []
  [J_Ec_out]
    type = MaterialRealAux
    variable = J_Ec_aux
    property = J_Ec
    execute_on = 'initial timestep_end'
  []
  [b_E_cell_trace_out]
    type = MaterialRealAux
    variable = b_E_cell_trace_aux
    property = b_E_cell_trace
    execute_on = 'initial timestep_end'
  []
  [chi_cell_out]
    type = MaterialRealAux
    variable = chi_cell_aux
    property = chi_cell
    execute_on = 'initial timestep_end'
  []
  [E_mix_out]
    type = MaterialRealAux
    variable = E_mix_aux
    property = E_mix_tangent
    execute_on = 'initial timestep_end'
  []
  [dke_dpc_out]
    type = MaterialRealAux
    variable = dke_dpc_aux
    property = dke_dpc
    execute_on = 'initial timestep_end'
  []
  [feedback_strength_out]
    type = MaterialRealAux
    variable = feedback_strength_aux
    property = feedback_strength
    execute_on = 'initial timestep_end'
  []

  [stress_xx_out]
    type = RankTwoAux
    variable = stress_xx_aux
    rank_two_tensor = cauchy_stress
    index_i = 0
    index_j = 0
    execute_on = 'initial timestep_end'
  []
  [stress_yy_out]
    type = RankTwoAux
    variable = stress_yy_aux
    rank_two_tensor = cauchy_stress
    index_i = 1
    index_j = 1
    execute_on = 'initial timestep_end'
  []
  [stress_zz_out]
    type = RankTwoAux
    variable = stress_zz_aux
    rank_two_tensor = cauchy_stress
    index_i = 2
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [stress_xy_out]
    type = RankTwoAux
    variable = stress_xy_aux
    rank_two_tensor = cauchy_stress
    index_i = 0
    index_j = 1
    execute_on = 'initial timestep_end'
  []
  [stress_xz_out]
    type = RankTwoAux
    variable = stress_xz_aux
    rank_two_tensor = cauchy_stress
    index_i = 0
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [stress_yz_out]
    type = RankTwoAux
    variable = stress_yz_aux
    rank_two_tensor = cauchy_stress
    index_i = 1
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [vonmises_out]
    type = RankTwoScalarAux
    variable = vonmises_aux
    rank_two_tensor = cauchy_stress
    scalar_type = VonMisesStress
    execute_on = 'initial timestep_end'
  []

  [cell_stress_xx_out]
    type = RankTwoAux
    variable = cell_stress_xx_aux
    rank_two_tensor = sigma_cell
    index_i = 0
    index_j = 0
    execute_on = 'initial timestep_end'
  []
  [cell_stress_yy_out]
    type = RankTwoAux
    variable = cell_stress_yy_aux
    rank_two_tensor = sigma_cell
    index_i = 1
    index_j = 1
    execute_on = 'initial timestep_end'
  []
  [cell_stress_zz_out]
    type = RankTwoAux
    variable = cell_stress_zz_aux
    rank_two_tensor = sigma_cell
    index_i = 2
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [cell_stress_xy_out]
    type = RankTwoAux
    variable = cell_stress_xy_aux
    rank_two_tensor = sigma_cell
    index_i = 0
    index_j = 1
    execute_on = 'initial timestep_end'
  []
  [cell_stress_xz_out]
    type = RankTwoAux
    variable = cell_stress_xz_aux
    rank_two_tensor = sigma_cell
    index_i = 0
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [cell_stress_yz_out]
    type = RankTwoAux
    variable = cell_stress_yz_aux
    rank_two_tensor = sigma_cell
    index_i = 1
    index_j = 2
    execute_on = 'initial timestep_end'
  []

  [gel_stress_xx_out]
    type = RankTwoAux
    variable = gel_stress_xx_aux
    rank_two_tensor = sigma_gel
    index_i = 0
    index_j = 0
    execute_on = 'initial timestep_end'
  []
  [gel_stress_yy_out]
    type = RankTwoAux
    variable = gel_stress_yy_aux
    rank_two_tensor = sigma_gel
    index_i = 1
    index_j = 1
    execute_on = 'initial timestep_end'
  []
  [gel_stress_zz_out]
    type = RankTwoAux
    variable = gel_stress_zz_aux
    rank_two_tensor = sigma_gel
    index_i = 2
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [gel_stress_xy_out]
    type = RankTwoAux
    variable = gel_stress_xy_aux
    rank_two_tensor = sigma_gel
    index_i = 0
    index_j = 1
    execute_on = 'initial timestep_end'
  []
  [gel_stress_xz_out]
    type = RankTwoAux
    variable = gel_stress_xz_aux
    rank_two_tensor = sigma_gel
    index_i = 0
    index_j = 2
    execute_on = 'initial timestep_end'
  []
  [gel_stress_yz_out]
    type = RankTwoAux
    variable = gel_stress_yz_aux
    rank_two_tensor = sigma_gel
    index_i = 1
    index_j = 2
    execute_on = 'initial timestep_end'
  []
[]

[Postprocessors]
  [avg_p_cell_analysis]
    type = ElementAverageValue
    variable = p_cell_aux
    execute_on = 'initial timestep_end'
    outputs = 'analysis_csv'
  []
  [avg_J_Ec_analysis]
    type = ElementAverageValue
    variable = J_Ec_aux
    execute_on = 'initial timestep_end'
    outputs = 'analysis_csv'
  []
  [avg_chi_cell_analysis]
    type = ElementAverageValue
    variable = chi_cell_aux
    execute_on = 'initial timestep_end'
    outputs = 'analysis_csv'
  []
  [avg_E_mix_analysis]
    type = ElementAverageValue
    variable = E_mix_aux
    execute_on = 'initial timestep_end'
    outputs = 'analysis_csv'
  []
  [avg_feedback_strength_analysis]
    type = ElementAverageValue
    variable = feedback_strength_aux
    execute_on = 'initial timestep_end'
    outputs = 'analysis_csv'
  []
  [avg_vonmises_analysis]
    type = ElementAverageValue
    variable = vonmises_aux
    execute_on = 'initial timestep_end'
    outputs = 'analysis_csv'
  []
[]

[Outputs]
  [analysis_csv]
    type = CSV
    show = 'avg_n_analysis avg_phi_cell_analysis avg_phi_cell_nutr_analysis avg_ke_analysis avg_kh_analysis avg_fa_analysis avg_gp_analysis avg_press_analysis avg_J_analysis avg_D_phys_analysis avg_n_sink_analysis avg_p_cell_analysis avg_J_Ec_analysis avg_chi_cell_analysis avg_E_mix_analysis avg_feedback_strength_analysis avg_vonmises_analysis V_over_V0 dV_over_V0 dV_percent'
  []
  [exodus]
    show = 'ux uy uz n phi_ref_ic phi_cell_aux eta_aux kT1_aux k_diss_aux ke_aux kh_aux fa_aux gp_aux g_phi_ke_aux gate_total_aux press_aux J_aux J_nutr_aux Jdot_nutr_aux n_sink_aux D_phys_aux phi_cell_nutr_aux p_cell_aux J_Ec_aux b_E_cell_trace_aux chi_cell_aux E_mix_aux dke_dpc_aux feedback_strength_aux stress_xx_aux stress_yy_aux stress_zz_aux stress_xy_aux stress_xz_aux stress_yz_aux vonmises_aux cell_stress_xx_aux cell_stress_yy_aux cell_stress_zz_aux cell_stress_xy_aux cell_stress_xz_aux cell_stress_yz_aux gel_stress_xx_aux gel_stress_yy_aux gel_stress_zz_aux gel_stress_xy_aux gel_stress_xz_aux gel_stress_yz_aux'
  []
[]
