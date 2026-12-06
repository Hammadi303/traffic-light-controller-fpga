
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_fsm is
    generic (
        GREEN_TIME  : integer := 10;
        YELLOW_TIME : integer := 3;
        ALL_RED_TIME : integer := 1
    );
    port (
        clk       : in STD_LOGIC;
        reset_n   : in STD_LOGIC;
        ticks_1s  : in STD_LOGIC;

        ns_red    : out STD_LOGIC;
        ns_yellow : out STD_LOGIC;
        ns_green  : out STD_LOGIC;

        ew_red    : out STD_LOGIC;
        ew_yellow : out STD_LOGIC;
        ew_green  : out STD_LOGIC
    );
end traffic_fsm;

architecture RTL of traffic_fsm is

    type state_type is (
        S_NS_GREEN,
        S_NS_YELLOW,
        S_ALL_RED_1,
        S_EW_GREEN,
        S_EW_YELLOW,
        S_ALL_RED_2
    );

    signal current_state : state_type := S_NS_GREEN;
    signal next_state    : state_type := S_NS_GREEN;

    signal elapsed_time : integer range 0 to 255 := 0;
    signal next_elapsed : integer range 0 to 255 := 0;

begin

    -- 1. Sequential state register
    state_reg : process(clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                current_state <= S_NS_GREEN;
                elapsed_time  <= 0;
            else
                current_state <= next_state;
                elapsed_time  <= next_elapsed;
            end if;
        end if;
    end process state_reg;


    -- 2. Next-state and timing logic
    next_state_logic : process(current_state, elapsed_time, ticks_1s)
    begin
        next_state   <= current_state;
        next_elapsed <= elapsed_time;

        if ticks_1s = '1' then

            case current_state is

                when S_NS_GREEN =>
                    if elapsed_time = GREEN_TIME - 1 then
                        next_state   <= S_NS_YELLOW;
                        next_elapsed <= 0;
                    else
                        next_elapsed <= elapsed_time + 1;
                    end if;

                when S_NS_YELLOW =>
                    if elapsed_time = YELLOW_TIME - 1 then
                        next_state   <= S_ALL_RED_1;
                        next_elapsed <= 0;
                    else
                        next_elapsed <= elapsed_time + 1;
                    end if;

                when S_ALL_RED_1 =>
                    if elapsed_time = ALL_RED_TIME - 1 then
                        next_state   <= S_EW_GREEN;
                        next_elapsed <= 0;
                    else
                        next_elapsed <= elapsed_time + 1;
                    end if;

                when S_EW_GREEN =>
                    if elapsed_time = GREEN_TIME - 1 then
                        next_state   <= S_EW_YELLOW;
                        next_elapsed <= 0;
                    else
                        next_elapsed <= elapsed_time + 1;
                    end if;

                when S_EW_YELLOW =>
                    if elapsed_time = YELLOW_TIME - 1 then
                        next_state   <= S_ALL_RED_2;
                        next_elapsed <= 0;
                    else
                        next_elapsed <= elapsed_time + 1;
                    end if;

                when S_ALL_RED_2 =>
                    if elapsed_time = ALL_RED_TIME - 1 then
                        next_state   <= S_NS_GREEN;
                        next_elapsed <= 0;
                    else
                        next_elapsed <= elapsed_time + 1;
                    end if;

            end case;
        end if;
    end process next_state_logic;


    -- 3. Output logic (Moore FSM)
    output_logic : process(current_state)
    begin

        -- Default: all lights OFF
        ns_red    <= '0';
        ns_yellow <= '0';
        ns_green  <= '0';

        ew_red    <= '0';
        ew_yellow <= '0';
        ew_green  <= '0';

        case current_state is

            when S_NS_GREEN =>
                ns_green <= '1';
                ew_red   <= '1';

            when S_NS_YELLOW =>
                ns_yellow <= '1';
                ew_red    <= '1';

            when S_ALL_RED_1 =>
                ns_red <= '1';
                ew_red <= '1';

            when S_EW_GREEN =>
                ns_red   <= '1';
                ew_green <= '1';

            when S_EW_YELLOW =>
                ns_red    <= '1';
                ew_yellow <= '1';

            when S_ALL_RED_2 =>
                ns_red <= '1';
                ew_red <= '1';

        end case;

    end process output_logic;

end RTL;
