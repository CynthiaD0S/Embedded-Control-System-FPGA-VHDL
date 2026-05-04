

LIBRARY ieee;
USE ieee.std_logic_1164.all; 


ENTITY IP_UART_RX is
	PORT
	(
		CLK 	:  IN  STD_LOGIC;
		Reset 	:  IN  STD_LOGIC;
		RX: in STD_LOGIC;
		Data_RX : out STD_LOGIC_VECTOR (7 downto 0);
		Error_RX, End_RX : out STD_LOGIC);
END entity;

ARCHITECTURE RTL OF IP_UART_RX IS 
	signal Tickhalfms : std_logic;
	signal clearFdiv : std_logic;
	signal data  : STD_LOGIC_VECTOR(7 downto 0);
	signal s1, s2 :  std_logic;

BEGIN 
	FDIV_RX :  entity work.FDIV_RX port map(CLK,clearFdiv,Reset, Tickhalfms);
	UART_FSM_RX : entity work.UART_FSM_RX port map(Reset, CLK, Tickhalfms, RX, data, clearFdiv, s1, s2 );
	Data_RX <= data;
	Error_RX <= s1;
	End_RX <= s2;

END architecture;