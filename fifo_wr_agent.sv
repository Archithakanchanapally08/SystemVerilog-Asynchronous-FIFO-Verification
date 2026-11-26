//--> Implementation of Asynch_FIFO Write_Agent:-

class write_agent;
	wr_gen	wr_gen_i = new();
	wr_bfm 	wr_bfm_i = new();
	wr_mon	wr_mon_i = new();
	wr_cov	wr_cov_i = new();

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO Write_Agent"); 
		fork 
			wr_gen_i.run();
        	wr_bfm_i.run();
        	wr_mon_i.run();
        	wr_cov_i.run();
		join
	endtask
endclass
