//--> Implementation of Asynch_FIFO Read_MON:-

class rd_mon;
	fifo_rd_tx rd_tx;
	virtual fifo_interface vif;

	function new();
		vif = top.pif;
	endfunction

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO READ_MON"); 
		forever begin 
			@(vif.rd_mon_cb);
			if(vif.rd_mon_cb.rd_en_i==1)begin 
				rd_tx = new();
				rd_tx.rd_en = vif.rd_mon_cb.rd_en_i;
				if(vif.rd_mon_cb.rd_en_i==1)
					rd_tx.rdata = vif.rd_mon_cb.rdata_o;
				rd_tx.empty = vif.rd_mon_cb.empty_o;
				rd_tx.underflow = vif.rd_mon_cb.underflow_o;
				fifo_common::rd_mon2cov.put(rd_tx);
				fifo_common::rd_mon2sbd.put(rd_tx);
			end
		end
	endtask
endclass
