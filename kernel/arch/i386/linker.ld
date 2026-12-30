ENTRY(_start)

SECTIONS
{
	. = 0x10000;

    .text :
	{
		*(.text)
        /* maybe this should be put somewhere else but I think its fine for now */
        *(.multiboot)
	}

    .rodata :
    {
        *(.rodata)
    }

    /* I think we need this to separate read only stuff */
    . = ALIGN(4k);

	.data :
	{
		*(.data)
	}

	.bss :
	{
		*(COMMON)
		*(.bss)
	}
}