//--> Implementation of Asynch_FIFO Write_Generator:-

class wr_gen;
	fifo_wr_tx wr_tx;

	task run();
		$display("\t--> Inside the Run_task of Asynch_FIFO WRITE_GENERATOR"); 
		case(fifo_common::testname) 
			"test_1wr":begin 
				wr_tx = new();
				assert(wr_tx.randomize() with {wr_tx.wr_en==1'b1;});
				fifo_common::wr_gen2bfm.put(wr_tx);
				wr_tx.print("WR_GEN");
			end
			"test_nwr":begin 
				repeat(`COUNT)begin
					wr_tx = new();
					assert(wr_tx.randomize() with {wr_tx.wr_en==1'b1;});
					fifo_common::wr_gen2bfm.put(wr_tx);
					wr_tx.print("WR_GEN");
				end
			end
			"test_full":begin 
				repeat(DEPTH)begin
					wr_tx = new();
					assert(wr_tx.randomize() with {wr_tx.wr_en==1'b1;});
					fifo_common::wr_gen2bfm.put(wr_tx);
					wr_tx.print("WR_GEN");
				end
			end
			"test_overflow":begin 
				repeat(DEPTH+5)begin
					wr_tx = new();
					assert(wr_tx.randomize() with {wr_tx.wr_en==1'b1;});
					fifo_common::wr_gen2bfm.put(wr_tx);
					wr_tx.print("WR_GEN");
				end
			end
			"test_1wr_1rd":begin 
				wr_tx = new();
				assert(wr_tx.randomize() with {wr_tx.wr_en==1'b1;});
				fifo_common::wr_gen2bfm.put(wr_tx);
				wr_tx.print("WR_GEN");
			end
			"test_nwr_nrd":begin 
				repeat(`COUNT)begin
					wr_tx = new();
					assert(wr_tx.randomize() with {wr_tx.wr_en==1'b1;});
					fifo_common::wr_gen2bfm.put(wr_tx);
					wr_tx.print("WR_GEN");
				end
			end
		endcase
	endtask
endclass
