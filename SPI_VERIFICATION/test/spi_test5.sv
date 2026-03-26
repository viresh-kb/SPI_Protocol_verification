class spi_test5 extends spi_base_test;
	`uvm_component_utils(spi_test5)

  spi_seq5 seq;

  function new(string name,uvm_component parent);
	super.new(name,parent);
  endfunction

 function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	`uvm_info(get_type_name(),"SPI BASE_TEST Build phase",UVM_LOW);
  endfunction

 virtual task run_phase(uvm_phase phase); 
	phase.raise_objection(this);
	seq = spi_seq5::type_id::create("seq");	
 	seq.start(env.agent.sqr);
	#20;
	phase.drop_objection(this);
 endtask

endclass
