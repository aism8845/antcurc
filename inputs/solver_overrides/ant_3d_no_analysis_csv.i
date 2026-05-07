# Disable fragile analysis/profile CSV outputs for robust restart runs.
[Outputs]
  [analysis_csv]
    type = CSV
    execute_on = none
    show = ''
  []
  [surface_profile_csv]
    type = CSV
    execute_on = none
    execute_vector_postprocessors_on = none
    show = ''
  []
[]
