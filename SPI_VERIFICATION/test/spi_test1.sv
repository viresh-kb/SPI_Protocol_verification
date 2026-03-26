class spi_test1 extends spi_base_test;
	`uvm_component_utils(spi_test1)

  spi_seq1 seq;

  function new(string name,uvm_component parent);
	super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	`uvm_info(get_type_name(),"spi_test1 build phase",UVM_LOW)
  endfunction
	
  virtual task run_phase(uvm_phase phase);
	phase.raise_objection(this);
	seq = spi_seq1::type_id::create("seq");
	seq.start(env.agent.sqr);
	phase.drop_objection(this);
  endtask
endclass
