 
library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
 
entity fulladder_tb is 
end fulladder_tb; 
 
architecture Behavioral of fulladder_tb is 
component fulladder Port ( a : in STD_LOGIC;            b : in STD_LOGIC;            c : in STD_LOGIC;            Cout : out STD_LOGIC;            s : out STD_LOGIC); 
           end component; 
            
           signal a: std_logic :='0'; 
           signal b: std_logic :='0';            signal c: std_logic :='0';            signal Cout: std_logic :='0'; 
           signal s: std_logic :='0'; 
            
begin UUT: fulladder POrt Map( a => a, b => b, c=>c, Cout=>Cout, s=>s); 
 
stimuli: process begin wait for 10ns; a<='0'; b<='0'; c<='0'; 
 
wait for 10ns; a<='0'; b<='0'; c<='1'; 
 
wait for 10ns; a<='0'; b<='1'; c<='0'; 
 
wait for 10ns; a<='0'; b<='1'; c<='1'; 
 
wait for 10ns; a<='1'; b<='0'; c<='0'; 
 
wait for 10ns; 
a<='1'; b<='0'; c<='1'; 
 
wait for 10ns; a<='1'; b<='1'; 
c<='0'; 
 
wait for 10ns; a<='1'; b<='1'; c<='1'; wait; 
end process; 
 
end Behavioral; 
