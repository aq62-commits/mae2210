# MAE 2210: Automobile Air-Conditioning System

## Part A: Determine the R-1234yf operating pressures

1. evaporator pressure at $\deg$ C; $$P_1 = P_4 = 3.731 \text{ bar}$$

2. condenser pressure at 50 $\deg$ C; , $$P_2 = P_3 = 13.023 \text{ bar}$$

3. $$r_p = \frac{13.023}{3.731} = 3.49 \quad (\text{R-134a: } 3.64, \quad \frac{3.49-3.64}{3.49}= -4.1\%)$$

## Part B: Determine the four thermodynamic states


| State | Description | P (bar) | h (kJ/kg) | s (kJ/kg·K) | v (m³/kg) |
|---|---|---|---|---|---|
| 1 | Sat. vapor, 5 °C | 3.731 | 366.52 | 1.5987 | 0.048235 |
| 2s | Isentropic outlet, $x = 0.972$ (two-phase) | 13.023 | 388.59 | 1.5987 | – |
| 2 | Actual outlet, superheated (≈ 53 °C) | 13.023 | 395.94 | – | – |
| 3 | Sat. liquid, 50 °C | 13.023 | 269.85 | 1.2312 | – |
| 4 | Two-phase, $x_4 = 0.396$ | 3.731 | 269.85 | – | – |

$s_1 = 1.5987 < s_g(50\,^\circ\text{C}) = 1.6092$

$$x_{2s} = \frac{1.5987 - 1.2312}{1.6092 - 1.2312} = 0.972, \qquad h_{2s} = 269.85 + 0.972\,(391.98 - 269.85) = 388.59 \text{ kJ/kg}$$

$$h_2 = h_1 + \frac{h_{2s} - h_1}{\eta_c} = 366.52 + \frac{388.59 - 366.52}{0.75} = 395.94 \text{ kJ/kg}$$

$h_2 > h_g(50\,^\circ\text{C}) = 391.98$

$$x_4 = \frac{269.85 - 206.51}{366.52 - 206.51} = 0.396 $$

## Part C: Calculate R-1234yf system performance

1. $$q_e = h_1 - h_4 = 366.52 - 269.85 = 96.67 \text{ kJ/kg}$$

2. $$\dot m = \frac{6.50}{96.67} = 0.06724 \text{ kg/s}$$

3. $$\dot W_c = \dot m (h_2 - h_1) = 0.06724\,(395.94 - 366.52) = 1.978 \text{ kW}$$

4. $$\mathrm{COP}_R = \frac{6.50}{1.978} = 3.286$$
  
5. $$\dot Q_c = 6.50 + 1.978 = 8.478 \text{ kW}$$

6. $$\dot V_1 = \dot m v_1 = 0.06724 \times 0.048235 = 0.003243 \text{ m}^3/\text{s} = 11.68 \text{ m}^3/\text{h}$$

## Part D: Evaluate the conversion

| Quantity | R-134a | R-1234yf | Change |
|---|---|---|---|
| Evaporator pressure (bar) | 3.626 | 3.731 | +0.105 bar (+2.9%) |
| Condenser pressure (bar) | 13.189 | 13.023 | −0.166 bar (−1.3%) |
| Pressure ratio | 3.64 | 3.49 | −4.1% |
| Refrigeration effect (kJ/kg) | 129.20 | 96.67 | −25.2% |
| Mass flow (kg/s) | 0.05031 | 0.06724 | +33.6% |
| $x_4$ | 0.329 | 0.396 | +0.067 |
| Isentropic work $h_{2s} - h_1$ (kJ/kg) | 26.67 | 22.07 | −17.2% |
| Actual work $h_2 - h_1$ (kJ/kg) | 35.56 | 29.42 | −17.3% |
| Compressor power (kW) | 1.79 | 1.978 | +10.5% |
| Cooling COP | 3.63 | 3.286 | −9.5% |
| Condenser heat rejection (kW) | 8.29 | 8.478 | +2.3% |
| Inlet volume flow (m³/h) | 10.19 | 11.68 | +14.6% |

1. $\frac{3.731-3.636}{3.731} = 2.90\%$
2. $\frac{13.023-13.189}{13.023} = -1.30%$
3. $V_{d,yf}/V_{d,134a} = 11.68/10.19 = 1.146$, so about **+14.6%**
4. $\frac{1.978-1.79}{1.978} = 10.50%$
5. $\frac{3.286-3.63}{3.286} = -9.50%$
6. $\frac{8.478-8.29}{8.478} = 2.30%$
7. evaporator by +0.105 bar, condenser by −0.166 bar
8. it may still require changes to the compressor and expansion valve even when the temps are unchanged because the compressor needs about 15% more displacement and gets about 10% more power, while the expansion valve needs about 33.6% more mass flow, smaller pressure drop, and a higher flash-gas fraction.
