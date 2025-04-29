library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sawtooth_wave is
    generic (
        NUM_POINTS : integer := 32;
        MAX_AMPLITUDE : integer := 255
    );
    port (
        clk : in std_logic;
        dataout : out integer range 0 to MAX_AMPLITUDE
    );
end entity sawtooth_wave;

architecture Behavioral of sawtooth_wave is
    signal counter : integer range 0 to NUM_POINTS - 1 := 0;
    signal amplitude : integer range 0 to MAX_AMPLITUDE := 0;
begin

    process (clk)
    begin
        if rising_edge(clk) then
            counter <= (counter + 1) mod NUM_POINTS;
            amplitude <= counter * (MAX_AMPLITUDE / NUM_POINTS);
        end if;
    end process;

    dataout <= amplitude;

end architecture Behavioral;
