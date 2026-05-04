LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tb_top_level IS
END tb_top_level;

ARCHITECTURE behavior OF tb_top_level IS

    -- Composant du top-level
    COMPONENT top_level
        PORT (
            CLK     : IN  STD_LOGIC;
            RESET   : IN  STD_LOGIC;
            RX      : IN  STD_LOGIC;
            TX      : OUT STD_LOGIC;
            SW      : IN  STD_LOGIC_VECTOR(7 downto 0);
            GO      : IN  STD_LOGIC;
            LED     : OUT STD_LOGIC_VECTOR(7 downto 0)
        );
    END COMPONENT;

    -- Signaux pour tester le top-level
    signal CLK     : STD_LOGIC := '0';
    signal RESET   : STD_LOGIC := '0';
    signal RX      : STD_LOGIC := '1'; -- Par défaut à '1' (ligne série inactive)
    signal TX      : STD_LOGIC;
    signal SW      : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal GO      : STD_LOGIC := '0';
    signal LED     : STD_LOGIC_VECTOR(7 downto 0);
	
    -- Horloge
    constant CLK_PERIOD : time := 20 ns; -- 50 MHz

BEGIN

    -- Instanciation du top-level
    uut: top_level
        PORT MAP (
            CLK     => CLK,
            RESET   => RESET,
            RX      => RX,
            TX      => TX,
            SW      => SW,
            GO      => GO,
            LED     => LED
        );

    -- Génération de l'horloge
    clk_process : PROCESS
    BEGIN
        CLK <= '0';
        WAIT FOR CLK_PERIOD / 2;
        CLK <= '1';
        WAIT FOR CLK_PERIOD / 2;
    END PROCESS;

    -- Stimuli pour le test d'une seule valeur
    stimulus_process : PROCESS
    BEGIN
        -- Initialisation
        RESET <= '1';  -- Activer le reset
        WAIT FOR 100 ns;
        RESET <= '0';  -- Désactiver le reset
        WAIT FOR 100 ns;

        -- Envoi d'une valeur unique via SW
        SW <= "00001000";  -- SW = 1 (par exemple)
        GO <= '0';         -- Activation de GO
        WAIT FOR 7 ns;
        GO <= '1';         -- Désactivation de GO
		WAIT FOR 87 us;
		
		RX <= '0';
		WAIT FOR 5 us;
		RX <= '1';
		 -- Transmission des 4 bits de données (SW)
        FOR i IN 7 DOWNTO 0 LOOP
                RX <= SW(i);  -- Bit de donnée
                WAIT FOR 9 us;
            END LOOP;
		RX <= '1';
		
        WAIT FOR 10 us;

        -- Fin de la simulation
        WAIT;
    END PROCESS;

END behavior;
