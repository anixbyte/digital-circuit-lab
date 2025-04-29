library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity clock_divider is
    Port ( clk_in : in STD_LOGIC;
           reset  : in STD_LOGIC;
           clk_out : out STD_LOGIC);
end clock_divider;

architecture Behavioral of clock_divider is
    signal count: integer := 0;
    signal clk_int: STD_LOGIC := '0';
    constant DIVISOR: integer := 25000; -- 50 MHz to 1 kHz
begin
    process(clk_in, reset)
    begin
        if reset = '1' then
            count <= 0;
            clk_int <= '0';
        elsif rising_edge(clk_in) then
            if count = DIVISOR - 1 then
                clk_int <= not clk_int;
                count <= 0;
            else
                count <= count + 1;
            end if;
        end if;
    end process;
    clk_out <= clk_int;
end Behavioral;
