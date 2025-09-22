library ieee;
use ieee.std_logic_1164.all;

entity tb_water_sensor is
end entity;

architecture sim of tb_water_sensor is
  signal clk : std_logic := '0';
  signal rst : std_logic := '1';
  signal sensor_in : std_logic := '0';
  signal water_level : std_logic_vector(7 downto 0);
  signal valid : std_logic;
  constant CLK_PERIOD : time := 10 ns;
begin
  uut: entity work.water_sensor_interface
    port map(
      clk => clk,
      rst => rst,
      sensor_in => sensor_in,
      water_level => water_level,
      valid => valid
    );

  clk_proc: process
  begin
    while true loop
      clk <= '0';
      wait for CLK_PERIOD/2;
      clk <= '1';
      wait for CLK_PERIOD/2;
    end loop;
  end process;

  stim: process
  begin
    wait for 100 ns;
    rst <= '0';
    sensor_in <= '1';
    wait for 5000 ns;
    sensor_in <= '0';
    wait for 5000 ns;
    assert false report "END OF SIM" severity failure;
  end process;
end architecture;
