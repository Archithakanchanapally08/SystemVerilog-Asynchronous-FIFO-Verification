//--> Implementation of Asynch_FIFO RD_TX:-

class fifo_rd_tx;
//--> Properties:- 
	rand bit rd_en;
		 bit [WIDTH-1:0] rdata;
		 bit empty, underflow;

//--> Methods:- 
	function void print(string str="FIFO_RD_TX");
		$display("********************************************************************"); 
		$display("\t--> Printing the data form | %0s |",str); 
		$display("\t--> TX_Type:- %0s_FIFO",rd_en?"READ":"IDEAL"); 
		$display("\t--> Read_data:- %0h",rdata); 
		$display("\t--> Empty:- %b || Underflow:- %b",empty,underflow); 
	endfunction

//--> Constraints:-
endclass
