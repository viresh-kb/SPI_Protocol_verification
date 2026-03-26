class spi_base_test extends uvm_test;
	`uvm_component_utils(spi_base_test)

  spi_env env;
  spi_sequence seq;

  function new(string name,uvm_component parent);
	super.new(name,parent);
  endfunction

 function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	`uvm_info(get_type_name(),"SPI BASE_TEST Build phase",UVM_LOW);
	env = spi_env::type_id::create("env",this);
	seq = spi_sequence::type_id::create("seq");
  endfunction

 function void end_of_elaboration_phase(uvm_phase phase);
	super.end_of_elaboration_phase(phase);
	`uvm_info(get_type_name(),"SPI BASE_TEST end of elaboration phase", UVM_LOW)
	uvm_top.print_topology();
 endfunction
endclass
