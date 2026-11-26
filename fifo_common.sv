parameter DEPTH = 16;
parameter WIDTH = 08;
parameter PTR_WIDTH = $clog2(DEPTH);

`define COUNT 16

class fifo_common;
	static string testname;
	static int wr_bfm_count,rd_bfm_count;

	static mailbox wr_gen2bfm = new();
	static mailbox rd_gen2bfm = new();
	static mailbox wr_mon2cov = new();
	static mailbox rd_mon2cov = new();
	static mailbox wr_mon2sbd = new();
	static mailbox rd_mon2sbd = new();

	static int num_matches,num_miss_matches;
endclass
