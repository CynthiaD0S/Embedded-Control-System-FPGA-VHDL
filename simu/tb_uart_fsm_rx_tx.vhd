-- ---------------------------------------------------
--  Test Bench for UART FSM TX entity
-- ---------------------------------------------------

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

entity tb_uart_fsm_tx is
end;

architecture TEST of tb_uart_fsm_tx is

constant Period : time := 2 us; -- speed up simulation with a 100kHz clock

signal Clk      : std_logic := '0';
signal Reset    : std_logic := '1';
signal Tick_bit  : std_logic := '0';
signal Tick_half_bit  : std_logic := '0';
signal Start_TX  : STD_LOGIC :=  '0';
signal Data_TX : STD_LOGIC_VECTOR (7 downto 0);
signal TX : STD_LOGIC ; 
signal End_TX : STD_LOGIC;
signal Done : boolean;
signal Clear_FDIV, End_RX, Error_RX : std_logic;
signal Data_RX : STD_LOGIC_VECTOR ( 7 downto 0);

begin

-- System Inputs
Clk <= '0' when Done else not Clk after Period / 2;
Reset <= '1', '0' after Period;
Tick_bit <= '0' when Done else not Tick_bit after 2 us;
Tick_half_bit <= '0' when Done else not Tick_half_bit after 1 us;

-- Unit Under Test instanciation
UUT : entity work.UART_FSM_TX
port map ( Clk      	=> Clk,
			Reset		=> Reset,
			Tick_bit	=> Tick_bit,
			Start_TX	=> Start_TX,
			Data_TX		=> Data_TX,
			TX 			=> TX,
			End_TX		=> End_TX);
			
UUT_RX : entity work.UART_FSM_RX
port map ( 
			Clk      	=> Clk,
			Reset		=> Reset,
			Tick_half_bit	=> Tick_half_bit,
			RX 			=> TX,
			Data_RX		=> Data_RX,
			Clear_FDIV => Clear_FDIV,
			End_RX => End_RX,
			Error_RX		=> Error_RX);

-- Control Simulation and check outputs
process begin
	Start_TX <= '1';
	Data_TX <= "10101010";
	
	wait for 8 us;
	Start_TX <= '0';
	
	report "Checking Data";
	assert TX='1' report "Error on HUNDREDS 2" severity warning;
	wait for 90 us;
	Done <= true;
  wait;
end process;

end;