library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity sim is
    port (sig : out std_logic);
end entity;

architecture behavioral of sim is
begin
    process is
    begin
        sig <= '1';
        wait for 10 ns;
        wait;
    end process;

    process is
    begin
        sig <= '0';
        wait for 10 ns;
        wait;
    end process;
end architecture;
