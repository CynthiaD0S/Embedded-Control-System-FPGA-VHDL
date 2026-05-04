puts "Simulation script for ModelSim "

vlib work

vcom -93 IP_Servo.vhd
vcom -93 tb_IP_UART.vhd

vsim tb_IP_UART

add wave -position end  sim:/tb_ip_uart/Clk
add wave -position end  sim:/tb_ip_uart/Angle
add wave -position end  sim:/tb_ip_uart/PWM
add wave -position end  sim:/tb_ip_uart/uut/state

add wave -position end  sim:/tb_ip_uart/uut/count20ms
add wave -position end  sim:/tb_ip_uart/uut/countAngle
add wave -position end  sim:/tb_ip_uart/uut/divisorAngle
add wave -position end  sim:/tb_ip_uart/uut/divisor20ms
run -a