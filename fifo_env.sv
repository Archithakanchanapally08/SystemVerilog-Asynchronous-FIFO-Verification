//--> Implementation of Asynch_FIFO environment:-

class fifo_environment;
	write_agent 		wr_agent_i = new();
	read_agent  		rd_agent_i = new();
	fifo_scoreboard  	sbd_i = new();

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO ENVIRONMENT"); 	
		fork 
			wr_agent_i.run();
        	rd_agent_i.run();
        	sbd_i.run();
		join
	endtask
endclass
