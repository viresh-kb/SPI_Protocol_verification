# Makefile for SPI UVM Testbench

SIMULATOR = Questa
work = work

# ---------------- TEST LIST ----------------
TESTS = spi_test spi_test1 spi_test2 spi_test3 spi_test4 spi_test5

# RTL
RTL  = ../rtl/spi_rtl.sv
INTF = ../rtl/spi_if.sv

# TESTBENCH
PKG  = ../test/spi_pkg_file.sv
TOP  = ../test/tb_top.sv

# Include directories
INC = +incdir+../rtl +incdir+../agent_top +incdir+../env +incdir+../test

VSIMOPT   = -vopt -voptargs=+acc
VSIMCOV   = -coverage -sva
VSIMBATCH = -c -do "log -r /*; coverage save -onexit spi_cov; run -all; exit"

# ----------------------------------------------------------
help:
	@echo "make run_<test>        : Run individual test (batch)"
	@echo "make gui_<test>        : Run individual test (GUI)"
	@echo "make regress           : Run all tests (batch)"
	@echo "make regress_gui       : Run all tests (GUI)"
	@echo "make clean             : Clean build"

# ---------------- Compile ----------------
sv_cmp:
	vlib $(work)
	vmap work $(work)
	vlog -sv -work $(work) $(RTL) $(INC) $(INTF) $(PKG) $(TOP)

# ---------------- Batch Run Template ----------------
define RUN_BATCH
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) \
	     -wlf wave_$1.wlf -l log_$1.txt -sv_seed random \
	     work.tb_top +UVM_TESTNAME=$1
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive \
	     -html cov_$1
endef

# ---------------- GUI Run Template ----------------
define RUN_GUI
	vsim $(VSIMOPT) work.tb_top +UVM_TESTNAME=$1 \
	     -do "add wave -r /*; run -all"
endef

# ---------------- Single Test Batch ----------------
run_%: sv_cmp
	@echo "Running Batch Test: $*"
	$(call RUN_BATCH,$*)

# ---------------- Single Test GUI ----------------
gui_%: sv_cmp
	@echo "Running GUI Test: $*"
	$(call RUN_GUI,$*)

# ---------------- Regression Batch ----------------
regress: sv_cmp
	@echo "========== REGRESSION (BATCH) =========="
	@for test in $(TESTS); do \
		echo "Running $$test"; \
		vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) \
		     -wlf wave_$$test.wlf -l log_$$test.txt -sv_seed random \
		     work.tb_top +UVM_TESTNAME=$$test; \
	done
	@echo "Merging coverage..."
	vcover merge merged_cov.ucdb spi_cov*
	vcover report -cvg -details -html merged_cov
	@echo "Regression Complete."

# ---------------- Regression GUI ----------------
regress_gui: sv_cmp
	@echo "========== REGRESSION (GUI) =========="
	@for test in $(TESTS); do \
		echo "Running $$test in GUI"; \
		vsim $(VSIMOPT) work.tb_top +UVM_TESTNAME=$$test \
		     -do "add wave -r /*; run -all"; \
	done
	@echo "GUI Regression Complete."

# ---------------- Clean ----------------
clean:
	rm -rf transcript* log_* cov_* merged_cov* spi_cov* *.wlf modelsim.ini work
	clear
