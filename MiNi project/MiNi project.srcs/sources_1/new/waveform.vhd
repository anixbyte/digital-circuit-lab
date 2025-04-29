library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity waveform_generator is
    generic (
        NUM_POINTS : integer := 32;
        MAX_AMPLITUDE : integer := 255
    );
    port (
        clk : in std_logic;
        wave_select : in std_logic; -- Binary signal to select waveform (0 for sawtooth, 1 for sine)
        sine_out : out integer range 0 to MAX_AMPLITUDE;
        sawtooth_out : out integer range 0 to MAX_AMPLITUDE
    );
end entity waveform_generator;

architecture Behavioral of waveform_generator is

    -- Components declaration
    component sine_wave is
        generic (
            NUM_POINTS : integer := 32;
            MAX_AMPLITUDE : integer := 255
        );
        port (
            clk : in std_logic;
            dataout : out integer range 0 to MAX_AMPLITUDE
        );
    end component;

    component sawtooth_wave is
        generic (
            NUM_POINTS : integer := 32;
            MAX_AMPLITUDE : integer := 255
        );
        port (
            clk : in std_logic;
            dataout : out integer range 0 to MAX_AMPLITUDE
        );
    end component;

    -- Signals declaration
    signal sine_data, sawtooth_data : integer range 0 to MAX_AMPLITUDE;

begin

    -- Instantiate the sine wave generator
    sine_gen: sine_wave
    generic map (NUM_POINTS, MAX_AMPLITUDE)
    port map (
        clk => clk,
        dataout => sine_data
    );

    -- Instantiate the sawtooth wave generator
    sawtooth_gen: sawtooth_wave
    generic map (NUM_POINTS, MAX_AMPLITUDE)
    port map (
        clk => clk,
        dataout => sawtooth_data
    );

    -- Waveform selection process
    process(clk)
    begin
        if rising_edge(clk) then
            -- Select waveform based on wave_select signal
            if wave_select = '1' then
                sine_out <= sine_data;
                sawtooth_out <= 0; -- Ensure sawtooth output is low
            else
                sine_out <= 0; -- Ensure sine output is low
                sawtooth_out <= sawtooth_data;
            end if;
        end if;
    end process;

end architecture Behavioral;
