library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_signal_generator is
end tb_signal_generator;

architecture Behavioral of tb_signal_generator is
    signal clk : std_logic := '0';
    signal wave_select : std_logic := '0';
    signal dataout : integer range 0 to 255;

    constant CLK_PERIOD : time := 10 ns;  -- Clock period

    -- Instantiate the signal generator
    component signal_generator
        generic (
            NUM_POINTS : integer := 32;
            MAX_AMPLITUDE : integer := 255
        );
        port (
            clk : in std_logic;
            wave_select : in std_logic;
            dataout : out integer range 0 to MAX_AMPLITUDE
        );
    end component;

begin

    -- Clock generation
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Waveform selection process
    wave_select_process : process
    begin
        while true loop
            -- Generate sine wave for 2000 ns
            wave_select <= '0';
            wait for 2000 ns;

            -- Generate sawtooth wave for 2000 ns
            wave_select <= '1';
            wait for 2000 ns;
        end loop;
    end process;

    -- End the simulation after a set period
    simulation_end_process : process
    begin
        wait for 8000 ns;  -- Run the simulation for 8000 ns
        assert false report "Simulation finished" severity note;
        wait;
    end process;

    -- Instantiate the signal generator
    uut : signal_generator
        generic map (
            NUM_POINTS => 32,
            MAX_AMPLITUDE => 255
        )
        port map (
            clk => clk,
            wave_select => wave_select,
            dataout => dataout
        );

end Behavioral;
