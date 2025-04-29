library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sine_wave is
    generic (
        NUM_POINTS : integer := 32;
        MAX_AMPLITUDE : integer := 255
    );
    port (
        clk : in std_logic;
        dataout : out integer range 0 to MAX_AMPLITUDE
    );
end entity sine_wave;

architecture Behavioral of sine_wave is
    signal i : integer range 0 to NUM_POINTS := 0;
    type memory_type is array (0 to NUM_POINTS-1) of integer range 0 to MAX_AMPLITUDE;
    signal sine : memory_type := (
        128, 152, 176, 198, 218, 234, 245, 253, 
        255, 253, 245, 234, 218, 198, 176, 152, 
        128, 103, 79, 57, 37, 21, 10, 2, 
        0, 2, 10, 21, 37, 57, 79, 103
    );
begin
    process(clk)
    begin
        if rising_edge(clk) then
            dataout <= sine(i);
            i <= i + 1;
            if i = NUM_POINTS-1 then
                i <= 0;
            end if;
        end if;
    end process;
end Behavioral;
