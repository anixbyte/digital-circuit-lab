library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;  -- Required for real number calculations

entity signal_generator is
    generic (
        NUM_POINTS : integer := 32;
        MAX_AMPLITUDE : integer := 255
    );
    port (
        clk : in std_logic;
        wave_select : in std_logic;  -- Control signal to select the waveform (0 for sine, 1 for sawtooth)
        dataout : out integer range 0 to MAX_AMPLITUDE
    );
end signal_generator;

architecture Behavioral of signal_generator is

    signal i : integer range 0 to NUM_POINTS := 0;
    signal counter : integer range 0 to NUM_POINTS - 1 := 0;
    signal sawtooth : integer range 0 to MAX_AMPLITUDE := 0;

    type memory_type is array (0 to NUM_POINTS-1) of integer range 0 to MAX_AMPLITUDE;
    signal sine : memory_type;

begin

    -- Process to initialize the sine wave values
    process
        variable theta : real;
        variable sine_real : real;
    begin
        for index in 0 to NUM_POINTS-1 loop
            theta := 2.0 * math_pi * real(index) / real(NUM_POINTS);
            sine_real := sin(theta);
            sine(index) <= integer((sine_real + 1.0) * real(MAX_AMPLITUDE) / 2.0);
        end loop;
        wait; -- Infinite wait to prevent reinitialization
    end process;

    process(clk)
    begin
        -- To check the rising edge of the clock signal
        if rising_edge(clk) then    
            -- Increment the index
            i <= i + 1;
            counter <= (counter + 1) mod NUM_POINTS;
            -- Reset the index to zero, once we have output all values in ROM
            if i = NUM_POINTS-1 then  
                i <= 0;
            end if;
            sawtooth <= counter * (MAX_AMPLITUDE / NUM_POINTS);
        end if;
    end process;

    -- Output the selected waveform based on wave_select
    dataout <= sine(i) when wave_select = '0' else sawtooth;

end Behavioral;
