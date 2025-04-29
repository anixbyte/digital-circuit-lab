library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity SineWaveGenerator is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           sine_out : out STD_LOGIC_VECTOR (7 downto 0)); -- Output is 8-bit sine wave
end SineWaveGenerator;

architecture Behavioral of SineWaveGenerator is
    constant TABLE_SIZE : integer := 256; -- Size of sine lookup table
    type memory_array is array (0 to TABLE_SIZE - 1) of STD_LOGIC_VECTOR(7 downto 0); -- 8-bit sine lookup table
    constant sine_table : memory_array := (
        x"80",x"83",x"86",x"89",x"8c",x"8f",x"92",x"95",
        x"98",x"9b",x"9e",x"a2",x"a5",x"a8",x"ab",x"ae",
        x"b1",x"b4",x"b7",x"ba",x"bd",x"c0",x"c3",x"c5",
        x"c8",x"cb",x"ce",x"d1",x"d4",x"d6",x"d9",x"dc",
        x"df",x"e1",x"e4",x"e6",x"e9",x"ec",x"ee",x"f1",
        x"f3",x"f5",x"f8",x"fa",x"fc",x"fe",x"100",x"103",
        x"105",x"107",x"109",x"10b",x"10d",x"10f",x"111",
        x"113",x"114",x"116",x"118",x"11a",x"11b",x"11d",
        x"11e",x"120",x"121",x"123",x"124",x"125",x"127",
        x"128",x"129",x"12a",x"12b",x"12c",x"12d",x"12e",
        x"12f",x"12f",x"130",x"131",x"132",x"132",x"133",
        x"133",x"134",x"134",x"134",x"134",x"135",x"134",
        x"134",x"134",x"134",x"134",x"133",x"133",x"132",
        x"132",x"131",x"130",x"12f",x"12f",x"12e",x"12d",
        x"12c",x"12b",x"12a",x"129",x"128",x"127",x"125",
        x"124",x"123",x"121",x"120",x"11e",x"11d",x"11b",
        x"11a",x"118",x"116",x"114",x"113",x"111",x"10f",
        x"10d",x"10b",x"109",x"107",x"105",x"103",x"100",
        x"fe",x"fc",x"fa",x"f8",x"f5",x"f3",x"f1",x"ee",
        x"ec",x"e9",x"e6",x"e4",x"e1",x"df",x"dc",x"d9",
        x"d6",x"d4",x"d1",x"ce",x"cb",x"c8",x"c5",x"c3",
        x"c0",x"bd",x"ba",x"b7",x"b4",x"b1",x"ae",x"ab",
        x"a8",x"a5",x"a2",x"9e",x"9b",x"98",x"95",x"92",
        x"8f",x"8c",x"89",x"86",x"83",x"80",x"7d",x"7a",
        x"77",x"74",x"71",x"6e",x"6b",x"68",x"65",x"61",
        x"5e",x"5b",x"58",x"55",x"52",x"4f",x"4c",x"49",
        x"46",x"43",x"40",x"3e",x"3b",x"38",x"35",x"32",
        x"2f",x"2c",x"29",x"26",x"24",x"21",x"1e",x"1b",
        x"19",x"16",x"13",x"11",x"0e",x"0b",x"09",x"06",
        x"04",x"01",x"00",x"00",x"00",x"00",x"00",x"00",
        x"00",x"00",x"00",x"00",x"00",x"00",x"00",x"00",
        x"00",x"00",x"01",x"04",x"06",x"09",x"0b",x"0e",
        x"11",x"13",x"16",x"19",x"1b",x"1e",x"21",x"24",
        x"26",x"29",x"2c",x"2f",x"32",x"35",x"38",x"3b",
        x"3e",x"40",x"43",x"46",x"49",x"4c",x"4f",x"52",
        x"55",x"58",x"5b",x"5e",x"61",x"65",x"68",x"6b",
        x"6e",x"71",x"74",x"77",x"7a",x"7d",x"80"
    ); -- Pre-calculated 256 point sine table
    signal phase_accumulator : unsigned(7 downto 0) := (others => '0'); -- Phase accumulator
    signal sine_index : integer range 0 to TABLE_SIZE - 1 := 0; -- Index for sine lookup table

begin
    sine_generation_process: process(clk, rst)
    begin
        if rst = '1' then
            phase_accumulator <= (others => '0'); -- Reset phase

sine_index <= 0; -- Reset sine index
sine_out <= sine_table(sine_index);
elsif rising_edge(clk) then
phase_accumulator <= phase_accumulator + 1; -- Increment phase accumulator
if phase_accumulator = to_unsigned(TABLE_SIZE - 1, phase_accumulator'length) then
phase_accumulator <= (others => '0'); -- Wrap phase accumulator around
sine_index <= 0; -- Reset sine index
else
sine_index <= sine_index + 1; -- Increment sine index
end if;
sine_out <= sine_table(sine_index); -- Output sine value from lookup table
end if;
end process sine_generation_process;
end Behavioral;