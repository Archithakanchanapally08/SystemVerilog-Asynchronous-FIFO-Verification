//--> Implementation of top_module:-

module top;
	reg wr_clk_i,rd_clk_i,rst_i;
	fifo_environment env_i;
	fifo_interface pif(wr_clk_i,rd_clk_i,rst_i);

//--> DUT Port Connections:-
	asynch_fifo #(.DEPTH(DEPTH),.WIDTH(WIDTH)) dut(
													.wr_clk_i	(pif.wr_clk_i),
													.rd_clk_i	(pif.rd_clk_i),
													.rst_i		(pif.rst_i),
													.wr_en_i	(pif.wr_en_i),
													.wdata_i	(pif.wdata_i),
													.full_o		(pif.full_o),
													.overflow_o	(pif.overflow_o),
													.rd_en_i	(pif.rd_en_i),
													.rdata_o	(pif.rdata_o),
													.empty_o	(pif.empty_o),
													.underflow_o(pif.underflow_o));
	//--> Write Clock_Generation:-
	initial begin  
		wr_clk_i=0; 
		forever #5 wr_clk_i=~wr_clk_i; 
	end

	//--> Read Clock_Generation:-
	initial begin  
		rd_clk_i=0; 
		forever #7 rd_clk_i=~rd_clk_i; 
	end

	//--> Appling & Releasing Reset:-
	initial begin  
		$display("\t--> Inside the Asynch_FIFO TOP_MODULE"); 
		rst_i=1; 
		reset_fifo();
		repeat(2)@(posedge wr_clk_i);
		rst_i=0; 
		$value$plusargs("testname=%0s",fifo_common::testname);
		env_i = new();
		env_i.run();
	end

	task reset_fifo();
		pif.wr_en_i = 0;
		pif.rd_en_i = 0;
		pif.wdata_i = 0;
	endtask

	//--> Ending the Simulation:-
	initial begin  
		#10; 
		wait(fifo_common::wr_bfm_count==`COUNT && fifo_common::rd_bfm_count==`COUNT);
		#50;
		$display("\n********************************************************************"); 
		$display("\t--> Passing Testcase_Name:- %0s",fifo_common::testname); 
		if(fifo_common::num_matches!=0 && fifo_common::num_miss_matches==0)begin 
			$display("\t--> TEST_PASSED || Num_matches:- %0d | Num_miss_matches:- %0d",fifo_common::num_matches,fifo_common::num_miss_matches); 
		end
		else 
			$display("\t--> TEST_FAILED || Num_matches:- %0d | Num_miss_matches:- %0d",fifo_common::num_matches,fifo_common::num_miss_matches); 
		$display("********************************************************************"); 
		$finish(); 
	end
endmodule
