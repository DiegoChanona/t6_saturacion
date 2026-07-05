# Compilar archivos fuente (orden de dependencias)
vlog ../src/ppa.sv
vlog ../src/adder_sat.sv
vlog ../src/tb/tb_adder_sat.sv

# Simular el testbench
vsim tb_adder_sat
run -all
quit -f