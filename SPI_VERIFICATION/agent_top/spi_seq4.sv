class spi_seq4 extends spi_sequence;
	`uvm_object_utils(spi_seq4)
 function new(string name = "spi_seq4");
	super.new(name);
 endfunction

 virtual task body();
	spi_transaction tx;
	repeat(100) begin
	  tx = spi_transaction::type_id::create("tx");
	  start_item(tx);
	  assert(tx.randomize() with { din dist {[12'h321 : 12'h7D0] := 50 , [12'h7D1 : 12'hDAC] := 40 , [12'hDAD : 12'hFFF] :/ 80};})
	  else begin `uvm_error(get_type_name(),"Randomization failed") end
	  `uvm_info(get_type_name(),$sformatf("generated din = %0h", tx.din), UVM_LOW)
	  finish_item(tx);
	end
 endtask
endclass
