library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_signal_generator is
end tb_signal_generator;

architecture Behavioral of tb_signal_generator is
    -- Component declaration for the Unit Under Test (UUT)
    component signal_generator
        Port ( clk : in STD_LOGIC;
               reset : in STD_LOGIC;
               rx : in STD_LOGIC;
               signal_out : out INTEGER);
    end component;

    -- Signals for testbench
    signal clk_tb : STD_LOGIC := '0';
    signal reset_tb : STD_LOGIC := '0';
    signal rx_tb : STD_LOGIC := '1'; -- Idle state for UART
    signal signal_out_tb : INTEGER;

    -- Clock period definition
    constant clk_period : time := 20 ns;

begin
    -- Instantiate the Unit Under Test (UUT)
    uut: signal_generator
        Port map (
            clk => clk_tb,
            reset => reset_tb,
            rx => rx_tb,
            signal_out => signal_out_tb
        );

    -- Clock process definitions
    clk_process :process
    begin
        clk_tb <= '0';
        wait for clk_period / 2;
        clk_tb <= '1';
        wait for clk_period / 2;
    end process;

    -- UART Transmitter process for sending serial data
    uart_tx_proc: process
        procedure send_uart(data : in STD_LOGIC_VECTOR(7 downto 0)) is
        begin
            -- Send start bit
            rx_tb <= '0';
            wait for 5208 * clk_period; -- 10417 ns assuming 50 MHz clock

            -- Send data bits
            for i in 0 to 7 loop
                rx_tb <= data(i);
                wait for 5208 * clk_period;
            end loop;

            -- Send stop bit
            rx_tb <= '1';
            wait for 5208 * clk_period;
        end procedure;

    begin
        -- Hold reset state for 40 ns
        reset_tb <= '1';
        wait for 40 ns;
        reset_tb <= '0';

        -- Send "00000000" to select square wave
        send_uart("00000000");
        wait for 200 ns;

        -- Send "00000001" to select triangle wave
        send_uart("00000001");
        wait for 200 ns;

        -- Send "00000010" to select sine wave
        send_uart("00000010");
        wait for 200 ns;

        -- Stop the simulation
        wait;
    end process;

end Behavioral;
