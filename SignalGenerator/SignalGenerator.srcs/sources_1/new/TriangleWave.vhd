library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity triangle_wave is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           triangle_out : out INTEGER);
end triangle_wave;

architecture Behavioral of triangle_wave is
    signal count: integer := 0;
    signal direction: STD_LOGIC := '1'; -- '1' for up, '0' for down
    constant MAX_COUNT: integer := 255;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            count <= 0;
            direction <= '1';
        elsif rising_edge(clk) then
            if direction = '1' then
                if count = MAX_COUNT then
                    direction <= '0';
                else
                    count <= count + 1;
                end if;
            else
                if count = 0 then
                    direction <= '1';
                else
                    count <= count - 1;
                end if;
            end if;
        end if;
    end process;
    triangle_out <= count;
end Behavioral;
