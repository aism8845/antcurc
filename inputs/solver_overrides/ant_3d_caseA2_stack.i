# Case A2: original 20k IC, Case-A-like transport/material stack with hard n >= 0.

end_time = 30
dt = 0.02
n_supply = 1.0

G_cell = 1.0
K_cell = 10.0
ke0 = 0.3
p_star = 1.0
k_t = 0.0

G_gel = 0.10
Im = 100.0
kD0 = 0.0
kDinf = 0.0
sig_yield = 1.0
n_kD = 2.0

phi0 = 0.08
k_ap = 0.0
epsilon = 1e-7

nut_str = 0.05
m_nut = 3
D_nutrient = 10
D_floor = 0.1
gamma_n0 = 750
phi_max = 0.9
crowd_exp = 2.0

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
