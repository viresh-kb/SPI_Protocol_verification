class spi_sequence extends uvm_sequence #(spi_transaction);
	`uvm_object_utils(spi_sequence)

  function new(string name = "spi_sequence");
	super.new(name);
  endfunction
endclass
