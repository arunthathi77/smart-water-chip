--=========================================================
-- Water Sensor Interface Module
-- Reads sensor data (from ADC or digital input) and converts
-- into integer values for processing in Microwatt core.
--=========================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity water_sensor_interface is
  Port (
    clk        : in  std_logic;
    reset      : in  std_logic;

    -- Sensor inputs (from ADC or digital sensor modules)
    tds_in     : in  std_logic_vector(9 downto 0);  -- TDS value
    temp_in    : in  std_logic_vector(9 downto 0);  -- Temperature sensor
    flow_in    : in  std_logic_vector(9 downto 0);  -- Flow sensor

    -- Processed outputs (integer values)
    tds_value  : out integer range 0 to 1000;
    temp_value : out integer range 0 to 100;
    flow_value : out integer range 0 to 500
  );
end water_sensor_interface;

architecture Behavioral of water_sensor_interface is
begin

  process(clk, reset)
  begin
    if reset = '1' then
      tds_value  <= 0;
      temp_value <= 0;
      flow_value <= 0;
    elsif rising_edge(clk) then
      -- Convert sensor inputs from binary (ADC) to integer
      tds_value  <= to_integer(unsigned(tds_in));
      temp_value <= to_integer(unsigned(temp_in));
      flow_value <= to_integer(unsigned(flow_in));
    end if;
  end process;

end Behavioral;
