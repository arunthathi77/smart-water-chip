library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top_module is
  port(
    clk        : in  std_logic;
    rst        : in  std_logic;
    sensor_in  : in  std_logic;
    uart_tx    : out std_logic
  );
end entity;

architecture rtl of top_module is
  signal uart_data   : std_logic_vector(7 downto 0);
  signal uart_wr     : std_logic;
  signal sensor_level: std_logic_vector(7 downto 0);
  signal sensor_valid: std_logic;
  signal tx_busy     : std_logic := '0';
begin
  cpu: entity work.microwatt_core
    port map(
      clk => clk,
      rst => rst,
      uart_data => uart_data,
      uart_wr => uart_wr
    );

  sensor_ip: entity work.water_sensor_interface
    port map(
      clk => clk,
      rst => rst,
      sensor_in => sensor_in,
      water_level => sensor_level,
      valid => sensor_valid
    );

  process(clk, rst)
    variable tx_buffer : std_logic_vector(7 downto 0);
  begin
    if rst = '1' then
      tx_buffer := (others => '0');
    elsif rising_edge(clk) then
      if sensor_valid = '1' then
        tx_buffer := sensor_level;
      elsif uart_wr = '1' then
        tx_buffer := uart_data;
      end if;
    end if;
  end process;

  uart_tx_inst: entity work.uart_tx
    port map(
      clk => clk,
      rst => rst,
      tx_data => tx_buffer,
      tx_start => sensor_valid or uart_wr,
      tx_serial => uart_tx
    );
end architecture;
