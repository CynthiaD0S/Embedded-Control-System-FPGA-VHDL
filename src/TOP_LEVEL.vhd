LIBRARY ieee;
USE ieee.std_logic_1164.all; 
  USE ieee.numeric_std.ALL;
--top level


ENTITY top_level is
	PORT
	(
		CLK 	:  IN  STD_LOGIC;
		RESET :  IN  STD_LOGIC;
		--rx
		RX		:  IN  STD_LOGIC;
		LED 	:  OUT  STD_LOGIC_VECTOR(7 downto 0);
		--tx
		TX		:  OUT  STD_LOGIC;
		SW 	:  IN  STD_LOGIC_VECTOR(7 downto 0);
		GO		:  IN  STD_LOGIC;
		--mode
		MODE 	:	IN STD_LOGIC;
		--servomoteur
		PWM		: OUT STD_LOGIC;
		
		-- ultrason
		ECHO	: IN STD_LOGIC ;
		TRIG	: OUT STD_LOGIC) ;
END entity;

ARCHITECTURE RTL OF top_level IS 
	--reception
	signal etat : std_logic_vector ( 1 downto 0) := (others => '0');
	signal endRX : std_logic := '0';
	signal dataTX : std_logic_vector( 7 downto 0) := (others => '0');
	signal distance : std_logic_vector (7 downto 0) := (others => '0');
	signal angle : std_logic_vector (7 downto 0) := (others => '0');
	signal startEcho : std_logic := '0';
	---new signal
	signal dataRX : STD_LOGIC_VECTOR (7 downto 0);
	signal startTX : std_logic;
	signal code_ascii : STD_LOGIC_VECTOR (7 downto 0);
	signal sTX : STD_LOGIC ;
	signal rst : std_logic;
	signal sortiePWM : std_logic;
BEGIN 
PWM <= sortiePWM ;
etat <= SW ( 1 downto 0);

rst <= not RESET;
LED <= dataRX;
--LED <= code_ascii;z
	process(MODE,distance,etat, dataRX, ECHO,dataRX) --différents modes
	begin
		if MODE = '1' then 
			startTX <= endRX;
			dataTX <= dataRX;
		else			
			--dataTX <= code_ascii;
			startTX <= not GO;
			case etat IS
			when "00" => 
				angle <= (others => '0');
				startEcho <= '0';
				dataTX <= code_ascii;
			when "01" =>
				dataTX <= code_ascii;
				angle <= dataRX;
				startEcho <= '0';
			when "10" =>
				dataTX <= std_logic_vector(to_unsigned(to_integer(unsigned(distance) + 48),8));
				angle <= (others => '0');
				startEcho <= ECHO;
			when others =>
				dataTX <= std_logic_vector(to_unsigned(to_integer(unsigned(distance) + 48),8));
				angle <= dataTX;
				startEcho <= ECHO;
			end case;
		end if;
	end process;
	
	
	process(SW)
	begin 
	 case SW(3 downto 0) is
            when "0000" => code_ascii <= "00110000"; 
            when "0001" => code_ascii <= "00110001"; 
            when "0010" => code_ascii <= "00110010";
            when "0011" => code_ascii <= "00110011"; 
            when "0100" => code_ascii <= "00110100"; 
            when "0101" => code_ascii <= "00110101"; 
            when "0110" => code_ascii <= "00110110"; 
            when "0111" => code_ascii <= "00110111"; 
            when "1000" => code_ascii <= "00111000"; 
            when others => code_ascii <= "00111001"; 
            end case;
	end process;

	IP_UART : entity work.IP_UART port map(CLK, rst,RX, dataRX, OPEN, endRX, startTX, dataTX, sTX, OPEN);
	IP_SERVO : entity work.IP_SERVO port map(CLK, angle, sortiePWM);
	IP_TELEMETRE : entity work.IP_TELEMETRE port map( CLK, rst, startEcho, TRIG, distance, OPEN);
	
TX <= sTX;

END architecture;
