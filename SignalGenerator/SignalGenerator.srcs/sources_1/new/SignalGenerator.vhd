library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity signal_generator is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           rx : in STD_LOGIC;
           signal_out : out INTEGER);
end signal_generator;

architecture Behavioral of signal_generator is

    -- UART signals
    signal data_out : STD_LOGIC_VECTOR(7 downto 0);
    signal data_valid : STD_LOGIC;
    signal waveform_select : STD_LOGIC_VECTOR(1 downto 0);

    -- Signals for clock divider
    signal slow_clk : STD_LOGIC;

    -- Signals for waveform outputs
    signal triangle_wave_out : INTEGER;
    signal sine_wave_out : INTEGER;

begin

    -- Instantiate UART Receiver
    uart_receiver_inst : entity work.uart_receiver
        Port map (
            clk => clk,
            reset => reset,
            rx => rx,
            data_out => data_out,
            data_valid => data_valid
        );

    -- Update waveform_select based on UART data
    process(clk, reset)
    begin
        if reset = '1' then
            waveform_select <= "00";
        elsif rising_edge(clk) then
            if data_valid = '1' then
                waveform_select <= data_out(1 downto 0);
            end if;
        end if;
    end process;
    -- Instantiate Clock Divider
    clock_divider_inst : entity work.clock_divider
        Port map (
            clk_in => clk,
            reset => reset,
            clk_out => slow_clk
        );

    -- Instantiate Triangle Wave Generator
    triangle_wave_inst : entity work.triangle_wave
        Port map (
            clk => slow_clk,
            reset => reset,
            triangle_out => triangle_wave_out
        );

    -- Instantiate Sine Wave Generator
    sine_wave_inst : entity work.sine_wave
        Port map (
            clk => slow_clk,
            reset => reset,
            sine_out => sine_wave_out
        );

    -- Select waveform based on waveform_select
    process(waveform_select, triangle_wave_out, sine_wave_out)
    begin
        case waveform_select is
            when "00" => 
                signal_out <= triangle_wave_out;
            when "01" => 
                signal_out <= sine_wave_out;
            when others => 
                signal_out <= 0;
        end case;
    end process;

end Behavioral;
