LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_IP_telemetre IS
END tb_IP_telemetre;
 
ARCHITECTURE behavior OF tb_IP_telemetre IS
    -- Unit under test.
    
	constant Period : time := 10 ns;

    signal CLK      : std_logic := '0';
    signal distance   : std_logic_vector(7 downto 0) := (others => '0');
	signal Reset : std_logic := '0';
	signal Echo : std_logic := '0' ;
	signal Trig :  std_logic;
	signal output_ready : std_logic;
	signal Done : boolean;
	
BEGIN
	
	Clk <= '0' when Done else not Clk after Period / 2;
	uut: entity work.IP_telemetre port map (CLK => CLK, 
			distance => distance,
			Echo => Echo,
			Trig => Trig,
			output_ready => output_ready,
			Reset => Reset ) ;

 
    -- Stimuli process.
    stimuli: process begin
		Reset <= '1' ;
		wait for 10 ms;
		Reset <= '0';
		wait for 20 us;
		Echo <= '1';
		wait for 500 us; -- 1er calcul : pour distance = 40 cm 
		Echo <= '0';
		wait for 1015 ms;
		Echo <= '1';
		wait for 1000 us; -- distance = 80 cm
		Echo <= '0';
        wait;
		Done <= true ; 
    end process;
END;