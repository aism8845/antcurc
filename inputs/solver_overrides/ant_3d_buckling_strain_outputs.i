# Element-local strain/deformation diagnostics for buckling analysis.
# These are generated through MOOSE SolidMechanics material-output support.
[AuxVariables]
  [phi_cell_ref_aux]
    family = MONOMIAL
    order = CONSTANT
  []
[]

[AuxKernels]
  [phi_cell_ref_out]
    type = MaterialRealAux
    variable = phi_cell_ref_aux
    property = phi_cell_ref
    execute_on = 'initial timestep_end'
  []
[]

[Physics]
  [SolidMechanics]
    [QuasiStatic]
      generate_output = 'deformation_gradient_xx deformation_gradient_xy deformation_gradient_xz deformation_gradient_yx deformation_gradient_yy deformation_gradient_yz deformation_gradient_zx deformation_gradient_zy deformation_gradient_zz strain_xx strain_xy strain_xz strain_yx strain_yy strain_yz strain_zx strain_zy strain_zz mechanical_strain_xx mechanical_strain_xy mechanical_strain_xz mechanical_strain_yx mechanical_strain_yy mechanical_strain_yz mechanical_strain_zx mechanical_strain_zy mechanical_strain_zz volumetric_strain l2norm_strain firstinv_strain secondinv_strain thirdinv_strain max_principal_strain mid_principal_strain min_principal_strain volumetric_mechanical_strain l2norm_mechanical_strain max_principal_mechanical_strain mid_principal_mechanical_strain min_principal_mechanical_strain'
      material_output_order = CONSTANT
      material_output_family = MONOMIAL
    []
  []
[]

[Outputs]
  [exodus]
    show = 'ux uy uz n phi_ref_ic phi_cell_ref_aux phi_cell_aux eta_aux kT1_aux k_diss_aux ke_aux kh_aux fa_aux gp_aux g_phi_ke_aux gate_total_aux press_aux J_aux J_nutr_aux Jdot_nutr_aux n_sink_aux D_phys_aux phi_cell_nutr_aux p_cell_aux J_Ec_aux b_E_cell_trace_aux chi_cell_aux E_mix_aux dke_dpc_aux feedback_strength_aux stress_xx_aux stress_yy_aux stress_zz_aux stress_xy_aux stress_xz_aux stress_yz_aux vonmises_aux cell_stress_xx_aux cell_stress_yy_aux cell_stress_zz_aux cell_stress_xy_aux cell_stress_xz_aux cell_stress_yz_aux gel_stress_xx_aux gel_stress_yy_aux gel_stress_zz_aux gel_stress_xy_aux gel_stress_xz_aux gel_stress_yz_aux deformation_gradient_xx deformation_gradient_xy deformation_gradient_xz deformation_gradient_yx deformation_gradient_yy deformation_gradient_yz deformation_gradient_zx deformation_gradient_zy deformation_gradient_zz strain_xx strain_xy strain_xz strain_yx strain_yy strain_yz strain_zx strain_zy strain_zz mechanical_strain_xx mechanical_strain_xy mechanical_strain_xz mechanical_strain_yx mechanical_strain_yy mechanical_strain_yz mechanical_strain_zx mechanical_strain_zy mechanical_strain_zz volumetric_strain l2norm_strain firstinv_strain secondinv_strain thirdinv_strain max_principal_strain mid_principal_strain min_principal_strain volumetric_mechanical_strain l2norm_mechanical_strain max_principal_mechanical_strain mid_principal_mechanical_strain min_principal_mechanical_strain'
  []
[]
