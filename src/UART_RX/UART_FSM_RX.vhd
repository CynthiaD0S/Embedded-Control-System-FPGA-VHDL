-- UART_FSM_TX.vhd
--

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

-- ---------------------------------------
    Entity UART_FSM_RX is
-- ---------------------------------------
      Port ( Reset, Clk : in STD_LOGIC;
				Tick_half_bit, RX: in STD_LOGIC;
				Data_RX : out STD_LOGIC_VECTOR (7 downto 0); 
				Clear_FDIV, Error_RX, End_RX : out STD_LOGIC);
end UART_FSM_RX;

-- ---------------------------------------
    Architecture RTL of UART_FSM_RX is
-- ---------------------------------------
--définition state
type StateType is (E1,E2,E3,E4,E5,E6,E7,E8,E9,E10,E11,Err);
signal state : StateType ; 
--signal count
signal cnt : integer range 0 to 10;
--signal de sortie pour TX
-- -------------------------------------

begin
	
	process(Clk,Reset)
	begin
	
		if Reset = '1' then
			state <= E1;
			End_RX <= '0';
			Error_RX <= '0';
			Clear_FDIV <= '0';
			Data_RX <= (others => '0');
			cnt <= 0;
		elsif Rising_edge(Clk) then
			case State is
				when E1 =>
					if RX = '0' then
					
						state <= E2;
					else 
						End_RX <= '0';
						Error_RX <= '0';
						cnt <= 0;
						
					end if;
				when E2 =>
					Clear_FDIV <= '1';
					state <= E3;
				when E3 =>
					Clear_FDIV <= '0';
					if Tick_half_bit = '1' then
						state <= E4;
					end if;
				when E4 =>
					if RX = '0' then
						state <= E5;
					elsif RX = '1' then
						state <= Err;
					end if;
				when Err => 
					Error_RX <= '1';
					state <= E1;
				when E5 =>
					if Tick_half_bit = '1' then
						state <= E6;
					end if;
				when E6 =>
					if Tick_half_bit = '1' then
						Data_RX(cnt) <= RX;
						cnt <= cnt + 1 ;
						state <= E7;
					end if;
				when E7 =>
					if cnt = 8 then
						state <= E8;
					elsif Tick_half_bit = '1' then
						state <= E6;
					end if;
				when E8 =>
					if Tick_half_bit = '1' then
						state <= E9;
					end if;
				when E9 => 
					if Tick_half_bit = '1' then
						state <= E10;
					end if;
				when E10 =>
					if RX = '0' then
						state <= Err;
					elsif RX = '1' then
						state <= E11;
					end if;
				when E11 =>
					End_RX <= '1';
					state <= E1;
				end case;
		end if;
	end process;
end RTL;

