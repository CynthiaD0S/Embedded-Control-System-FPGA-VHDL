-- SevenSeg.vhd
-- ------------------------------
--   squelette de l'encodeur sept segment
-- ------------------------------

--
-- Notes :
--  * We don't ask for an hexadecimal decoder, only 0..9
--  * outputs are active high if Pol='1'
--    else active low (Pol='0')
--  * Order is : Segout(1)=Seg_A, ... Segout(7)=Seg_G
--
--  * Display Layout :
--
--       A=Seg(1)
--      -----
--    F|     |B=Seg(2)
--     |  G  |
--      -----
--     |     |C=Seg(3)
--    E|     |
--      -----
--        D=Seg(4)


library IEEE;
  use IEEE.std_logic_1164.all;
  use IEEE.numeric_std.all;

-- ------------------------------
    Entity SEVEN_SEG is
-- ------------------------------
  port ( Data   : in  std_logic_vector(3 downto 0); -- Expected within 0 .. 9
         Pol    : in  std_logic;                    -- '0' if active LOW
         Segout : out std_logic_vector(1 to 7) );   -- Segments A, B, C, D, E, F, G
end entity SEVEN_SEG;

-- -----------------------------------------------
    Architecture COMB of SEVEN_SEG is
-- ------------------------------------------------

begin
	
	
	process (Data,Pol)
	begin
	
			Segout <= (others => Pol);
			if (Data = "0000" ) then --0
				Segout(7) <= not Pol;
			elsif Data = "0001" then--1
				Segout <= (others => not Pol); Segout (2) <= Pol; Segout (3) <= Pol;
			elsif Data = "0010" then --2
				Segout (6) <= not Pol; Segout (3) <= not Pol;
			elsif Data = "0011" then --3
				Segout (5) <= not Pol; Segout (6) <= not Pol;
			elsif Data = "0100" then --4
				Segout (1) <= not Pol; Segout (4) <= not Pol;Segout (5) <= not Pol;
			
			elsif Data = "0101" then --5
				Segout (2) <= not Pol; Segout (5) <= not Pol;
			
			elsif Data = "0110" then --6
				Segout (2) <= not Pol;
			
			elsif Data = "0111" then --7
				Segout (4) <= not Pol; Segout (5) <= not Pol;Segout (6) <= not Pol; Segout (7) <= not Pol;
			
			elsif Data = "1000"then --8
				Segout <= (others => Pol);
			else 
				Segout(5) <= not Pol;
			end if;
			
	
	end process;

end architecture COMB;

