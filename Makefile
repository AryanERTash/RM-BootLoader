# Makefile for Real Mode Bootloader
# Targets: all, clean, run, debug

# Variables
BOOTLOADER = bootloader.bin
SOURCE = bootloader.asm
QEMU = qemu-system-x86_64

# Default target
all: $(BOOTLOADER)

# Build the bootloader binary
$(BOOTLOADER): $(SOURCE)
	@echo "Building bootloader..."
	nasm -f bin -o $(BOOTLOADER) $(SOURCE)
	@echo "Bootloader built successfully!"

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(BOOTLOADER)
	@echo "Clean complete!"

# Run the bootloader in QEMU
run: $(BOOTLOADER)
	@echo "Starting QEMU..."
	$(QEMU) -fda $(BOOTLOADER) -display gtk -m 16

# Run QEMU in console mode (no GUI)
run-console: $(BOOTLOADER)
	@echo "Starting QEMU in console mode..."
	$(QEMU) -fda $(BOOTLOADER) -nographic -m 16

# Run QEMU with debug output
debug: $(BOOTLOADER)
	@echo "Starting QEMU with debug output..."
	$(QEMU) -fda $(BOOTLOADER) -display gtk -m 16 -d int -D qemu.log

# Check if QEMU is installed
check-qemu:
	@which $(QEMU) > /dev/null || (echo "QEMU not found. Please install qemu-system-x86_64"; exit 1)
	@echo "QEMU found: $(shell which $(QEMU))"

# Show help
help:
	@echo "Available targets:"
	@echo "  all          - Build the bootloader (default)"
	@echo "  clean        - Remove build artifacts"
	@echo "  run          - Run bootloader in QEMU with GUI"
	@echo "  run-console  - Run bootloader in QEMU console mode"
	@echo "  debug        - Run QEMU with debug output"
	@echo "  check-qemu   - Check if QEMU is installed"
	@echo "  help         - Show this help message"

# Phony targets
.PHONY: all clean run run-console debug check-qemu help
