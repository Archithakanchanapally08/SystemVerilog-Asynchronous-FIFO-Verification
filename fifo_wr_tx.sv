//--> Implementation of Asynch_FIFO WR_TX:-

class fifo_wr_tx;
//--> Properties:- 
	rand bit wr_en;
	rand bit [WIDTH-1:0] wdata;
		 bit full,overflow;

//--> Methods:- 
	function void print(string str="FIFO_WR_TX");
		$display("********************************************************************"); 
		$display("\t--> Printing the data form | %0s |",str); 
		$display("\t--> TX_Type:- %0s_FIFO",wr_en?"WRITE":"IDEAL"); 
		$display("\t--> Write_data:- %0h",wdata); 
		$display("\t--> Full:- %b || Overflow:- %b",full,overflow); 
	endfunction

//--> Constraints:-
endclass
