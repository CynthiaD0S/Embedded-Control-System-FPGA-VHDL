---IP Servo

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;
  USE ieee.math_real.round;

-- ---------------------------------------
    Entity IP_Servo is
-- ---------------------------------------
Generic (  Fclock : positive := 50E6 ); 
      Port (     CLK : In  std_logic;
				 Angle : In std_logic_vector (7 downto 0);
                PWM : out  std_logic );
end IP_Servo;

-- ---------------------------------------
    Architecture RTL of IP_Servo is
-- ---------------------------------------
type StateType is (E1,E2,E3);
signal state : StateType ;
constant divisor20ms : positive :=  1E6 * 2;
signal count20ms : integer range 0 to divisor20ms + 1;
signal countAngle : integer := 0 ;
signal divisorAngle : integer := 0 ;
signal sortie: std_logic;
-- -------------------------------------

begin
	PWM <= sortie;
	divisorAngle <=  integer((50000 / 2) + 
                 ((to_integer(unsigned(Angle)) * 2 * 50000) / 180)) * 2;


	process(Clk)
	begin
	
		if Rising_edge(Clk) then
			case State is
				when E1 =>
					state <= E2; --debut PWM
					sortie <= '1';
					countAngle <= 0;
					count20ms <= 0;
					
				when E2 =>
					if countAngle > divisorAngle then
						
					sortie <= '0';
					countAngle <= 0;
					state <= E3;
					else 
						countAngle <= countAngle + 1;
						count20ms <= count20ms + 1;
					end if;
						
				when E3 =>
					if count20ms > divisor20ms then 
						state <= E1 ;
						count20ms <= 0;
					else 
						count20ms <= count20ms + 1 ;
					end if;
					
				end case;
		end if;
	end process;
end RTL;

