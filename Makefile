# Makefile for hello kernel module with debugging support
ifneq ($(KERNELRELEASE),)
	# Enable debugging symbols
	ccflags-y := -g -DDEBUG

	obj-m := hello.o
else
	KDIR ?= $(HOME)/repos/linux-stable

all:
	$(MAKE) -C $(KDIR) M=$(PWD) ARCH=arm \
		CROSS_COMPILE="$(CROSS_COMPILE)" modules

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) ARCH=arm \
		CROSS_COMPILE="$(CROSS_COMPILE)" clean

check:
	$(KDIR)/scripts/checkpatch.pl -f hello.c

# Decode kernel oops using addr2line
decode:
	@echo "Usage: make decode ADDR=<address>"
	@echo "Example: make decode ADDR=0xbf000abc"
	arm-eabi-addr2line -e hello.o $(ADDR)

# Show section addresses
sections:
	arm-eabi-objdump -h hello.o

# Show disassembly
disasm:
	arm-eabi-objdump -d hello.o > hello.disasm
	@echo "Disassembly saved to hello.disasm"

endif

.PHONY: all clean check decode sections disasm
