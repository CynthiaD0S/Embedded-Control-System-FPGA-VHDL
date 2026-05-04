

LIBRARY ieee;
USE ieee.std_logic_1164.all; 


ENTITY IP_UART_TX is
	PORT
	(
		CLK 	:  IN  STD_LOGIC;
		Reset 	:  IN  STD_LOGIC;
		Start_TX: in STD_LOGIC;
		Data_TX : in STD_LOGIC_VECTOR (7 downto 0);
		TX, End_TX : out STD_LOGIC);
END entity;

ARCHITECTURE RTL OF IP_UART_TX IS 
	signal Tick1ms : std_logic;
	signal s1 : std_logic := '0' ;
	signal s2 : std_logic := '0' ;

BEGIN 
	
	FDIV_TX :  entity work.FDIV_TX port map(CLK,Reset,Tick1ms);
	UART_FSM_TX : entity work.UART_FSM_TX port map(Reset, CLK, Start_TX, Tick1ms, Data_TX,s1, s2 );
	
	TX <= s1;
	End_TX <= s2;

END architecture;