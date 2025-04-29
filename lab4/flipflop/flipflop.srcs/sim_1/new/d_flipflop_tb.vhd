library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_d_flipflop is
end tb_d_flipflop;

architecture Behavioral of tb_d_flipflop is

    -- Component Declaration for the Unit Under Test (UUT)
    component d_flipflop
    Port (
        din : in std_logic;
        clk : in std_logic;
        rst : in std_logic;
        q : out std_logic
    );
    end component;

    -- Signals to connect to UUT
    signal din : std_logic := '0';
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal q : std_logic;

    -- Clock period definition
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: d_flipflop
    Port map (
        din => din,
        clk => clk,
        rst => rst,
        q => q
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
        din <= '1';
        wait for clk_period * 2;
        din <= '0';
        wait for clk_period * 2;
        
        -- Reset during operation
        rst <= '1';
        wait for clk_period * 2;
        rst <= '0';
        wait for clk_period * 2;
        
        -- Continue normal operation
        din <= '1';
        wait for clk_period * 2;
        din <= '0';
        wait for clk_period * 2;
        
        -- End of simulation
        wait;
    end process;

end Behavioral;
