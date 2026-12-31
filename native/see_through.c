// Lets a see-through Bloodtrail window show what's behind it on Windows. The UI library puts
// Windows' own backing behind a normal window, which hides the desktop and the game.
#include <stdint.h>

#ifdef _WIN32
#include <windows.h>
#include <dwmapi.h>

#ifndef DWMWA_SYSTEMBACKDROP_TYPE
#define DWMWA_SYSTEMBACKDROP_TYPE 38
#endif

// The blur Windows' own taskbar uses. It isn't documented, so it may be missing.
typedef struct { int state, flags; unsigned color; int animation; } Accent;
typedef struct { int what; void *data; size_t size; } Composition;
typedef BOOL(WINAPI *SetComposition)(HWND, Composition *);

static void blur(HWND window) {
    if (GetPropW(window, L"BloodtrailBlur")) return;
    wchar_t want[4] = L"";
    GetEnvironmentVariableW(L"BLOODTRAIL_BLUR", want, 4);
    int state = want[0] == L'3' ? 3 : want[0] == L'4' ? 4 : 0;
    if (!state) return;
    SetComposition set = (SetComposition)(void *)GetProcAddress(GetModuleHandleW(L"user32.dll"), "SetWindowCompositionAttribute");
    Accent accent = { state, 0, 0x01000000, 0 };
    Composition c = { 19 /* WCA_ACCENT_POLICY */, &accent, sizeof accent };
    if (set && set(window, &c)) SetPropW(window, L"BloodtrailBlur", (HANDLE)1);
}

static BOOL CALLBACK set_backing(HWND window, LPARAM backing) {
    wchar_t name[32];
    // The UI library's own windows, leaving file pickers alone.
    if (GetClassNameW(window, name, 32) && lstrcmpW(name, L"BloodUiWindowClass") == 0) {
        int now = -1, want = (int)backing;
        DwmGetWindowAttribute(window, DWMWA_SYSTEMBACKDROP_TYPE, &now, sizeof now);
        if (now != want) DwmSetWindowAttribute(window, DWMWA_SYSTEMBACKDROP_TYPE, &want, sizeof want);
        blur(window);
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
