#ifndef SP_PC_CONSOLE_HOTKEYS_H
#define SP_PC_CONSOLE_HOTKEYS_H

/* Portable virtual-key selection logic for the Win32 presentation adapter.
 * Values mirror Win32 VK_TAB, VK_F1 and the ASCII/Win32 letter C key.
 * Keeping this pure allows regression tests without a Windows build host. */
static inline int sp_console_hotkey_match(unsigned int key, int control, int shift)
{
    return key == 0x09u || key == 0x70u ||
           (key == 0x43u && control && shift);
}

#endif /* SP_PC_CONSOLE_HOTKEYS_H */
