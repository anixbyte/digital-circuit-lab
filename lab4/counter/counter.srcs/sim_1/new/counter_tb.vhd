----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2024 10:00:09 AM
-- Design Name: 
-- Module Name: counter_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_arith.ALL;
use IEEE.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity counter_tb is

end counter_tb;

architecture Behavioral of counter_tb is
component bitcounter
Port (rst: in std_logic;
clk: in std_logic;
Q: out std_logic_vector(3 downto 0) ;
updown: in std_logic);
end component;
signal rst:std_logic:='0';
signal clk:std_logic:='0';
signal Q: std_logic_vector(3 downto 0):="0000";
constant clk_period: time:=10 ns;
signal Updown:std_logic:='0';

begin
UUT: bitcounter port map(
updown=> updown,
rst=> rst,
clk=>clk,
Q=>Q);
clock_process: process
begin
while True loop
clk<='0';
wait for clk_period/2;
clk<='1';
wait for clk_period/2;
end loop;
end process;
stimuli : process
begin
updown<='1';
rst<='0';
wait for 1000 ns;
updown<='1';
rst<='0';
wait for 5000 ns;
updown<='0';
rst<='1';
wait for 1000 ns;
wait;
end process;

end Behavioral;
