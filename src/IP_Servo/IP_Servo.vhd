library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity servomoteur is
  generic (
    Fclock    : integer := 50_000_000; -- 50 MHz
    G_FRAME_HZ  : integer := 50;         -- 50 Hz => 20 ms
    G_MIN_US    : integer := 1000;       -- 1.0 ms
    G_MAX_US    : integer := 2000;       -- 2.0 ms
    G_POS_MAX   : integer := 180;        -- angle max en degres
    G_POS_WIDTH : integer := 8           -- 8 ou 10
  );
  port (
    clk      : in  std_logic;
    reset_n  : in  std_logic;  -- actif bas
    position : in  std_logic_vector(G_POS_WIDTH-1 downto 0);
    commande : out std_logic
  );
end entity;

architecture rtl of servomoteur is

  -- 20 ms à 50 MHz => 1_000_000 ticks
  constant C_FRAME_TICKS : integer := G_CLK_HZ / G_FRAME_HZ;

  -- ticks par microseconde (50 MHz => 50 ticks/us)
  constant C_TICKS_PER_US : integer := G_CLK_HZ / 1_000_000;

  constant C_MIN_TICKS : integer := C_TICKS_PER_US * G_MIN_US; -- 50_000
  constant C_MAX_TICKS : integer := C_TICKS_PER_US * G_MAX_US; -- 100_000

  signal counter     : unsigned(31 downto 0) := (others => '0');
  signal pulse_ticks : unsigned(31 downto 0) := (others => '0');

begin

  process(position)
    variable pos_i     : integer;
    variable pos_clamp : integer;
    variable width_i   : integer;
  begin
    pos_i := to_integer(unsigned(position));

    if pos_i < 0 then
      pos_clamp := 0;
    elsif pos_i > G_POS_MAX then
      pos_clamp := G_POS_MAX;
    else
      pos_clamp := pos_i;
    end if;

    width_i := C_MIN_TICKS
               + (pos_clamp * (C_MAX_TICKS - C_MIN_TICKS)) / G_POS_MAX;

    pulse_ticks <= to_unsigned(width_i, pulse_ticks'length);
  end process;

  process(clk, reset_n)
  begin
    if reset_n = '0' then
      counter <= (others => '0');
    elsif rising_edge(clk) then
      if counter = to_unsigned(C_FRAME_TICKS - 1, counter'length) then
        counter <= (others => '0');
      else
        counter <= counter + 1;
      end if;
    end if;
  end process;

  commande <= '1' when (counter < pulse_ticks) else '0';

end architecture;
