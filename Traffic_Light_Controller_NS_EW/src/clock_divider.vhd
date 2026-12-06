
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clock_divider is
    generic (
        CLK_FREQ : integer := 50000000
    );
    port (
        clk      : in  STD_LOGIC;
        reset_n  : in  STD_LOGIC;
        ticks_1s : out STD_LOGIC
    );
end clock_divider;

architecture RTL of clock_divider is

    signal counter : integer range 0 to CLK_FREQ-1 := 0;

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset_n = '0' then
                counter <= 0;
                ticks_1s <= '0';

            else
                if counter = CLK_FREQ-1 then
                    counter <= 0;
                    ticks_1s <= '1';

                else
                    counter <= counter + 1;
                    ticks_1s <= '0';

                end if;
            end if;

        end if;
    end process;

end RTL;
