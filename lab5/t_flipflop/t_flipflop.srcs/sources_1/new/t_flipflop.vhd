----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/21/2024 09:54:09 AM
-- Design Name: 
-- Module Name: t_flipflop - Behavioral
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



entity t_flipflop is
 Port (
 t: in std_logic;
 clk : in std_logic;
 rst:  in std_logic;
 dout: out std_logic
  );
end t_flipflop;

architecture Behavioral of t_flipflop is

begin
tff: process (t, clk,rst) is 
variable m: std_logic:='0';
begin
if (rst='1') then 
m := '0';
elsif(rising_edge(clk)) then 
    if (t='1') then
     m:= not m;
    end if;
end if;
dout<= m;
end process tff;




end Behavioral;
