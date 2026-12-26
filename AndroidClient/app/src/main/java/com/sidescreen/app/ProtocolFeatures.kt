package com.sidescreen.app

object ProtocolFeatures {
    const val HELLO = 240
    const val REPLY = 241
    const val KEYBOARD = 2
    const val GESTURES = 4
    const val PEN = 8
    const val SUPPORTED = KEYBOARD or GESTURES or PEN
}
