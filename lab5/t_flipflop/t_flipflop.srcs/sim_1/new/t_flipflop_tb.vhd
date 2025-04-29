

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_t_flipflop is
end tb_t_flipflop;

architecture Behavioral of tb_t_flipflop is

    -- Component Declaration for the Unit Under Test (UUT)
    component t_flipflop
    Port (
        t : in std_logic;
        clk : in std_logic;
        rst : in std_logic;
        dout : out std_logic
    );
    end component;

    -- Signals to connect to UUT
    signal t : std_logic := '0';
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal dout : std_logic;

    -- Clock period definition
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: t_flipflop
    Port map (
        t => t,
        clk => clk,
        rst => rst,
        dout => dout
    );

    -- Clock process definitions
    clk_process :process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- hold reset state for 20 ns
        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for 20 ns;

        -- Test sequence
        t <= '1';
        wait for clk_period * 2;
        t <= '0';
        wait for clk_period * 2;

        t <= '1';
        wait for clk_period * 2;
        t <= '0';
        wait for clk_period * 2;

        -- Reset during operation
        rst <= '1';
        wait for clk_period * 2;
        rst <= '0';
        wait for clk_period * 2;

        -- Continue normal operation
        t <= '1';
        wait for clk_period * 2;
        t <= '0';
        wait for clk_period * 2;

        -- End of simulation
        wait;
    end process;

end Behavioral;
