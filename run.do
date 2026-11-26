#--> Compilation:-
vlog ../run/list.svh \
	+incdir+../RTL \
	+incdir+../common \
	+incdir+../write_agent \
	+incdir+../read_agent \
	+incdir+../scoreboard \
	+incdir+../top \
	+incdir+../run \

#--> Elaboration:- 
vsim -voptargs="+acc" top \
+testname=test_nwr_nrd

#--> Adding the waveform:-
#add wave -position insertpoint sim:/top/pif/*
do wave.do

#--> Simulation:-
run -all 
