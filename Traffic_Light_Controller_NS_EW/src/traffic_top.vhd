
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_top is
    generic (
        CLK_FREQ     : integer := 50000000;
        GREEN_TIME   : integer := 10;
        YELLOW_TIME  : integer := 3;
        ALL_RED_TIME : integer := 1
    );
    port (
        CLOCK_50 : in STD_LOGIC;
        KEY      : in STD_LOGIC_VECTOR(3 downto 0);

        LEDR     : out STD_LOGIC_VECTOR(17 downto 0);
        LEDG     : out STD_LOGIC_VECTOR(8 downto 0)
    );
end traffic_top;

architecture STRUCTURAL of traffic_top is

    signal ticks_1s : STD_LOGIC;

    signal ns_red    : STD_LOGIC;
    signal ns_yellow : STD_LOGIC;
    signal ns_green  : STD_LOGIC;

    signal ew_red    : STD_LOGIC;
    signal ew_yellow : STD_LOGIC;
    signal ew_green  : STD_LOGIC;

begin

    -- Clock divider
    u_clock : entity work.clock_divider
        generic map (
            CLK_FREQ => CLK_FREQ
        )
        port map (
            clk      => CLOCK_50,
            reset_n  => KEY(0),
            ticks_1s => ticks_1s
        );


    -- Two-road traffic light FSM
    u_fsm : entity work.traffic_fsm
        generic map (
            GREEN_TIME   => GREEN_TIME,
            YELLOW_TIME  => YELLOW_TIME,
            ALL_RED_TIME => ALL_RED_TIME
        )
        port map (
            clk       => CLOCK_50,
            reset_n   => KEY(0),
            ticks_1s  => ticks_1s,

            ns_red    => ns_red,
            ns_yellow => ns_yellow,
            ns_green  => ns_green,

            ew_red    => ew_red,
            ew_yellow => ew_yellow,
            ew_green  => ew_green
        );


    -- North-South lights
    LEDR(0) <= ns_red;
    LEDR(1) <= ns_yellow;
    LEDR(2) <= ns_green;

    -- East-West lights
    LEDR(3) <= ew_red;
    LEDR(4) <= ew_yellow;
    LEDR(5) <= ew_green;

    -- Unused LEDs
    LEDR(17 downto 6) <= (others => '0');
    LEDG <= (others => '0');

end STRUCTURAL;
