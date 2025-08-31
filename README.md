# Simple Bootloader

A tiny bootloader that runs in real mode and shows some text on screen. Perfect for learning how computers start up!

## What It Does

This bootloader:
- Shows a welcome message
- Asks you to press a key
- Confirms when you do
- Then just sits there (that's normal!)

## Quick Start

### Install Tools
```bash
# Get the assembler
sudo apt install nasm

# Get the emulator
sudo apt install qemu-system-x86
```

### Build & Run
```bash
# Make the bootloader
make

# Run it in QEMU
make run

# Or run without GUI
make run-console
```

## Commands

- `make` - Build the bootloader
- `make run` - Run with GUI
- `make run-console` - Run in terminal
- `make clean` - Remove built files
- `make help` - Show all options

## How It Works

The bootloader is just 512 bytes of assembly code that:
1. Sets up the screen
2. Prints some text
3. Waits for your input
4. Shows a success message
5. Stops (this is expected!)

## Files

- `bootloader.asm` - The source code
- `bootloader.bin` - The compiled version
- `Makefile` - Build automation
- `README.md` - This file

## Customize

Want to change the messages? Just edit the strings in `bootloader.asm`. Want to add features? Put new code before the halt section.

## Troubleshooting

- **"nasm not found"** → Install with `sudo apt install nasm`
- **"qemu not found"** → Install with `sudo apt install qemu-system-x86`
- **QEMU crashes** → Try `make run-console` instead

That's it! Simple, right?
