package com.xocami.keepsift.core.scan

import android.app.Application
import android.app.Notification
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Looper
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.PigeonEventSink
import com.xocami.keepsift.core.ScanCancelled
import com.xocami.keepsift.core.ScanEvent
import com.xocami.keepsift.core.ScanMode
import com.xocami.keepsift.core.ScanProgress
import com.xocami.keepsift.core.ScanResult
import com.xocami.keepsift.core.ScanStage
import io.flutter.plugin.common.EventChannel
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.android.controller.ServiceController
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import java.time.Duration
import java.util.concurrent.Executor

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class ScanServiceTest {
    private val context = ApplicationProvider.getApplicationContext<Context>()
    private val result = ScanResult(groups = emptyList(), bytesReclaimable = 0, scannedCount = 0, skippedCount = 0)
    private val tasks = ArrayDeque<Runnable>()
    private val received = mutableListOf<ScanEvent>()

    private val scanner = Scanner(
        scan = { _, _, cancel, _ ->
            cancel.throwIfCanceled()
            result
        },
        stored = { null },
        foreground = object : ScanForeground {
            override fun start() = Unit
            override fun update(progress: ScanProgress) = Unit
            override fun stop() = Unit
        },
        worker = Executor { tasks += it },
    )

    @Before
    fun setUp() {
        Scanner.instance = scanner
        scanner.onListen(
            null,
            PigeonEventSink(
                object : EventChannel.EventSink {
                    override fun success(event: Any?) {
                        received += event as ScanEvent
                    }

                    override fun error(errorCode: String?, errorMessage: String?, errorDetails: Any?) = error("unexpected $errorCode")

                    override fun endOfStream() = error("unexpected end")
                },
            ),
        )
    }

    private val services = mutableListOf<ServiceController<ScanService>>()

    @After
    fun tearDown() {
        services.forEach { it.destroy() }
        Scanner.instance = null
    }

    private fun finishScan() {
        tasks.removeFirst().run()
        shadowOf(Looper.getMainLooper()).idle()
    }

    private fun service(action: String? = null) =
        Robolectric.buildService(ScanService::class.java, Intent(context, ScanService::class.java).setAction(action))
            .also { services += it }
            .create()
            .startCommand(0, 1)
            .get()

    private val Notification.title get() = extras.getCharSequence(Notification.EXTRA_TITLE).toString()
    private val Notification.text get() = extras.getCharSequence(Notification.EXTRA_TEXT)?.toString()

    @Test
    fun `N01 shows the stage and the count, with a determinate bar, Cancel, and a tap that opens S03`() {
        val notification = ScanNotification(context).build(ScanProgress(ScanMode.STANDARD, ScanStage.QUICK_HASH, 1240, 3860))

        assertEquals("Scanning photos", notification.title)
        assertEquals("Comparing content · 1,240 / 3,860", notification.text)
        assertEquals(3860, notification.extras.getInt(Notification.EXTRA_PROGRESS_MAX))
        assertEquals(1240, notification.extras.getInt(Notification.EXTRA_PROGRESS))
        assertFalse(notification.extras.getBoolean(Notification.EXTRA_PROGRESS_INDETERMINATE))
        assertEquals(ScanNotification.ACTION_OPEN_SCAN, shadowOf(notification.contentIntent).savedIntent.action)
        val cancel = notification.actions.single()
        assertEquals("Cancel", cancel.title)
        assertEquals(ScanService.ACTION_CANCEL, shadowOf(cancel.actionIntent).savedIntent.action)
    }

    @Test
    fun `without a total N01 shows the stage alone and an indeterminate bar`() {
        val notification = ScanNotification(context).build(ScanProgress(ScanMode.STANDARD, ScanStage.BURST, 0, 0))

        assertEquals("Finding burst shots", notification.text)
        assertTrue(notification.extras.getBoolean(Notification.EXTRA_PROGRESS_INDETERMINATE))
    }

    @Test
    @Config(qualifiers = "vi")
    fun `N01 follows the app language and its number format`() {
        val notification = ScanNotification(context).build(ScanProgress(ScanMode.STANDARD, ScanStage.QUICK_HASH, 1240, 3860))

        assertEquals("Đang quét ảnh", notification.title)
        assertEquals("So sánh nội dung · 1.240 / 3.860", notification.text)
    }

    @Test
    fun `updates reach the notification at most once a second, and the last one still shows`() {
        scanner.start(ScanMode.STANDARD)
        service()
        var clock = 10_000L
        val notification = ScanNotification(context, now = { clock })
        val manager = shadowOf(context.getSystemService(NotificationManager::class.java))
        notification.start()

        notification.update(ScanProgress(ScanMode.STANDARD, ScanStage.INDEXING, 1, 10))
        clock += 500
        notification.update(ScanProgress(ScanMode.STANDARD, ScanStage.INDEXING, 2, 10))
        notification.update(ScanProgress(ScanMode.STANDARD, ScanStage.INDEXING, 3, 10))
        assertEquals("Indexing your library · 1 / 10", manager.getNotification(ScanNotification.ID).text)

        clock += 500
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(500))
        assertEquals("Indexing your library · 3 / 10", manager.getNotification(ScanNotification.ID).text)
    }

    @Test
    fun `without the foreground service no N01 is posted`() {
        val notification = ScanNotification(context)
        notification.start()

        notification.update(ScanProgress(ScanMode.STANDARD, ScanStage.INDEXING, 1, 10))
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofSeconds(2))

        assertEquals(0, shadowOf(context.getSystemService(NotificationManager::class.java)).size())
    }

    @Test
    fun `the service goes foreground as dataSync and stays while the scan runs`() {
        scanner.start(ScanMode.STANDARD)

        val service = service()

        val shadow = shadowOf(service)
        assertEquals(ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC, service.foregroundServiceType)
        assertEquals("Scanning photos", shadow.lastForegroundNotification.title)
        assertFalse(shadow.isStoppedBySelf)
    }

    @Test
    fun `a service started after the scan ended goes foreground, then stops itself`() {
        val service = service()

        val shadow = shadowOf(service)
        assertEquals(ScanNotification.ID, shadow.lastForegroundNotificationId)
        assertTrue(shadow.isStoppedBySelf)
    }

    @Test
    fun `a scan that ends before the service goes foreground leaves the service to stop itself`() {
        val notification = ScanNotification(context)
        notification.start()

        notification.stop()

        assertNull(shadowOf(context as Application).nextStoppedService)
    }

    @Test
    fun `a scan that ends after the service went foreground stops the service`() {
        scanner.start(ScanMode.STANDARD)
        service()
        val notification = ScanNotification(context)
        notification.start()

        notification.stop()

        assertEquals(ScanService::class.java.name, shadowOf(context as Application).nextStoppedService.component?.className)
    }

    @Test
    fun `Cancel on N01 ends the scan with ScanCancelled`() {
        scanner.start(ScanMode.STANDARD)
        service()

        service(ScanService.ACTION_CANCEL)
        finishScan()

        assertTrue(received.single() is ScanCancelled)
    }

    @Test
    fun `when the dataSync time runs out the scan is cancelled and the service stops`() {
        scanner.start(ScanMode.STANDARD)
        val service = service()

        service.onTimeout(1, ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC)
        finishScan()

        assertTrue(shadowOf(service).isStoppedBySelf)
        assertTrue(received.single() is ScanCancelled)
    }
}
