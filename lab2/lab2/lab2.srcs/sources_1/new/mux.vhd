library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
 
entity fulladder is   
  Port ( a : in STD_LOGIC;   
          b : in STD_LOGIC;            
          c : in STD_LOGIC;            
          Cout : out STD_LOGIC;            
          s : out STD_LOGIC); end fulladder; 
architecture Behavioral of fulladder is
 begin 
 s <= a xor (b xor c); 
Cout <= (a and b) or (b and c) or (a and c);
 end Behavioral; 
