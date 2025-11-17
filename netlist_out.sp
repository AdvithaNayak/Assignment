.SUBCKT INV IN OUT VDD GND

M1 OUT IN GND GND NMOS W=1u L=0.18u 
MNOS_IN OUT IN GND GND NMOS W=1u L=0.18u ; Tab after name
MPMOS_LOAD OUT IN VDD VDD PMOS W=2u L=0.18u 
M_P_LOAD OUT VDD VDD VDD PMOS_DEP N=1u L=1u
.ENDS INV

*Main circuit instantiation
Vdd vdd 0 1.8 ;Extra tab
Vss gnd 0 0
Vin in gnd PULSE(0 1.8 0 1ns 1ns 5ns 10ns)

Rload out gnd 10k ; Multiple spaces

Xinv1 in out vdd gnd INV

*This line should NOT be changed
C_out out gnd 1pF
.END

