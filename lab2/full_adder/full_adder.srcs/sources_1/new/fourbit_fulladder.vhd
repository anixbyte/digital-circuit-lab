


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity fourbit_fulladder is
    port (
    A: in std_logic_vector(3 downto 0);
    B: in std_logic_vector(3 downto 0);
    S: out std_logic_vector(3 downto 0);
    cout: out std_logic );
end fourbit_fulladder;

architecture Behavioral of fourbit_fulladder is
component fullAdder Port(
        a : in STD_LOGIC;
        b : in STD_LOGIC;            
        c : in STD_LOGIC;            
        Cout : out STD_LOGIC;            
        s : out STD_LOGIC);
       
 end component;
 signal carry : std_logic_vector(2 downto 0);       
begin
u0: fullAdder port map(
A=>A(0), B=>B(0), c=>'0',S=>S(0), cout=> Carry(0)
);
u1: fullAdder port map(
A=>A(1), B=>B(1), c=>Carry(0),S=>S(1), cout=> Carry(1)
);
u2: fullAdder port map(
A=>A(2), B=>B(2), c=>Carry(1),S=>S(2), cout=> Carry(2)
);
u3: fullAdder port map(
A=>A(3), B=>B(3), c=>Carry(2),S=>S(3), cout=> cout
);


end Behavioral;
