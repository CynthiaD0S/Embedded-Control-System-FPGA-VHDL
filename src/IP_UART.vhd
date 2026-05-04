LIBRARY ieee;
USE ieee.std_logic_1164.all; 



ENTITY IP_UART is
	PORT
	(
		CLK		: 	IN  STD_LOGIC;
		RESET 	:  IN  STD_LOGIC;
		
		--reception
		RX			:  IN  STD_LOGIC;
		Data_RX	: 	OUT STD_LOGIC_VECTOR(7 downto 0);
		Error_RX	: 	OUT STD_LOGIC;
		End_RX	: 	OUT STD_LOGIC;
		
		--transmission
		Start_TX :	IN STD_LOGIC;
		Data_TX 	:	IN STD_LOGIC_VECTOR(7 downto 0);		
		TX			:  OUT  STD_LOGIC;
		END_TX	:  OUT STD_LOGIC ) ;
END entity;

ARCHITECTURE RTL OF IP_UART IS 
	signal transmission : std_logic := '0';
	signal donnesRX		: std_logic_vector(7 downto 0) := (others => '0');
BEGIN 
	
	TX <= transmission ;
	Data_RX <= donnesRX;
	IP_UART_RX :  entity work.IP_UART_RX port map(CLK,Reset, RX, donnesRX, Error_RX, End_RX  );
	IP_UART_TX :  entity work.IP_UART_TX port map(CLK, Reset, Start_TX, Data_TX, transmission, END_TX );


END architecture;