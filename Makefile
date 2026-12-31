HLC ?= hlc
BUILD_DIR := build
BIN := $(BUILD_DIR)/samm-linux

.PHONY: all build test clean

all: build

build:
	@mkdir -p $(BUILD_DIR)
	$(HLC) build -O2 -o $(BIN)

test:
	$(HLC) test -I src tests

clean:
	rm -rf $(BUILD_DIR)
