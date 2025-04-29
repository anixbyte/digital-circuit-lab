library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity BCD_to_Excess3 is
    Port ( BCD_in  : in  STD_LOGIC_VECTOR (3 downto 0);  -- BCD input
           Excess3_out : out  STD_LOGIC_VECTOR (3 downto 0)  -- Excess-3 output
         );
end BCD_to_Excess3;

architecture Behavioral of BCD_to_Excess3 is
begin
    process(BCD_in)
    begin
        case BCD_in is
            when "0000" => Excess3_out <= "0011"; -- 0 + 3 = 3
            when "0001" => Excess3_out <= "0100"; -- 1 + 3 = 4
            when "0010" => Excess3_out <= "0101"; -- 2 + 3 = 5
            when "0011" => Excess3_out <= "0110"; -- 3 + 3 = 6
            when "0100" => Excess3_out <= "0111"; -- 4 + 3 = 7
            when "0101" => Excess3_out <= "1000"; -- 5 + 3 = 8
            when "0110" => Excess3_out <= "1001"; -- 6 + 3 = 9
            when "0111" => Excess3_out <= "1010"; -- 7 + 3 = 10
            when "1000" => Excess3_out <= "1011"; -- 8 + 3 = 11
            when "1001" => Excess3_out <= "1100"; -- 9 + 3 = 12
            when others => Excess3_out <= "0000"; -- default case
        end case;
    end process;
end Behavioral;
