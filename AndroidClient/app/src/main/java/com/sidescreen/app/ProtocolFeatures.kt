package com.sidescreen.app

object ProtocolFeatures {
    // High-bit nibbles are harmless unknown bytes to an unmodified host.
    fun panel(width: Int, height: Int): ByteArray {
        val value = (width shl 16) or height
        return byteArrayOf(239.toByte()) + ByteArray(8) { i ->
            (128 or ((value ushr (28 - i * 4)) and 15)).toByte()
        }
    }

    const val HELLO = 240
    const val REPLY = 241
    const val KEYBOARD = 2
    const val GESTURES = 4
    const val PEN = 8
    const val SUPPORTED = KEYBOARD or GESTURES or PEN
}
