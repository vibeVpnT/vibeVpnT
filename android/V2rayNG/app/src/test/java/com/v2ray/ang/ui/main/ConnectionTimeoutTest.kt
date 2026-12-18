package com.v2ray.ang.ui.main

import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test

class ConnectionTimeoutTest {

    @Test
    fun timeoutLikeErrorsAreTimeouts() {
        assertTrue(MainViewModel.isTimeout(""))
        assertTrue(MainViewModel.isTimeout("timeout"))
        assertTrue(MainViewModel.isTimeout("Get \"https://x\": context deadline exceeded"))
        assertTrue(MainViewModel.isTimeout("dial tcp: i/o Timeout"))
        assertTrue(MainViewModel.isTimeout("connection timed out"))
    }

    @Test
    fun otherErrorsAreNotTimeouts() {
        assertFalse(MainViewModel.isTimeout("connection refused"))
        assertFalse(MainViewModel.isTimeout("tls: handshake failure"))
    }
}
