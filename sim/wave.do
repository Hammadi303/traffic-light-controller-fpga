onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /traffic_tb/CLOCK_50
add wave -noupdate /traffic_tb/KEY
add wave -noupdate /traffic_tb/SW
add wave -noupdate /traffic_tb/LEDR
add wave -noupdate /traffic_tb/LEDG
add wave -noupdate /traffic_tb/DUT/CLOCK_50
add wave -noupdate /traffic_tb/DUT/KEY
add wave -noupdate /traffic_tb/DUT/sw
add wave -noupdate /traffic_tb/DUT/LEDR
add wave -noupdate /traffic_tb/DUT/LEDG
add wave -noupdate /traffic_tb/DUT/ticks_1S
add wave -noupdate /traffic_tb/DUT/red_signal
add wave -noupdate /traffic_tb/DUT/yellow_signal
add wave -noupdate /traffic_tb/DUT/green_signal
add wave -noupdate /traffic_tb/DUT/u_clock/clk
add wave -noupdate /traffic_tb/DUT/u_clock/reset_n
add wave -noupdate /traffic_tb/DUT/u_clock/ticks_1s
add wave -noupdate /traffic_tb/DUT/u_clock/counter
add wave -noupdate /traffic_tb/DUT/u_fsm/clk
add wave -noupdate /traffic_tb/DUT/u_fsm/reset_n
add wave -noupdate /traffic_tb/DUT/u_fsm/ticks_1S
add wave -noupdate /traffic_tb/DUT/u_fsm/red
add wave -noupdate /traffic_tb/DUT/u_fsm/yellow
add wave -noupdate /traffic_tb/DUT/u_fsm/green
add wave -noupdate /traffic_tb/DUT/u_fsm/current_state
add wave -noupdate /traffic_tb/DUT/u_fsm/next_state
add wave -noupdate /traffic_tb/DUT/u_fsm/elapsed_time
add wave -noupdate /traffic_tb/DUT/u_fsm/next_elapsed
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {675342 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 278
configure wave -valuecolwidth 51
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {2906484 ps} {3004922 ps}
