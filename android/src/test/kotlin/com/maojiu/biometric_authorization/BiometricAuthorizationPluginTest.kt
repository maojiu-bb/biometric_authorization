package com.maojiu.biometric_authorization

import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.junit.Test
import org.mockito.Mockito

internal class BiometricAuthorizationPluginTest {
    @Test
    fun authenticateWithoutActivityReturnsAnError() {
        val plugin = BiometricAuthorizationPlugin()
        val result = Mockito.mock(MethodChannel.Result::class.java)

        plugin.onMethodCall(MethodCall("authenticate", null), result)

        Mockito.verify(result).error("ACTIVITY_NOT_AVAILABLE", "Activity is not available", null)
        Mockito.verifyNoMoreInteractions(result)
    }
}
