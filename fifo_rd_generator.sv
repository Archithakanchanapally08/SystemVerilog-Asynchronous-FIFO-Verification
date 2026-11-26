//--> Implementation of Asynch_FIFO Read_Generator:-

class rd_gen;
	fifo_rd_tx rd_tx;

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO READ_GENERATOR"); 
		case(fifo_common::testname) 
			"test_1wr_1rd":begin 
				wait(fifo_common::wr_bfm_count==1);
				rd_tx = new();
				assert(rd_tx.randomize() with {rd_tx.rd_en==1'b1;});
				fifo_common::rd_gen2bfm.put(rd_tx);
				rd_tx.print("RD_GEN");
			end
			"test_nwr_nrd":begin 
				wait(fifo_common::wr_bfm_count==`COUNT);
				repeat(`COUNT)begin
					rd_tx = new();
					assert(rd_tx.randomize() with {rd_tx.rd_en==1'b1;});
					fifo_common::rd_gen2bfm.put(rd_tx);
					rd_tx.print("RD_GEN");
				end
			end
		endcase
	endtask
endclass
