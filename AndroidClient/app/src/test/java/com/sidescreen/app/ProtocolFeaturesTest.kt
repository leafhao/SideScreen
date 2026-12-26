package com.sidescreen.app

import org.junit.Assert.assertEquals
import org.junit.Test

class ProtocolFeaturesTest {
    @Test
    fun panelMatchesMacFixture() {
        assertEquals(
            listOf(239, 128, 139, 142, 136, 128, 135, 143, 128),
            ProtocolFeatures.panel(3048, 2032).map { it.toInt() and 255 },
        )
    }

    @Test
    fun highByteReplyIsUnsignedAndIgnoresOtherFeatures() {
        val packet = byteArrayOf(-15, -1)
        assertEquals(ProtocolFeatures.REPLY, packet[0].toInt() and 255)
        assertEquals(14, packet[1].toInt() and ProtocolFeatures.SUPPORTED)
    }
}
