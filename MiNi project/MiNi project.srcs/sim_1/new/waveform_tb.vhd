library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity waveform_generator_tb is
end waveform_generator_tb;

architecture Behavioral of waveform_generator_tb is

    constant CLK_PERIOD : time := 10 ns;  -- Clock period
    
    signal clk : std_logic := '0';  -- Clock signal
    signal wave_select : std_logic := '0';  -- Waveform select signal (0 for sawtooth, 1 for sine)
    signal sine_out, sawtooth_out : integer range 0 to 255 := 0;  -- Output signals
    
    -- Internal signals to monitor
    signal sine_data, sawtooth_data : integer range 0 to 255 := 0;
    
    component waveform_generator is
        generic (
            NUM_POINTS : integer := 32;
            MAX_AMPLITUDE : integer := 255
        );
        port (
            clk : in std_logic;
            wave_select : in std_logic;
            sine_out : out integer range 0 to MAX_AMPLITUDE;
            sawtooth_out : out integer range 0 to MAX_AMPLITUDE
        );
    end component;

begin

    -- Instantiate the waveform generator
    dut: waveform_generator
    generic map (
        NUM_POINTS => 32,
        MAX_AMPLITUDE => 255
    )
    port map (
        clk => clk,
        wave_select => wave_select,
        sine_out => sine_out,
        sawtooth_out => sawtooth_out
    );

    -- Clock process
    process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Stimulus process
    process
    begin
        wave_select <= '0';  -- Initialize wave_select to select sawtooth waveform
        
        wait for 1 us;  -- Initial delay to stabilize the signals

        loop
            -- Select sawtooth waveform for 4000 ns
            wave_select <= '0';
            wait for 4000 ns;
            
            -- Select sine waveform for 4000 ns
            wave_select <= '1';
            wait for 4000 ns;
        end loop;
    end process;

    -- Internal signal monitoring
    sine_data <= sine_out;
    sawtooth_data <= sawtooth_out;

end Behavioral;
