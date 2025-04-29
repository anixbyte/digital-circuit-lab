library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity uart_receiver is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           rx : in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR(7 downto 0);
           data_valid : out STD_LOGIC);
end uart_receiver;

architecture Behavioral of uart_receiver is
    constant BAUD_RATE : integer := 9600;
    constant CLOCK_FREQ : integer := 50000000; -- 50 MHz
    constant CLOCKS_PER_BIT : integer := CLOCK_FREQ / BAUD_RATE;
    signal clk_count : integer := 0;
    signal bit_count : integer := 0;
    signal rx_shift : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal receiving : STD_LOGIC := '0';
begin
    process(clk, reset)
    begin
        if reset = '1' then
            clk_count <= 0;
            bit_count <= 0;
            receiving <= '0';
            data_valid <= '0';
        elsif rising_edge(clk) then
            if receiving = '0' then
                if rx = '0' then -- Start bit detected
                    receiving <= '1';
                    clk_count <= 0;
                    bit_count <= 0;
                end if;
            else
                if clk_count = CLOCKS_PER_BIT - 1 then
                    clk_count <= 0;
                    if bit_count < 8 then
                        rx_shift(bit_count) <= rx;
                        bit_count <= bit_count + 1;
                    else
                        receiving <= '0';
                        data_out <= rx_shift;
                        data_valid <= '1';
                    end if;
                else
                    clk_count <= clk_count + 1;
                    data_valid <= '0';
                end if;
            end if;
        end if;
    end process;
end Behavioral;
