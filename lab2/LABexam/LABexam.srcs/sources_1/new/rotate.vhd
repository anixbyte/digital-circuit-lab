library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rotate is
Port ( 
i: in std_logic_vector(7 downto 0);

o: out std_logic_vector(7 downto 0)

);
end rotate;

architecture Behavioral of rotate is


begin

 o<= i(3 downto 0)& i(7 downto 4) ;


end Behavioral;