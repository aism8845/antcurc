# Match the 1D MATLAB elastic-limit model parameters as closely as this 3D ANT stack allows.
# Any unspecified or unsupported parameters are intentionally left at the inherited values.

end_time = 48

dt = 0.02
n_supply = 1.0

G_cell = 1.0
K_cell = 2.6666666667
ke0 = 0.25
p_star = 0.64
k_t = 0.0

G_gel = 0.01
Im = 100.0
kD0 = 0.0
kDinf = 0.0
sig_yield = 1.0
n_kD = 1.0

phi0 = 0.08
k_ap = 0.0
epsilon = 1e-7

nut_str = 0.005
m_nut = 2.0
D_nutrient = 10.0
D_floor = 0.1
gamma_n0 = 800.0
phi_max = 0.95
crowd_exp = 2.0

ICs/n0/value = 0.0
Materials/mix/t_str = 3.982141176189291
Materials/mix/m_exp = 4.0
Materials/mix/phi_bulk_floor = 0.01
