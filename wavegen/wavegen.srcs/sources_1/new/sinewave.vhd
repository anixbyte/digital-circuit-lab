library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sine_wave is
    generic (
        NUM_POINTS : integer := 32;
        MAX_AMPLITUDE : integer := 255
    );
    port (
        clk : in std_logic;
        reset : in std_logic;
        dataout : out integer range 0 to MAX_AMPLITUDE
    );
end entity sine_wave;

architecture Behavioral of sine_wave is
    signal index : integer range 0 to NUM_POINTS-1 := 0;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                index <= 0;
            else
                index <= (index + 1) mod NUM_POINTS;
            end if;
        end if;
    end process;

    dataout <= integer(MAX_AMPLITUDE * (1.0 + sin(2.0 * 3.14159265 * real(index) / real(NUM_POINTS))) / 2.0);

end architecture Behavioral;
