library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_top is 
	generic(
		CLK_FREQ    : integer := 50000000;
		RED_TIME    : integer := 5;
		GREEN_TIME  : integer := 5;
		YEllOW_TIME : integer := 2
	);
	
	port(
		CLOCK_50 : in STD_LOGIC;
		KEY      : in STD_LOGIC_VECTOR(1 downto 0);
		sw       : in STD_LOGIC_VECTOR (0 downto 0);
		
		LEDR     : out STD_LOGIC_VECTOR (1 downto 0);
		LEDG     : out STD_LOGIC_VECTOR (0 downto 0)
	);
end traffic_top;

architecture STRUCTURAL of traffic_top is 
	signal ticks_1S      : STD_LOGIC;
	signal red_signal    : std_logic;
	signal yellow_signal : std_logic;
	signal green_signal  : std_logic;
	
begin 
	u_clock : entity work.clock_divider 
	
		generic map (
			CLK_FREQ => CLK_FREQ
		)
		
		port map (
			clk      => CLOCK_50,
			reset_n  => KEY(0),
			ticks_1s => ticks_1S
		);

	u_fsm : entity work.traffic_fsm
	
		generic map(
			RED_TIME    => RED_TIME,
			GREEN_TIME  => GREEN_TIME,
			YELlOW_TIME => YELlOW_TIME
		)
		
		port map (
			clk      => CLOCK_50,
			reset_n  => KEY(0),
			ticks_1S => ticks_1S,
			
			red    => red_signal,
			yellow => yellow_signal,
			green  => green_signal
		);
	
	LEDR(0) <= red_signal;
	LEDR(1) <= yellow_signal;
	LEDG(0) <= green_signal;
	
end STRUCTURAL;