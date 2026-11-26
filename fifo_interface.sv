//--> Implementation  of FIFO_Interface:-

interface fifo_interface(input reg wr_clk_i,rd_clk_i,rst_i); 
	logic wr_en_i,rd_en_i;
	logic [WIDTH-1:0] wdata_i;
	logic [WIDTH-1:0] rdata_o;
	logic full_o,overflow_o,empty_o,underflow_o;

//--> WRITE Related clocking blocks:-
	clocking wr_bfm_cb@(posedge wr_clk_i); 
		default input #0 output #1; 
			input full_o,overflow_o;
			output wr_en_i,wdata_i;
	endclocking

	clocking wr_mon_cb@(posedge wr_clk_i); 
		default input #0;
			input full_o,overflow_o,wr_en_i,wdata_i;
	endclocking

//--> READ Related clocking blocks:-
	clocking rd_bfm_cb@(posedge rd_clk_i); 
		default input #0 output #1; 
			input rdata_o,empty_o,underflow_o;
			output rd_en_i;
	endclocking

	clocking rd_mon_cb@(posedge rd_clk_i); 
		default input #0;
			input rdata_o,empty_o,underflow_o,rd_en_i;
	endclocking
endinterface
