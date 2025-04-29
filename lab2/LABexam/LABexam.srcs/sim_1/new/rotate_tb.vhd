library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rotate_tb is
end rotate_tb;

architecture Behavioral of rotate_tb is

    -- Component declaration for the unit under test (UUT)
    component rotate
        Port ( 
            i: in std_logic_vector(7 downto 0);
            o: out std_logic_vector(7 downto 0)
        );
    end component;

    -- Signal declarations for connecting to the UUT
    signal i: std_logic_vector(7 downto 0);
    signal o: std_logic_vector(7 downto 0);

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: rotate
        Port map (
            i => i,
            o => o
        );

    -- Stimulus process
    stimulus: process
    begin
        -- Test case 1
        i <= "11001100";  -- Input value
        wait for 10 ns;
        assert (o = "11001100") report "Test case 1 failed" severity error;

        -- Test case 2
        i <= "10101010";  -- Input value
        wait for 10 ns;
        assert (o = "10101010") report "Test case 2 failed" severity error;

        -- Test case 3
        i <= "11110000";  -- Input value
        wait for 10 ns;
        assert (o = "00001111") report "Test case 3 failed" severity error;

        -- Test case 4
        i <= "00001111";  -- Input value
        wait for 10 ns;
        assert (o = "11110000") report "Test case 4 failed" severity error;

        -- Test case 5
        i <= "00000000";  -- Input value
        wait for 10 ns;
        assert (o = "00000000") report "Test case 5 failed" severity error;

        -- Test case 6
        i <= "11111111";  -- Input value
        wait for 10 ns;
        assert (o = "11111111") report "Test case 6 failed" severity error;

        -- End of simulation
        wait;
    end process;

end Behavioral;
