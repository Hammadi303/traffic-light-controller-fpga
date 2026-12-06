
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_tb is
end traffic_tb;

architecture SIM of traffic_tb is

    signal CLOCK_50 : STD_LOGIC := '0';
    signal KEY      : STD_LOGIC_VECTOR(3 downto 0) := "1111";

    signal LEDR : STD_LOGIC_VECTOR(17 downto 0);
    signal LEDG : STD_LOGIC_VECTOR(8 downto 0);

begin

    -- Generate a 50 MHz equivalent simulation clock
    CLOCK_50 <= not CLOCK_50 after 10 ns;


    -- Device Under Test
    DUT : entity work.traffic_top
        generic map (
            CLK_FREQ     => 10,
            GREEN_TIME   => 10,
            YELLOW_TIME  => 3,
            ALL_RED_TIME => 1
        )
        port map (
            CLOCK_50 => CLOCK_50,
            KEY      => KEY,
            LEDR     => LEDR,
            LEDG     => LEDG
        );


    -- Reset and simulation control
    stimulus : process
    begin

        -- Activate active-low reset
        KEY(0) <= '0';

        wait for 40 ns;

        -- Release reset
        KEY(0) <= '1';

        -- Allow the complete traffic sequence to run
        wait for 7 us;

        report "Two-road traffic simulation finished"
            severity note;

        wait;

    end process stimulus;

end SIM;
