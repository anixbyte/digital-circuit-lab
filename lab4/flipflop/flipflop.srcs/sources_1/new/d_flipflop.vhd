----------------------------------------------------------------------------------

----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity d_flipflop is
Port (
din : in std_logic;
clk: in std_logic;
rst: in std_logic;
q: out std_logic );
end d_flipflop;

architecture Behavioral of d_flipflop is

begin
process (clk, rst, din) begin
if(rst='1') then
q<='0';
elsif(clk' event and clk='1')
then
q<= din;
    end if;
end process;


end Behavioral;
