# MAE 2210: Automobile A/C, R-134a Baseline and Conversion to R-1234yf

Solution to the portfolio project. Same evaporator capacity ($\dot Q_e = 6.50$ kW), $T_e = 5\,^\circ$C, $T_c = 50\,^\circ$C, $\eta_c = 0.75$.

- Full write-up (PDF): [`docs/solution.pdf`](docs/solution.pdf), source in [`docs/solution.tex`](docs/solution.tex)
- Property data: [`data/R1234yf_Property_Tables_MAE2210.xlsx`](data/R1234yf_Property_Tables_MAE2210.xlsx)
- Reproduce the numbers: `pip install openpyxl` then `python src/calc.py` (or `make calc`)
- Rebuild the PDF: `make pdf`

> **Data source:** all R-1234yf values come from the supplied workbook (2025 ASHRAE Handbook saturation data; Chemours Opteon YF superheated data). Both 5 °C and 50 °C are tabulated directly, so no interpolation was needed for the saturation states.

## Property values used

| T (°C) | P_sat (bar) | v_g (m³/kg) | h_f (kJ/kg) | h_g (kJ/kg) | s_f (kJ/kg·K) | s_g (kJ/kg·K) |
|---|---|---|---|---|---|---|
| 5 | 3.73075 | 0.048235 | 206.51 | 366.52 | 1.0234 | 1.5987 |
| 50 | 13.023 | 0.01318 | 269.85 | 391.98 | 1.2312 | 1.6092 |

## Part A: Pressures

$$P_1 = P_4 = 3.731 \text{ bar}, \qquad P_2 = P_3 = 13.023 \text{ bar}$$

$$r_p = \frac{13.023}{3.731} = 3.49 \quad (\text{R-134a: } 3.64,\ -4.1\%)$$

## Part B: States

| State | Description | P (bar) | h (kJ/kg) | s (kJ/kg·K) | v (m³/kg) |
|---|---|---|---|---|---|
| 1 | Sat. vapor, 5 °C | 3.731 | 366.52 | 1.5987 | 0.048235 |
| 2s | Isentropic outlet, $x = 0.972$ (two-phase) | 13.023 | 388.59 | 1.5987 | – |
| 2 | Actual outlet, superheated (≈ 53 °C) | 13.023 | 395.94 | – | – |
| 3 | Sat. liquid, 50 °C | 13.023 | 269.85 | 1.2312 | – |
| 4 | Two-phase, $x_4 = 0.396$ | 3.731 | 269.85 | – | – |

**State 2s is inside the saturation dome**, since $s_1 = 1.5987 < s_g(50\,^\circ\text{C}) = 1.6092$:

$$x_{2s} = \frac{1.5987 - 1.2312}{1.6092 - 1.2312} = 0.972, \qquad h_{2s} = 269.85 + 0.972\,(391.98 - 269.85) = 388.59 \text{ kJ/kg}$$

$$h_2 = h_1 + \frac{h_{2s} - h_1}{\eta_c} = 366.52 + \frac{388.59 - 366.52}{0.75} = 395.94 \text{ kJ/kg}$$

$h_2 > h_g(50\,^\circ\text{C}) = 391.98$, so the actual discharge is superheated vapor. Interpolating the 13 bar column of the superheated table (392.0 kJ/kg at 50 °C, 398.3 kJ/kg at 55 °C) gives $T_2 \approx 53\,^\circ$C as an approximate check.

$$x_4 = \frac{269.85 - 206.51}{366.52 - 206.51} = 0.396 \quad (\text{R-134a: } 0.329)$$

## Part C: Performance

$$q_e = h_1 - h_4 = 366.52 - 269.85 = 96.67 \text{ kJ/kg}$$

$$\dot m = \frac{6.50}{96.67} = 0.06724 \text{ kg/s}$$

$$\dot W_c = \dot m (h_2 - h_1) = 0.06724\,(395.94 - 366.52) = 1.978 \text{ kW}$$

$$\mathrm{COP}_R = \frac{6.50}{1.978} = 3.286, \qquad \dot Q_c = 6.50 + 1.978 = 8.478 \text{ kW}$$

$$\dot V_1 = \dot m v_1 = 0.06724 \times 0.048235 = 0.003243 \text{ m}^3/\text{s} = 11.68 \text{ m}^3/\text{h}$$

## Part D: Comparison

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

1. **Mass flow: +33.6%.** The refrigeration effect is smaller (96.67 vs 129.20 kJ/kg).
2. **Inlet volume flow: +14.6%.** Mass flow rises 33.6%, but R-1234yf vapor is denser ($v_1 = 0.04824$ vs 0.05625 m³/kg, about 14% smaller), which offsets part of it.
3. **Displacement:** $V_{d,yf}/V_{d,134a} = 11.68/10.19 = 1.146$, so about **+14.6%**.
4. **Compressor power: +10.5%.** Work per kg drops 17.3%, but the 33.6% higher flow outweighs it.
5. **COP: −9.5%.** The refrigeration effect falls (−25.2%) more than the work per kg (−17.3%).
6. **Condenser heat rejection: +2.3%** (+0.19 kW), equal to the increase in compressor power.
7. **Pressures:** evaporator +0.105 bar, condenser −0.166 bar.
8. **Why components change:** the compressor needs about 15% more displacement and is re-matched for about 10% more power. The expansion valve must pass 33.6% more mass flow with a slightly smaller pressure drop (9.292 vs 9.563 bar) and a higher flash-gas fraction (0.396 vs 0.329). The heat exchangers see different flows and a slightly larger rejection load.

## Notes

Simplified cycle: no pressure losses, superheat or subcooling. The workbook's temperature table is built from ASHRAE data with intermediate entries linearly interpolated, so small differences against other tables are expected. Absolute enthalpies are not compared between refrigerants because they depend on each table's reference state.
