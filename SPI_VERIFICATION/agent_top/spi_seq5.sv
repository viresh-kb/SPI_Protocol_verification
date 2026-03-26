class spi_seq5 extends spi_sequence;
	`uvm_object_utils(spi_seq5)
 function new(string name = "spi_seq5");
	super.new(name);
 endfunction

 virtual task body();
	spi_transaction tx;
	repeat(5) begin
	  tx = spi_transaction::type_id::create("tx");
	  start_item(tx);
	  assert(tx.randomize() with {soft din == 12'h100;})
	  else begin `uvm_error(get_type_name(),"Randomization failed") end
	  `uvm_info(get_type_name(),$sformatf("generated din = %0h", tx.din), UVM_LOW)
	  finish_item(tx);
	end
 endtask
endclass
