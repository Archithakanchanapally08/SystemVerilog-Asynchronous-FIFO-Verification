//--> Implementation of Asynch_FIFO Read_BFM:-

class rd_bfm;
	fifo_rd_tx rd_tx;
	virtual fifo_interface vif;

	function new();
		vif = top.pif;	
	endfunction

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO READ_BFM"); 
		forever begin
			fifo_common::rd_gen2bfm.get(rd_tx);
			drive_tx(rd_tx);
			rd_tx.print("RD_BFM");
			fifo_common::rd_bfm_count++;
		end
	endtask

	task drive_tx(fifo_rd_tx rd_tx);
		//wait(!vif.wr_bfm_cb.wr_en_i);
		@(vif.rd_bfm_cb);
		vif.rd_bfm_cb.rd_en_i <= rd_tx.rd_en;
		if(rd_tx.rd_en==1'b1)
			rd_tx.rdata = vif.rd_bfm_cb.rdata_o;
		@(vif.rd_bfm_cb);
		vif.rd_bfm_cb.rd_en_i <= 0;
		rd_tx.empty = vif.rd_bfm_cb.empty_o;
		rd_tx.underflow = vif.rd_bfm_cb.underflow_o;
	endtask
endclass
