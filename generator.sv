class generator;

transaction tr;
mailbox gen2drvA;
event drvdoneA;
int num_transactions;

function  new(mailbox gen2drvA);
	this.gen2drvA=gen2drvA;
endfunction

task run();
	repeat(num_transactions);
	begin
		tr=new();
		assert (!tr.randomize)
		$display("randomization failed");
		else
			gen2drvA.put(tr);
		@(drvdoneA);
	end
endtask : run
endclass : generator