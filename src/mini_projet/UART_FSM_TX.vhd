-- UART_FSM_TX.vhd
--

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

-- ---------------------------------------
    Entity UART_FSM_TX is
-- ---------------------------------------
      Port ( Reset, Clk : in STD_LOGIC;
				Start_TX , Tick_bit : in STD_LOGIC;
				Data_TX : in STD_LOGIC_VECTOR (7 downto 0);
				TX, End_TX : out STD_LOGIC);
end UART_FSM_TX;

-- ---------------------------------------
    Architecture RTL of UART_FSM_TX is
-- ---------------------------------------
--définition state
type StateType is (E1,E2,E3,E4,E5);
signal state : StateType ; 
--trame
signal trame : STD_LOGIC_VECTOR(9 downto 0) := (others => '0');
--signal count
signal cnt : integer range 0 to 10;
--signal de sortie pour TX
signal output : STD_LOGIC ;
-- -------------------------------------

begin
TX <= output;
	process(Clk,Reset)
	begin
	
		if Reset = '1' then
			state <= E1;
			output <= '1';
			--TX <= '1';
			End_TX <= '0';
			cnt <= 0;
		elsif Rising_edge(Clk) then
			case State is
				when E1 =>
					if Start_TX = '1' then
						
						state <= E2;
					else 
						output <= '1';
						End_TX <= '0';
						cnt <= 0;
					end if;
				when E2 =>
					trame(0) <= '0';
					trame (8 downto 1) <= Data_TX;
					trame(9) <= '1';
					if Tick_bit = '1' then
						state <= E3;
					end if;
				when E3 =>
					output <= trame(cnt);
					state <= E4;
					cnt <= cnt + 1 ;
				when E4 =>
					if cnt = 10 then
						state <= E5;
						End_TX <= '1';
					elsif Tick_bit = '1' then
						state <= E3;
					end if;
				when E5 =>
					state <= E1;
					cnt <= 0;
					output <= '1';
					--TX <= '1';
					--End_TX <= '1';
				end case;
		end if;
	end process;
end RTL;

