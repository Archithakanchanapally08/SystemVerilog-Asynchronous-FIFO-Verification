onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /top/pif/wr_clk_i
add wave -noupdate /top/pif/rst_i
add wave -noupdate -group WR_FIFO /top/pif/wr_en_i
add wave -noupdate -group WR_FIFO /top/pif/wdata_i
add wave -noupdate -group WR_FIFO /top/pif/full_o
add wave -noupdate -group WR_FIFO /top/pif/overflow_o
add wave -noupdate /top/pif/rd_clk_i
add wave -noupdate -group RD_FIFO /top/pif/rd_en_i
add wave -noupdate -group RD_FIFO /top/pif/rdata_o
add wave -noupdate -group RD_FIFO /top/pif/empty_o
add wave -noupdate -group RD_FIFO /top/pif/underflow_o
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {61 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {21 ns} {283 ns}
