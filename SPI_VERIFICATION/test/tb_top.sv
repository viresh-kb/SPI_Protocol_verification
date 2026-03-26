`include "uvm_macros.svh"
import uvm_pkg::*;
import spi_pkg_file::*;


module tb_top;

`include "uvm_macros.svh"

	bit clk=1'b0;
	
	spi_if spif(clk);

	top DUT(.clk(clk),
		.rst(spif.rst),
		.newd(spif.newd),
		.din(spif.din),
		.dout(spif.dout),
		.done(spif.done)
		);

  initial begin
	uvm_config_db#(virtual spi_if)::set(null,"*","spi_vif",spif);
  end

	always #2 clk = ~clk;

  initial begin
	run_test();
  end
endmodule
