LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_IP_Servo IS
END tb_IP_Servo;
 
ARCHITECTURE behavior OF tb_IP_Servo IS
    -- Unit under test.
    
	constant Period : time := 10 ns;

    -- Inputs.
    signal Clk      : std_logic := '0';
    signal Angle   : std_logic_vector(7 downto 0) := (others => '0');
    -- Outputs.
    signal PWM : std_logic;
	signal Done : boolean;
	
BEGIN
	
	Clk <= '0' when Done else not Clk after Period / 2;
	uut: entity work.IP_SERVO port map (CLK => CLK, 
			Angle => Angle,
			PWM => PWM		) ;

 
    -- Stimuli process.
    stimuli: process begin

        Angle <= "00000000";
        wait for 20 ms;
        Angle <= "00101000";
        wait for 20 ms;
        Angle <= "01010000";
        wait for 20 ms;
        Angle <= "01111000";
        wait for 20 ms;
        Angle <= "01111111";
        wait;
		Done <= true ; 
    end process;
END;