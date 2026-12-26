package com.sidescreen.app

import android.view.KeyEvent

/**
 * Maps Android [KeyEvent] key codes to macOS virtual key codes (Carbon kVK_* values).
 * Returns null for keys that must NOT be forwarded (navigation/system keys), so the
 * caller leaves them for the tablet UI. This is an allowlist — physical-keyboard keys only.
 * The macOS side applies its own keyboard layout to produce characters, so this is a
 * physical-key passthrough, not a character map.
 */
object KeyMap {
    private val MAP: Map<Int, Int> =
        mapOf(
            // Letters (macOS keycodes are NOT alphabetical)
            KeyEvent.KEYCODE_A to 0, KeyEvent.KEYCODE_B to 11, KeyEvent.KEYCODE_C to 8,
            KeyEvent.KEYCODE_D to 2, KeyEvent.KEYCODE_E to 14, KeyEvent.KEYCODE_F to 3,
            KeyEvent.KEYCODE_G to 5, KeyEvent.KEYCODE_H to 4, KeyEvent.KEYCODE_I to 34,
            KeyEvent.KEYCODE_J to 38, KeyEvent.KEYCODE_K to 40, KeyEvent.KEYCODE_L to 37,
            KeyEvent.KEYCODE_M to 46, KeyEvent.KEYCODE_N to 45, KeyEvent.KEYCODE_O to 31,
            KeyEvent.KEYCODE_P to 35, KeyEvent.KEYCODE_Q to 12, KeyEvent.KEYCODE_R to 15,
            KeyEvent.KEYCODE_S to 1, KeyEvent.KEYCODE_T to 17, KeyEvent.KEYCODE_U to 32,
            KeyEvent.KEYCODE_V to 9, KeyEvent.KEYCODE_W to 13, KeyEvent.KEYCODE_X to 7,
            KeyEvent.KEYCODE_Y to 16, KeyEvent.KEYCODE_Z to 6,
            // Digit row
            KeyEvent.KEYCODE_1 to 18, KeyEvent.KEYCODE_2 to 19, KeyEvent.KEYCODE_3 to 20,
            KeyEvent.KEYCODE_4 to 21, KeyEvent.KEYCODE_5 to 23, KeyEvent.KEYCODE_6 to 22,
            KeyEvent.KEYCODE_7 to 26, KeyEvent.KEYCODE_8 to 28, KeyEvent.KEYCODE_9 to 25,
            KeyEvent.KEYCODE_0 to 29,
            // Punctuation
            KeyEvent.KEYCODE_GRAVE to 50, KeyEvent.KEYCODE_MINUS to 27, KeyEvent.KEYCODE_EQUALS to 24,
            KeyEvent.KEYCODE_LEFT_BRACKET to 33, KeyEvent.KEYCODE_RIGHT_BRACKET to 30,
            KeyEvent.KEYCODE_BACKSLASH to 42, KeyEvent.KEYCODE_SEMICOLON to 41,
            KeyEvent.KEYCODE_APOSTROPHE to 39, KeyEvent.KEYCODE_COMMA to 43,
            KeyEvent.KEYCODE_PERIOD to 47, KeyEvent.KEYCODE_SLASH to 44,
            // Whitespace / editing
            KeyEvent.KEYCODE_ENTER to 36, KeyEvent.KEYCODE_TAB to 48, KeyEvent.KEYCODE_SPACE to 49,
            KeyEvent.KEYCODE_DEL to 51, KeyEvent.KEYCODE_ESCAPE to 53,
            KeyEvent.KEYCODE_FORWARD_DEL to 117,
            // Navigation (arrows + block) — these are cursor keys, safe to forward
            KeyEvent.KEYCODE_DPAD_LEFT to 123, KeyEvent.KEYCODE_DPAD_RIGHT to 124,
            KeyEvent.KEYCODE_DPAD_DOWN to 125, KeyEvent.KEYCODE_DPAD_UP to 126,
            KeyEvent.KEYCODE_MOVE_HOME to 115, KeyEvent.KEYCODE_MOVE_END to 119,
            KeyEvent.KEYCODE_PAGE_UP to 116, KeyEvent.KEYCODE_PAGE_DOWN to 121,
            // Modifiers
            KeyEvent.KEYCODE_SHIFT_LEFT to 56, KeyEvent.KEYCODE_SHIFT_RIGHT to 60,
            KeyEvent.KEYCODE_ALT_LEFT to 58, KeyEvent.KEYCODE_ALT_RIGHT to 61,
            KeyEvent.KEYCODE_CTRL_LEFT to 59, KeyEvent.KEYCODE_CTRL_RIGHT to 62,
            KeyEvent.KEYCODE_META_LEFT to 55, KeyEvent.KEYCODE_META_RIGHT to 55,
            KeyEvent.KEYCODE_CAPS_LOCK to 57,
            // Function row
            KeyEvent.KEYCODE_F1 to 122, KeyEvent.KEYCODE_F2 to 120, KeyEvent.KEYCODE_F3 to 99,
            KeyEvent.KEYCODE_F4 to 118, KeyEvent.KEYCODE_F5 to 96, KeyEvent.KEYCODE_F6 to 97,
            KeyEvent.KEYCODE_F7 to 98, KeyEvent.KEYCODE_F8 to 100, KeyEvent.KEYCODE_F9 to 101,
            KeyEvent.KEYCODE_F10 to 109, KeyEvent.KEYCODE_F11 to 103, KeyEvent.KEYCODE_F12 to 111,
        )

    /** macOS virtual keycode for [androidKeyCode], or null if it must not be forwarded. */
    fun toMacKeyCode(androidKeyCode: Int): Int? = MAP[androidKeyCode]
}
