// Lets a see-through Bloodtrail window show what's behind it on Windows. The UI library puts
// Windows' own backing behind a normal window, which hides the desktop and the game.
#include <stdint.h>

#ifdef _WIN32
#include <windows.h>
#include <dwmapi.h>

#ifndef DWMWA_SYSTEMBACKDROP_TYPE
#define DWMWA_SYSTEMBACKDROP_TYPE 38
#endif

static BOOL CALLBACK set_backing(HWND window, LPARAM backing) {
    wchar_t name[32];
    // The UI library's own windows, leaving file pickers alone.
    if (GetClassNameW(window, name, 32) && lstrcmpW(name, L"BloodUiWindowClass") == 0) {
        int now = -1, want = (int)backing;
        DwmGetWindowAttribute(window, DWMWA_SYSTEMBACKDROP_TYPE, &now, sizeof now);
        if (now != want) DwmSetWindowAttribute(window, DWMWA_SYSTEMBACKDROP_TYPE, &want, sizeof want);
    }
    return TRUE;
}

// Takes the backing away from this thread's windows.
uint64_t bloodtrail_clear_backing(void) {
    EnumThreadWindows(GetCurrentThreadId(), set_backing, 1 /* DWMSBT_NONE */);
    return 1;
}
#else
uint64_t bloodtrail_clear_backing(void) { return 0; }
#endif
