
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_tb is
end traffic_tb;


architecture SIM of traffic_tb is

    -- Input signals
    signal CLOCK_50 : STD_LOGIC := '0';
    signal KEY      : STD_LOGIC_VECTOR(1 downto 0) := "11";
    signal SW       : STD_LOGIC_VECTOR(0 downto 0) := "0";

    -- Output signals
    signal LEDR     : STD_LOGIC_VECTOR(1 downto 0);
    signal LEDG     : STD_LOGIC_VECTOR(0 downto 0);

begin

    ------------------------------------------------
    -- 1. Clock generation
    ------------------------------------------------

    CLOCK_50 <= not CLOCK_50 after 10 ns;


    ------------------------------------------------
    -- 2. Device Under Test (DUT)
    ------------------------------------------------

    DUT : entity work.traffic_top

        generic map (
            CLK_FREQ    => 10,
            RED_TIME    => 5,
            GREEN_TIME  => 5,
            YELLOW_TIME => 2
        )

        port map (
            CLOCK_50 => CLOCK_50,
            KEY      => KEY,
            SW       => SW,
            LEDR     => LEDR,
            LEDG     => LEDG
        );


    ------------------------------------------------
    -- 3. Reset and simulation control
    ------------------------------------------------

    stimulus : process
    begin

        -- Activate reset
        KEY(0) <= '0';

        wait for 40 ns;

        -- Release reset
        KEY(0) <= '1';

        -- Allow the traffic controller to operate
        wait for 3 us;

        report "Simulation finished" severity note;

        wait;

    end process stimulus;

end SIM;
