//--> Implementation of Asynch_FIFO Read_COV:-

class rd_cov;
	fifo_rd_tx rd_tx;
	
	covergroup cg; 
	    RD_EN_CP:coverpoint rd_tx.rd_en 
		 {
			bins READ = {1'b1};
			ignore_bins NO_READ = {1'b0};
		 }
		EMPTY_CP:coverpoint rd_tx.empty
		 {
			bins EMPTY_0 = {1'b0};
			bins EMPTY_1 = {1'b1};
		 }
		UNDERFLOW_CP:coverpoint rd_tx.underflow
		 {
			bins UNDERFLOW_0 = {1'b0};
			bins UNDERFLOW_1 = {1'b1};
		 }
	endgroup 

	function new();
		cg = new();
	endfunction

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO READ_COV"); 
		forever begin 
			fifo_common::rd_mon2cov.get(rd_tx);
			cg.sample();
		end
	endtask
endclass
