----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2024 09:23:02 AM
-- Design Name: 
-- Module Name: 4bitcounter - Behavioral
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

entity bitcounter is
Port (rst: in std_logic;
clk: in std_logic;
Q: out std_logic_vector(3 downto 0);
updown: in std_logic
 );
end bitcounter;

architecture Behavioral of bitcounter is
signal count :std_logic_vector(3 downto 0):="0000";
begin
process (clk, rst)
begin
if (rst ='1') then count <= "0000";
elsif(clk' event and clk='1') then 
if(updown='1') then

count<=count+1;
else
count<=count-1;
end if;

end if;
end process;


end Behavioral;
