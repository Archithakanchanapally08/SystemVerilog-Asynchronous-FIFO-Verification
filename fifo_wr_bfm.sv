//--> Implementation of Asynch_FIFO Write_BFM:-

class wr_bfm;
	fifo_wr_tx wr_tx;
	virtual fifo_interface vif;

	function new();
		vif = top.pif;	
	endfunction

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO WRITE_BFM"); 
		wait(!vif.rst_i);
		forever begin
			fifo_common::wr_gen2bfm.get(wr_tx);
			drive_tx(wr_tx);
			wr_tx.print("WR_BFM");
			fifo_common::wr_bfm_count++;
		end
	endtask

	task drive_tx(fifo_wr_tx wr_tx);
		@(vif.wr_bfm_cb);
		vif.wr_bfm_cb.wr_en_i <= wr_tx.wr_en;
		if(wr_tx.wr_en==1)
			 vif.wr_bfm_cb.wdata_i <= wr_tx.wdata;
		@(vif.wr_bfm_cb);
		vif.wr_bfm_cb.wr_en_i <= 0;
		vif.wr_bfm_cb.wdata_i <= 0;
		wr_tx.full = vif.wr_bfm_cb.full_o;
		wr_tx.overflow = vif.wr_bfm_cb.overflow_o;
	endtask
endclass
