VIVADO = vivado

PROJECT = fifo_8_8
PROJECT_FILE = build/$(PROJECT)/$(PROJECT).xpr

.PHONY: all build open clean

all: open

build: $(PROJECT_FILE)

$(PROJECT_FILE): scripts/create_project.tcl
	$(VIVADO) -mode batch -source scripts/create_project.tcl

open: build
	$(VIVADO) -mode gui $(PROJECT_FILE)

clean:
	rm -rf build .Xil
	rm -f *.log *.jou *.str
