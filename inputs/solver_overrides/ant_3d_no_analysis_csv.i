# Disable fragile analysis/profile CSV outputs for robust restart runs.
[Outputs]
  [analysis_csv]
    execute_on = none
  []
  [surface_profile_csv]
    execute_on = none
    execute_vector_postprocessors_on = none
  []
[]
