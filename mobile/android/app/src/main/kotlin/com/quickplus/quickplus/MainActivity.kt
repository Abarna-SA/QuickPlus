package com.quickplus.quickplus

import android.content.ComponentName
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

/**
 * MainActivity — bridges Android native services with Flutter
 * Handles:
 * - Notification listener permission
 * - System overlay (draw over apps) permission
 * - Event streaming from NotificationListenerService → Flutter
 */
class MainActivity : FlutterActivity() {

    private val METHOD_CHANNEL = "com.quickplus/notification_listener"
    private val EVENT_CHANNEL = "com.quickplus/notification_events"
    private var eventSink: EventChannel.EventSink? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // ── Method Channel: control permissions and services ──
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, METHOD_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isPermissionGranted" -> {
                    result.success(isNotificationListenerEnabled())
                }
                "requestPermission" -> {
                    openNotificationListenerSettings()
                    result.success(true)
                }
                "isOverlayPermissionGranted" -> {
                    result.success(isOverlayPermissionGranted())
                }
                "requestOverlayPermission" -> {
                    requestOverlayPermission()
                    result.success(true)
                }
                "isServiceRunning" -> {
                    result.success(PhishGuardNotificationListener.instance != null)
                }
                else -> result.notImplemented()
            }
        }

        // ── Event Channel: stream notifications to Flutter (for in-app use) ──
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                    PhishGuardNotificationListener.onNotificationReceived = { appName, content, packageName ->
                        runOnUiThread {
                            eventSink?.success(mapOf(
                                "appName" to appName,
                                "content" to content,
                                "packageName" to packageName,
                                "timestamp" to System.currentTimeMillis()
                            ))
                        }
                    }
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                    PhishGuardNotificationListener.onNotificationReceived = null
                }
            }
        )
    }

    /**
     * Check if notification listener permission is granted
     */
    private fun isNotificationListenerEnabled(): Boolean {
        val cn = ComponentName(this, PhishGuardNotificationListener::class.java)
        val flat = Settings.Secure.getString(contentResolver, "enabled_notification_listeners")
        return flat != null && flat.contains(cn.flattenToString())
    }

    /**
     * Open notification listener settings
     */
    private fun openNotificationListenerSettings() {
        startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
    }

    /**
     * Check if "draw over other apps" permission is granted
     */
    private fun isOverlayPermissionGranted(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            Settings.canDrawOverlays(this)
        } else {
            true
        }
    }

    /**
     * Request "draw over other apps" permission
     */
    private fun requestOverlayPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M && !Settings.canDrawOverlays(this)) {
            val intent = Intent(
                Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                Uri.parse("package:$packageName")
            )
            startActivity(intent)
        }
    }
}
