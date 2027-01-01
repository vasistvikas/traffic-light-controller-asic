IVERILOG ?= iverilog
VVP ?= vvp

.PHONY: test clean
test:
	mkdir -p build
	$(IVERILOG) -g2012 -Wall -s trafficlight_tb -o build/trafficlight_tb trafficlight.v trafficlight_tb.v
	$(VVP) build/trafficlight_tb

clean:
	rm -rf build
