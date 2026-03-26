class spi_env extends uvm_env;
	`uvm_component_utils(spi_env)

 spi_agent agent;
 spi_scb scb;

 function new(string name,uvm_component parent);
	super.new(name,parent);
 endfunction

 function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	`uvm_info(get_type_name(),"SPI ENV Build phase",UVM_LOW)
	agent = spi_agent::type_id::create("agent",this);
	scb   = spi_scb::type_id::create("scb",this);
 endfunction

 function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	`uvm_info(get_type_name(),"SPI ENV Connect phase",UVM_LOW)
	agent.mon.mon_ap.connect(scb.sb_imp);
	`uvm_info(get_type_name(),"monitor scoreboard connected",UVM_LOW)
 endfunction
endclass
