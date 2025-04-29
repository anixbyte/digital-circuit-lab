library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity square_wave is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           square_out : out STD_LOGIC);
end square_wave;

architecture Behavioral of square_wave is
    signal toggle: STD_LOGIC := '0';
begin
    process(clk, reset)
    begin
        if reset = '1' then
            toggle <= '0';
        elsif rising_edge(clk) then
            toggle <= not toggle;
        end if;
    end process;
    square_out <= toggle;
end Behavioral;
