//--> Implementation of Asynch_FIFO Write_MON:-

class wr_mon;
	fifo_wr_tx wr_tx;
	virtual fifo_interface vif;

	function new();
		vif = top.pif;
	endfunction

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO WRITE_MON"); 
		forever begin
			@(vif.wr_mon_cb);
			if(vif.wr_mon_cb.wr_en_i==1)begin 
				wr_tx = new();
				wr_tx.wr_en = vif.wr_mon_cb.wr_en_i;
				if(vif.wr_mon_cb.wr_en_i==1)
					wr_tx.wdata = vif.wr_mon_cb.wdata_i;
				wr_tx.full = vif.wr_mon_cb.full_o;
				wr_tx.overflow = vif.wr_mon_cb.overflow_o;
				fifo_common::wr_mon2cov.put(wr_tx);
				fifo_common::wr_mon2sbd.put(wr_tx);
			end
		end
	endtask
endclass
