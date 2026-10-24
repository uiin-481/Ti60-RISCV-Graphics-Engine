#include "console_hotkeys.h"

/* Return a failing line number so checks execute in Debug AND Release,
 * including when NDEBUG disables standard assert(). */
#define CHECK(expr) do { if (!(expr)) return __LINE__; } while (0)

int main(void)
{
    /* Both single-key shortcuts work regardless of modifier state. */
    CHECK(sp_console_hotkey_match(0x09u, 0, 0)); /* TAB */
    CHECK(sp_console_hotkey_match(0x70u, 0, 0)); /* F1 */
    CHECK(sp_console_hotkey_match(0x09u, 1, 1));
    /* Ctrl+Shift+C only: plain letters must not affect gameplay. */
    CHECK(sp_console_hotkey_match((unsigned)'C', 1, 1));
    CHECK(!sp_console_hotkey_match((unsigned)'C', 0, 1));
    CHECK(!sp_console_hotkey_match((unsigned)'C', 1, 0));
    CHECK(!sp_console_hotkey_match((unsigned)'C', 0, 0));
    CHECK(!sp_console_hotkey_match((unsigned)'W', 0, 0));
    CHECK(!sp_console_hotkey_match(0x20u, 0, 0)); /* SPACE */
    CHECK(!sp_console_hotkey_match(0x0Du, 0, 0)); /* ENTER */
    CHECK(!sp_console_hotkey_match(0x1Bu, 0, 0)); /* ESC */
    return 0;
}
