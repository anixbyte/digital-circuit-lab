library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity waveform_generator is
    generic (
        NUM_POINTS    : integer := 32;
        MAX_AMPLITUDE : integer := 255
    );
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        control       : in  std_logic;
        sine_out      : out integer range 0 to MAX_AMPLITUDE;
        sawtooth_out  : out integer range 0 to MAX_AMPLITUDE;
        wave_out      : out integer range 0 to MAX_AMPLITUDE
    );
end waveform_generator;

architecture Behavioral of waveform_generator is
    signal sine_wave    : integer range 0 to MAX_AMPLITUDE := 0;
    signal sawtooth_wave: integer range 0 to MAX_AMPLITUDE := 0;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            sine_wave <= 0;
            sawtooth_wave <= 0;
        elsif rising_edge(clk) then
            if control = '0' then
                -- Generate sine wave
                sine_wave <= (sine_wave + 1) mod (MAX_AMPLITUDE + 1);
            else
                -- Generate sawtooth wave
                sawtooth_wave <= (sawtooth_wave + 1) mod (MAX_AMPLITUDE + 1);
            end if;
        end if;
    end process;
    
    sine_out <= sine_wave;
    sawtooth_out <= sawtooth_wave;
    wave_out <= (others => '0');
    wave_out <= sine_wave when control = '0' else sawtooth_wave;
    
end Behavioral;
