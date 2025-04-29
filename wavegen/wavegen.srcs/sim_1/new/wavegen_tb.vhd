library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.env.finish;

entity tb_waveform_generator is
end tb_waveform_generator;

architecture Behavioral of tb_waveform_generator is
    -- Constants
    constant NUM_POINTS    : integer := 32;
    constant MAX_AMPLITUDE : integer := 255;
    constant CLK_PERIOD    : time := 100 ns;  -- Increased clock period

    -- Signals
    signal clk         : std_logic := '0';
    signal reset       : std_logic := '0';
    signal control     : std_logic := '0';  -- Control signal to switch waveforms
    signal sine_out    : integer range 0 to MAX_AMPLITUDE;
    signal sawtooth_out: integer range 0 to MAX_AMPLITUDE;
    signal wave_out    : integer range 0 to MAX_AMPLITUDE;

begin
    -- Instantiate the waveform generator
    uut: entity work.waveform_generator
        generic map (
            NUM_POINTS    => NUM_POINTS,
            MAX_AMPLITUDE => MAX_AMPLITUDE
        )
        port map (
            clk          => clk,
            reset        => reset,
            control      => control,
            sine_out     => sine_out,
            sawtooth_out => sawtooth_out,
            wave_out     => wave_out
        );

    -- Clock process definitions
    clk_process: process
    begin
        while now < 5000 ns loop  -- Extended simulation time
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process clk_process;

    -- Reset process
    reset_process: process
    begin
        reset <= '1';
        wait for 200 ns;  -- Extended reset duration
        reset <= '0';
        wait;
    end process reset_process;

    -- Stimulus process
    stimulus_process: process
    begin
        -- Start with sine wave generation
        control <= '0';
        wait for 2000 ns;  -- Extended duration for sine wave

        -- Switch to sawtooth wave generation
        control <= '1';
        wait for 2000 ns;  -- Extended duration for sawtooth wave

        -- Finish simulation
        finish;
    end process stimulus_process;

end Behavioral;
