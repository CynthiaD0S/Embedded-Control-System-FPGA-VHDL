-- ---------------------------------------------------
--  Test Bench for UART FSM TX entity
-- ---------------------------------------------------

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

entity tb_uart_fsm_tx is
end;

architecture TEST of tb_uart_fsm_tx is

constant Period : time := 10 ps; -- speed up simulation with a 100kHz clock

signal Clk      : std_logic := '0';
signal Reset    : std_logic := '1';
signal Tick_bit  : std_logic := '0';
signal Start_TX  : STD_LOGIC :=  '0';
signal Data_TX : STD_LOGIC_VECTOR (7 downto 0);
signal TX, End_TX : STD_LOGIC;
signal Done : boolean;


begin

-- System Inputs
CLK <= '0' when Done else not CLK after Period / 2;
RST <= '1', '0' after Period;
Tick_bit <= '0' when Done else not Tick_bit after 1 us - Period, Tick_bit after 8 us;

-- Unit Under Test instanciation
UUT : entity work.UART_FSM_TX
port map ( Clk      	=> Clk,
           Reset		=> Reset,
			Tick_bit	=> Tick_bit,
			Start_TX	=> Start_TX,
			Data_TX		=> Data_TX,
			TX 			=> TX,
			End_TX		=> End_TX);

-- Control Simulation and check outputs
process begin

	Reset <= '1';
	wait for 8 us;
	
	Start_TX <= '1';
	wait for 8 us;
  Done <= true;
  wait;
end process;

end;
