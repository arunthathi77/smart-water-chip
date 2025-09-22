-- microwatt_config.vhdl
-- Auto-generated configuration package

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package microwatt_config is

  -- CPU core settings
  constant CPUS                : integer := 1;        -- Number of CPU cores
  constant MEMORY_SIZE         : integer := 16384;    -- On-chip memory size (bytes)
  constant CLK_INPUT           : integer := 100000000;-- Input clock (Hz)
  constant CLK_FREQUENCY       : integer := 100000000;-- System clock (Hz)

  -- Feature flags
  constant HAS_FPU             : boolean := true;     -- Floating-point unit
  constant HAS_BTC             : boolean := true;     -- Branch target cache
  constant DISABLE_FLATTEN_CORE: boolean := false;    -- Vivado flattening
  constant USE_LITEDRAM        : boolean := false;    -- LiteDRAM
  constant USE_LITEETH         : boolean := false;    -- LiteEth
  constant USE_LITESDCARD      : boolean := false;    -- LiteSDCard
  constant UART_IS_16550       : boolean := true;     -- UART type
  constant HAS_UART1           : boolean := false;    -- Second UART
  constant NO_BRAM             : boolean := false;    -- Disable internal BRAM

  -- SPI Flash parameters
  constant SPI_FLASH_OFFSET    : integer := 0;        -- Flash offset (bytes)

  -- Debug/Log buffer
  constant LOG_LENGTH          : integer := 2048;     -- Log buffer entries

end package microwatt_config;

package body microwatt_config is
end package body microwatt_config;
