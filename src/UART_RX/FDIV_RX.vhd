-- FDIV.vhd
-- ---------------------------------------
--   Frequency Divider for DE0
-- ---------------------------------------
--

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

-- ---------------------------------------
    Entity FDIV_RX is
-- ---------------------------------------
   Generic (  Fclock : positive := 50E6; -- System Clock Freq in Hertz
				BaudRate : positive := 115200); 
      Port (     CLK : In  std_logic;
				 ClearFDIV: In std_logic;
                 RST : In  std_logic;  
             TickBaud : Out std_logic );
end FDIV_RX;

-- ---------------------------------------
    Architecture RTL of FDIV_RX is
-- ---------------------------------------
--constant rythm : positive := 1 / (2*BaudRate);
constant Divisor_ms : positive := Fclock /  (2* BaudRate);
-- on divise par 1000ms = 1 sec
-- donc si on veut toutes les 2 ms on divise par 2000
-- donc toutes les 1/BaudRate 
signal Count     : integer range 0 to Divisor_ms;

signal TickBaud_i  : std_logic;

signal ResetFDIV : std_logic; --porte logique ou

-- -------------------------------------

begin

TickBaud  <= TickBaud_i;
	--process pour changer le restet
	process(RST, ClearFDIV)
	begin
		ResetFDIV <= RST or ClearFDIV;
	end process;



	process (ResetFDIV, CLK)
	begin

	  if ResetFDIV ='1'  then
		Count     <= 0;     
		TickBaud_i  <= '0';
		
	  elsif rising_edge (CLK) then
		

		if Count < Divisor_ms-1 then
			TickBaud_i  <= '0';
		  Count <= Count + 1;
		else
		  Count <= 0;
		  TickBaud_i <= '1';
		end if;
	  end if;
	end process;

end RTL;

