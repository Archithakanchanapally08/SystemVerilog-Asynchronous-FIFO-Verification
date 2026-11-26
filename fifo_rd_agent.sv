//--> Implementation of Asynch_FIFO Write_Agent:-

class read_agent;
	rd_gen	rd_gen_i = new();
	rd_bfm 	rd_bfm_i = new();
	rd_mon	rd_mon_i = new();
	rd_cov	rd_cov_i = new();

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO READ_AGENT"); 
		fork 
			rd_gen_i.run();
        	rd_bfm_i.run();
        	rd_mon_i.run();
        	rd_cov_i.run();
		join
	endtask
endclass
