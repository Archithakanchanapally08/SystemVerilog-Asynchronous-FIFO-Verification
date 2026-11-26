//--> Implementation of Asynch_FIFO Design:-

module asynch_fifo(wr_clk_i,rd_clk_i,rst_i,wr_en_i,wdata_i,full_o,overflow_o,rd_en_i,rdata_o,empty_o,underflow_o);
	parameter DEPTH = 16;
	parameter WIDTH = 8;
	parameter PTR_WIDTH = $clog2(DEPTH);

	input wr_clk_i,rd_clk_i,rst_i,wr_en_i,rd_en_i;
	input [WIDTH-1:0] wdata_i;
	output reg [WIDTH-1:0] rdata_o;
	output reg full_o,overflow_o,empty_o,underflow_o;

	reg [WIDTH-1:0] fifo [DEPTH-1:0];

	reg [PTR_WIDTH-1:0] wr_ptr,rd_ptr;
	reg [PTR_WIDTH-1:0] wr_ptr_gray,rd_ptr_gray;
	reg [PTR_WIDTH-1:0] wr_ptr_rd_clk,rd_ptr_wr_clk;
	reg wr_toggle_f, rd_toggle_f;
	reg wr_toggle_f_rd_clk, rd_toggle_f_wr_clk;

	integer i;

	always@(posedge wr_clk_i)begin 
		if(rst_i == 1)begin 	
			full_o 		= 0;
			overflow_o 	= 0;
			wr_ptr 		= 0;
			wr_toggle_f = 0;
			rd_ptr_wr_clk 		= 0;
			rd_toggle_f_wr_clk  = 0;
			wr_ptr_gray 		= 0;
			for(i=0; i<DEPTH; i=i+1)begin 
				fifo[i] = 0;	
			end
		end
		else begin  
//--> FIFO Writes:-
			overflow_o = 0;
			if(wr_en_i==1)begin 
				if(full_o == 1)begin 
					overflow_o = 1; 
					@(negedge wr_clk_i);
					overflow_o = 0; 
				end
				else begin  
					fifo[wr_ptr] = wdata_i; // mem[addr_i] = wdata_i;
					if(wr_ptr == DEPTH-1) wr_toggle_f = ~wr_toggle_f;
					wr_ptr = wr_ptr+1;
					wr_ptr_gray = {wr_ptr[3], wr_ptr[3:1] ^ wr_ptr[2:0]};
				end
			end

		end
	end

	always@(posedge rd_clk_i)begin 
//--> FIFO Reads:-
		if(rst_i == 1)begin 
			rdata_o 	= 0;
			empty_o 	= 1;
			underflow_o = 0;
			rd_ptr 		= 0;
			rd_toggle_f = 0;
			wr_ptr_rd_clk 		= 0;
			wr_toggle_f_rd_clk  = 0;
			rd_ptr_gray			= 0;
		end
		else begin 
			underflow_o= 0;
			if(rd_en_i==1)begin 
				if(empty_o == 1)begin  
					underflow_o = 1; 
					@(negedge rd_clk_i);
					underflow_o = 0; 
				end
				else begin  
					rdata_o = fifo[rd_ptr]; //rdata_o =  mem[addr_i];
					if(rd_ptr == DEPTH-1) rd_toggle_f = ~rd_toggle_f;
					rd_ptr = rd_ptr+1;
					rd_ptr_gray = {rd_ptr[3], rd_ptr[3:1] ^ rd_ptr[2:0]};
				end
			end
		end
	end
	

//--> Synchnorization of two clocks:-
	always@(posedge wr_clk_i)begin 
		rd_ptr_wr_clk = rd_ptr_gray;	
		rd_toggle_f_wr_clk = rd_toggle_f;
	end

	always@(posedge rd_clk_i)begin 
		wr_ptr_rd_clk = wr_ptr_gray;	
		wr_toggle_f_rd_clk = wr_toggle_f;
	end

//--> Checking the Full & Empty conditions:-
	always@(*)begin 
		full_o = 0;
		empty_o = 0;
		if(wr_ptr_gray == rd_ptr_wr_clk && wr_toggle_f != rd_toggle_f_wr_clk) full_o = 1;
		if(wr_ptr_rd_clk == rd_ptr_gray && wr_toggle_f_rd_clk == rd_toggle_f) empty_o = 1;
	end
endmodule
