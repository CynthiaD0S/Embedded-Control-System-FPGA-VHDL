puts "Simulation script for ModelSim "

vlib work

vcom -93 UART_RX/FDIV_RX.vhd
vcom -93 UART_RX/UART_FSM_RX.vhd
vcom -93 UART_RX/IP_UART_RX.vhd

vcom -93 UART_TX/FDIV_TX.vhd
vcom -93 UART_TX/UART_FSM_TX.vhd
vcom -93 UART_TX/IP_UART_TX.vhd

vcom -93 IP_SERVO/IP_SERVO.vhd
vcom -93 IP_SERVO/SEVEN_SEG.vhd
vcom -93 IP_SERVO/IP_Telemetre.vhd

vcom -93 IP_UART.vhd
vcom -93 TOP_LEVEL.vhd
