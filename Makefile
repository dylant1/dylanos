ARCH_DIR = kernel/arch/i386
ISO_DIR  = iso

CC = i686-elf-gcc
AS = i686-elf-as

CFLAGS  = -std=gnu99 -ffreestanding -O2 -Wall -Wextra
LDFLAGS = -ffreestanding -O2 -nostdlib

ASM_SRCS := $(wildcard $(ARCH_DIR)/*.asm)
C_SRCS   := $(wildcard $(ARCH_DIR)/*.c)

OBJS := $(ASM_SRCS:.asm=.o) $(C_SRCS:.c=.o)

KERNEL_BIN = $(ISO_DIR)/boot/dylanos
ISO_IMAGE  = dylanos.iso

.PHONY: all clean

all: $(ISO_IMAGE)

$(ISO_IMAGE): $(KERNEL_BIN)
	grub-mkrescue -o $@ $(ISO_DIR)

$(KERNEL_BIN): $(OBJS) $(ARCH_DIR)/linker.ld
	mkdir -p $(ISO_DIR)/boot
	$(CC) -T $(ARCH_DIR)/linker.ld -o $@ $(LDFLAGS) $(OBJS) -lgcc

%.o: %.c
	$(CC) -c $< -o $@ $(CFLAGS)

%.o: %.asm
	$(AS) $< -o $@

clean:
	rm -f $(OBJS) $(KERNEL_BIN) $(ISO_IMAGE)
