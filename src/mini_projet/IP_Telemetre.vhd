---IP Servo

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;
  USE ieee.math_real.round;

-- ---------------------------------------
    Entity IP_Telemetre is
-- ---------------------------------------
	Generic (  Fclock : positive := 50E6 );
      Port (     CLK : In  std_logic;
				Reset : In std_logic;
				Echo : In std_logic;
				Trig : Out std_logic;
				distance : out std_logic_vector ( 7 downto 0);
				output_ready : out std_logic  );
end IP_Telemetre;

-- ---------------------------------------
    Architecture RTL of IP_Telemetre is
-----------------------------------------
type StateType is (E1,E2,E3,E4,E5,E6,E7);
signal state : StateType ; 

--constante pour attendre 10us
constant divisor10us : positive := Fclock * 10 /  1E6;
--compteur temps d'envoi trig
signal cnt_trig : integer range 0 to divisor10us + 1;
--compteur temps de réception Echo
signal cnt_echo : integer ;
--compteur attente 1 sec
signal cnt_att : integer range 0 to 50E6;
--calcul du temps
signal calcul : integer  := 0;
---------------------------------------

begin
	distance <= std_logic_vector(to_unsigned(calcul / 58 , 8));
	process(Clk,Reset)
	begin
	
		if Reset = '1' then
			state <= E1;
			Trig <= '0';
			--distance <= (others => '0');
			output_ready <= '0';
			cnt_att <= 0;
			cnt_echo <= 0;
			cnt_trig <= 0;
			calcul <= 0;
		elsif Rising_edge(Clk) then
			case State is
				when E1 =>
					state <= E2; --debut de l'envoi
					Trig <= '0';
					--distance <= (others => '0');
					output_ready <= '0';
					cnt_att <= 0;
					cnt_echo <= 0;
					cnt_trig <= 0;
					calcul <= 0;
				when E2 =>
					Trig <= '1';
					state <= E3;
				when E3 =>
					if cnt_trig > divisor10us then
						state <= E4;
					else 
						cnt_trig <= cnt_trig + 1;
					end if;
				when E4 =>
					Trig <= '0';
					if Echo = '1' then 
						state <= E5; -- debut reception
					end if;
				when E5 => -- calcul temps de echo
					if Echo = '0' then
						state <= E6;
					else 
						cnt_echo <= cnt_echo + 1;
					end if;
				when E6 =>
					--calcul distance
					output_ready <= '1';
					calcul <=   ( cnt_echo / 50 )  ;
					state <= E7;
				when E7 =>
					if cnt_att < Fclock then
						cnt_att <= cnt_att + 1;
					else 
						state <= E1;
					end if;
				end case;
		end if;
	end process;
end RTL;

