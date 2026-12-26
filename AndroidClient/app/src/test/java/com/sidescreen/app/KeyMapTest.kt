package com.sidescreen.app

import android.view.KeyEvent
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class KeyMapTest {
    @Test fun mapsLetterA() = assertEquals(0, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_A))
    @Test fun mapsLetterZ() = assertEquals(6, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_Z))
    @Test fun mapsDigit0() = assertEquals(29, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_0))
    @Test fun mapsReturn() = assertEquals(36, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_ENTER))
    @Test fun mapsSpace() = assertEquals(49, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_SPACE))
    @Test fun mapsLeftShift() = assertEquals(56, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_SHIFT_LEFT))
    @Test fun mapsCommandFromMeta() = assertEquals(55, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_META_LEFT))
    @Test fun mapsLeftArrow() = assertEquals(123, KeyMap.toMacKeyCode(KeyEvent.KEYCODE_DPAD_LEFT))
    @Test fun unmappedVolumeReturnsNull() = assertNull(KeyMap.toMacKeyCode(KeyEvent.KEYCODE_VOLUME_UP))
    @Test fun unmappedBackReturnsNull() = assertNull(KeyMap.toMacKeyCode(KeyEvent.KEYCODE_BACK))
}
