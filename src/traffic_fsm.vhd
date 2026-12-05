library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_fsm is 
	
	generic (
		RED_TIME    : integer := 5;
		GREEN_TIME  : integer := 5;
		YELLOW_TIME : integer := 2
	);
	
	port (
		clk      : in STD_LOGIC;
		reset_n  : in STD_LOGIC;
		ticks_1S : in STD_LOGIC;
		
		red    : out STD_LOGIC;
		yellow : out STD_LOGIC;
		green  : out STD_LOGIC
	);

end traffic_fsm;

architecture RTL of traffic_fsm is 
	
	type state_type is (S_RED, S_GREEN, S_YELLOW);
	
	signal current_state : state_type := S_RED;
	signal next_state    : state_type := S_RED;
	
	signal elapsed_time  : integer range 0 to 255 := 0;
	signal next_elapsed  : integer range 0 to 255 := 0;
	
begin

    state_reg : process (clk)
    begin
        
		  if reset_n = '0' then
            
				current_state <= S_RED;
            elapsed_time  <= 0;
        
		  elsif rising_edge(clk) then
            
				current_state <= next_state;
            elapsed_time  <= next_elapsed;
        
		  
		  end if;
    
	 end process state_reg;
	
	next_state_logic : process(current_state, elapsed_time, ticks_1S)
	begin
	
		next_state <= current_state;
		next_elapsed <= elapsed_time;
		
		if ticks_1S = '1' then 
			case current_state is 
			
				when S_RED => 
					if elapsed_time = RED_TIME - 1 then 
						next_state <= S_GREEN;
						next_elapsed <= 0;
					else 
						next_elapsed <= elapsed_time + 1;
					end if;
					
				when S_GREEN => 
					if elapsed_time = GREEN_TIME - 1 then 
						next_state <= S_YELLOW;
						next_elapsed <= 0;
					else 
						next_elapsed <= elapsed_time + 1;
					end if; 
					
				when S_YELLOW => 
					if elapsed_time = YELLOW_TIME - 1 then 
						next_state <= S_RED;
						next_elapsed <= 0;
					else 
						next_elapsed <= elapsed_time + 1;
					end if;
					
			end case;
		end if;
	end process next_state_logic;
   
	output_logic : process (current_state)
   begin
		-- defaults avoid inferred latches
		red    <= '0';
      yellow <= '0';
      green  <= '0';

      case current_state is
			when S_RED    => red    <= '1';
         when S_GREEN  => green  <= '1';
         when S_YELLOW => yellow <= '1';
       end case;
    end process output_logic;

end RTL;
	
	