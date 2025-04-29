----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2024 09:59:46 AM
-- Design Name: 
-- Module Name: fourbit_fullAdder_tb - Behavioral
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



entity fourbit_fullAdder_tb is
--  Port ( );
end;

architecture Behavioral of fourbit_fullAdder_tb is
    component fourbit_fulladder Port(
         A: in std_logic_vector(3 downto 0);
    B: in std_logic_vector(3 downto 0);
    S: out std_logic_vector(3 downto 0);
    cout: out std_logic );
    end component;
     signal A : std_logic_vector(3 downto 0);
     signal B : std_logic_vector(3 downto 0);
    
     signal cout : std_logic;
     signal S : std_logic_vector(3 downto 0);
     
begin
uut: fourbit_fulladder port map(
A=>A,
B=>B,
cout=>cout,
S=>S

);
stimuli: process
begin
wait for 10 ns;
A<="0000";
B<="0001";

wait for 10 ns;
A<="1111";
B<="1111";

end process;


end Behavioral;
