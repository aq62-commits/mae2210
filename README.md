# MAE 2210: Automobile A/C, R-134a Baseline and Conversion to R-1234yf

Solution to the portfolio project. Same evaporator capacity ($\dot Q_e = 6.50$ kW), $T_e = 5\,^\circ$C, $T_c = 50\,^\circ$C, $\eta_c = 0.75$.

- Full write-up (PDF): [`docs/solution.pdf`](docs/solution.pdf), source in [`docs/solution.tex`](docs/solution.tex)
- Reproduce the numbers: `python src/calc.py` (or `make calc`)
- Rebuild the PDF: `make pdf`

> **Data source:** the course R-1234yf tables were not supplied, so values come from the Honeywell Genetron HFO-1234yf SI table (IIR reference), linearly interpolated to 5 °C. Swap in your course-table values in `src/calc.py` and `docs/solution.tex` if they differ.

## Part A: Pressures

$$P_1 = 3.568 + \tfrac{1}{2}(3.807 - 3.568) = 3.688 \text{ bar}, \qquad P_2 = 12.794 \text{ bar}$$

$$r_p = \frac{12.794}{3.688} = 3.47 \quad (\text{R-134a: } 3.64,\ -4.7\%)$$

## Part B: States

| State | Description | P (bar) | h (kJ/kg) | s (kJ/kg·K) | v (m³/kg) |
|---|---|---|---|---|---|
| 1 | Sat. vapor, 5 °C | 3.688 | 364.53 | 1.5916 | 0.04847 |
| 2s | Isentropic outlet, $x = 0.983$ (two-phase) | 12.794 | 386.47 | 1.5916 | – |
| 2 | Actual outlet, superheated | 12.794 | 393.79 | – | – |
| 3 | Sat. liquid, 50 °C | 12.794 | 267.53 | 1.2235 | – |
| 4 | Two-phase, $x_4 = 0.387$ | 3.688 | 267.53 | – | – |

**State 2s is inside the saturation dome**, since $s_1 = 1.5916 < s_g(50\,^\circ\text{C}) = 1.5979$:

$$x_{2s} = \frac{1.5916 - 1.2235}{1.5979 - 1.2235} = 0.983, \qquad h_{2s} = 267.53 + 0.983\,(388.51 - 267.53) = 386.47 \text{ kJ/kg}$$

$$h_2 = h_1 + \frac{h_{2s} - h_1}{\eta_c} = 364.53 + \frac{386.47 - 364.53}{0.75} = 393.79 \text{ kJ/kg}$$

$h_2 > h_g(50\,^\circ\text{C}) = 388.51$, so the actual discharge is superheated vapor.

$$x_4 = \frac{267.53 - 206.30}{364.53 - 206.30} = 0.387 \quad (\text{R-134a: } 0.329)$$

## Part C: Performance

$$q_e = h_1 - h_4 = 364.53 - 267.53 = 97.00 \text{ kJ/kg}$$

$$\dot m = \frac{6.50}{97.00} = 0.06701 \text{ kg/s}$$

$$\dot W_c = \dot m (h_2 - h_1) = 0.06701\,(393.79 - 364.53) = 1.961 \text{ kW}$$

$$\mathrm{COP}_R = \frac{6.50}{1.961} = 3.315, \qquad \dot Q_c = 6.50 + 1.961 = 8.461 \text{ kW}$$

$$\dot V_1 = \dot m v_1 = 0.06701 \times 0.04847 = 0.003248 \text{ m}^3/\text{s} = 11.69 \text{ m}^3/\text{h}$$

## Part D: Comparison

| Quantity | R-134a | R-1234yf | Change |
|---|---|---|---|
| Evaporator pressure (bar) | 3.626 | 3.688 | +0.062 bar (+1.7%) |
| Condenser pressure (bar) | 13.189 | 12.794 | −0.395 bar (−3.0%) |
| Pressure ratio | 3.64 | 3.47 | −4.7% |
| Refrigeration effect (kJ/kg) | 129.20 | 97.00 | −24.9% |
| Mass flow (kg/s) | 0.05031 | 0.06701 | +33.2% |
| $x_4$ | 0.329 | 0.387 | +0.058 |
| Actual work $h_2 - h_1$ (kJ/kg) | 35.56 | 29.25 | −17.7% |
| Compressor power (kW) | 1.79 | 1.961 | +9.5% |
| Cooling COP | 3.63 | 3.315 | −8.7% |
| Condenser heat rejection (kW) | 8.29 | 8.461 | +2.1% |
| Inlet volume flow (m³/h) | 10.19 | 11.69 | +14.7% |

1. **Mass flow: +33.2%.** The refrigeration effect is smaller (97.00 vs 129.20 kJ/kg).
2. **Inlet volume flow: +14.7%.** Mass flow rises 33%, but R-1234yf vapor is denser ($v_1 = 0.04847$ vs 0.05625 m³/kg), which offsets part of it.
3. **Displacement:** $V_{d,yf}/V_{d,134a} = 11.69/10.19 = 1.147$, so about **+14.7%**.
4. **Compressor power: +9.5%.** Work per kg drops 17.7%, but the 33% higher flow outweighs it.
5. **COP: −8.7%.** The refrigeration effect falls (−24.9%) more than the work per kg (−17.7%).
6. **Condenser heat rejection: +2.1%** (+0.17 kW), equal to the increase in compressor power.
7. **Pressures:** evaporator +0.062 bar, condenser −0.395 bar.
8. **Why components change:** the compressor needs about 15% more displacement and a different discharge condition. The expansion valve must pass 33% more mass flow with a different pressure drop (9.106 vs 9.563 bar) and a higher flash-gas fraction (0.387 vs 0.329). The heat exchangers see different flows and a slightly larger rejection load.

## Notes

Simplified cycle: no pressure losses, superheat or subcooling. $v_1$ comes from a three-digit density, so $\dot V_1$ may differ by about ±0.5% against other tables.
