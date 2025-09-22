library ieee;
use ieee.std_logic_1164.all;

entity tb_microwatt is
end entity;

architecture sim of tb_microwatt is
  signal clk : std_logic := '0';
  signal rst : std_logic := '1';
  signal sensor_in : std_logic := '0';
  signal uart_tx : std_logic;
  constant CLK_PERIOD : time := 10 ns;
begin
  dut: entity work.top_module
    port map(
      clk => clk,
      rst => rst,
      sensor_in => sensor_in,
      uart_tx => uart_tx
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
    wait for 200 ns;
    sensor_in <= '1';
    wait for 50 ns;
    sensor_in <= '0';
    wait for 5000 ns;
    sensor_in <= '1';
    wait for 100 ns;
    sensor_in <= '0';
    wait for 20000 ns;
    assert false report "END OF SIM" severity failure;
  end process;
end architecture;
