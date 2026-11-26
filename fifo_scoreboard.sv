//--> Implementation of Asynch_FIFO Scoreboard:-

class fifo_scoreboard;
	fifo_wr_tx wr_tx;
	fifo_rd_tx rd_tx;

	int temp,fifoQ[$];

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO SCOREBOARD"); 	
		forever begin 
			fifo_common::wr_mon2sbd.get(wr_tx);
			fifo_common::rd_mon2sbd.get(rd_tx);
			if(wr_tx.wr_en==1) fifoQ.push_back(wr_tx.wdata);
			if(rd_tx.rd_en==1)begin 
				temp = fifoQ.pop_front();
				if(temp == rd_tx.rdata) fifo_common::num_matches++;
				else fifo_common::num_miss_matches++;
			end
		end
	endtask
endclass
