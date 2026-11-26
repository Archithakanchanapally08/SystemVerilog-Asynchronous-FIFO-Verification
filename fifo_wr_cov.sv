//--> Implementation of Asynch_FIFO Write_COV:-

class wr_cov;
	fifo_wr_tx wr_tx;

	covergroup cg; 
	    WR_EN_CP:coverpoint wr_tx.wr_en 
		 {
			bins WRITE = {1'b1};
			ignore_bins NO_WRITE = {1'b0};
		 }
		FULL_CP:coverpoint wr_tx.full
		 {
			bins FULL_0 = {1'b0};
			bins FULL_1 = {1'b1};
		 }
		OVERFLOW_CP:coverpoint wr_tx.overflow
		 {
			bins OVERFLOW_0 = {1'b0};
			bins OVERFLOW_1 = {1'b1};
		 }
	endgroup 

	function new();
		cg = new();
	endfunction

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO WRITE_COV"); 
		forever begin
			fifo_common::wr_mon2cov.get(wr_tx);
			cg.sample();
		end
	endtask
endclass

