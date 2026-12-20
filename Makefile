# ============================================================
# RV32I Processor Design
# SystemVerilog Simulation and Verification
# ============================================================

# Default target
.DEFAULT_GOAL := test

# Tool executables
VERILATOR ?= verilator
SURFER    ?= surfer

# Default design under test (DUT)
TOP ?= smoke

# RTL and testbench source files
RTL := rtl/$(TOP).sv
TB  := sim/tb_$(TOP).sv

# Top-level simulation module
SIM_TOP := tb_$(TOP)

# Generated directories and files
OBJ  := build/$(TOP)
BIN  := $(OBJ)/V$(SIM_TOP)
WAVE := build/$(TOP).vcd

# Common Verilator flags
VFLAGS := -Wall --timescale 1ns/1ns

# Simulation-specific flags
SFLAGS := --binary --timing --trace-vcd --assert

# Declare targets that do not represent physical files
.PHONY: all lint build test wave clean help

# Default simulation workflow
all: test

# Perform static analysis of the RTL
lint:
	$(VERILATOR) --lint-only --no-timing \
		$(VFLAGS) --top-module $(TOP) $(RTL)

# Generate and compile the simulation model
build: lint
	mkdir -p $(OBJ)
	$(VERILATOR) $(VFLAGS) $(SFLAGS) \
		--top-module $(SIM_TOP) \
		--Mdir $(OBJ) \
		$(RTL) $(TB)

# Execute the compiled simulation
test: build
	./$(BIN)

# Execute the simulation and inspect its waveform
wave: test
	$(SURFER) $(WAVE)

# Remove generated artifacts
clean:
	rm -rf build

# Display available targets
help:
	@echo "Available targets:"
	@echo "  make lint   - Analyze RTL"
	@echo "  make build  - Compile simulation"
	@echo "  make test   - Compile and execute"
	@echo "  make wave   - Simulate and open waveform"
	@echo "  make clean  - Remove generated files"
	@echo ""
	@echo "Example: make TOP=regfile test"
