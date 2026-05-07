package com.quickplus.quickplus

import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log

/**
 * Quick+ PhishGuard — Notification Listener Service
 *
 * Reads notifications from messaging apps and runs phishing analysis.
 * Shows a SYSTEM OVERLAY alert on top of any app when phishing is detected.
 */
class PhishGuardNotificationListener : NotificationListenerService() {

    companion object {
        private const val TAG = "PhishGuardNLS"

        // Apps to monitor for phishing
        private val MONITORED_APPS = setOf(
            "com.whatsapp",
            "com.whatsapp.w4b",
            "org.telegram.messenger",
            "com.facebook.orca",
            "com.facebook.katana",
            "com.instagram.android",
            "com.google.android.apps.messaging",
            "com.samsung.android.messaging",
            "com.android.mms",
            "com.twitter.android",
            "com.snapchat.android",
            "com.linkedin.android",
            "com.viber.voip",
            "com.google.android.gm",
            "com.microsoft.office.outlook",
        )

        // Phishing keywords — HIGH risk
        private val HIGH_RISK = listOf(
            "verify your account", "click here immediately",
            "account will be suspended", "confirm your identity",
            "update your payment", "credit card", "bank details",
            "security alert", "unauthorized", "won a prize",
            "claim your reward", "lottery", "transfer funds",
            "social security", "password reset"
        )

        // India-specific scam patterns
        private val INDIA_SCAMS = listOf(
            "kyc update", "pan card", "aadhaar", "paytm",
            "google pay", "phonepe", "sbi", "hdfc", "icici",
            "income tax", "otp", "upi"
        )

        // Urgency language
        private val URGENCY = listOf(
            "immediately", "urgent", "within 24 hours",
            "act now", "last chance", "hurry", "asap"
        )

        var instance: PhishGuardNotificationListener? = null
            private set

        // Callback to Flutter (for in-app alerts)
        var onNotificationReceived: ((String, String, String) -> Unit)? = null
    }

    private var overlay: PhishGuardOverlay? = null

    override fun onCreate() {
        super.onCreate()
        instance = this
        overlay = PhishGuardOverlay(this)
        Log.d(TAG, "PhishGuard Notification Listener started")
    }

    override fun onDestroy() {
        overlay?.dismiss()
        instance = null
        super.onDestroy()
        Log.d(TAG, "PhishGuard Notification Listener stopped")
    }

    override fun onNotificationPosted(sbn: StatusBarNotification?) {
        sbn ?: return

        val packageName = sbn.packageName ?: return
        if (packageName !in MONITORED_APPS) return

        val notification = sbn.notification ?: return
        val extras = notification.extras ?: return

        val title = extras.getCharSequence("android.title")?.toString() ?: ""
        val text = extras.getCharSequence("android.text")?.toString() ?: ""
        val bigText = extras.getCharSequence("android.bigText")?.toString() ?: ""

        val content = when {
            bigText.length > text.length -> bigText
            text.isNotEmpty() -> text
            else -> return
        }

        // Skip short messages
        if (content.length < 15) return

        val appName = getAppName(packageName)

        // ── Run phishing analysis ──
        val result = analyzeContent(content)

        if (result != null) {
            Log.d(TAG, "⚠️ $appName: ${result.verdict} (${result.confidence}%) — ${content.take(50)}")

            // Show system overlay (works even when app is in background!)
            overlay?.showAlert(
                appName = appName,
                verdict = result.verdict,
                confidence = result.confidence,
                content = content,
                indicators = result.indicators
            )

            // Also notify Flutter if app is in foreground
            onNotificationReceived?.invoke(appName, content, packageName)
        }
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification?) { }

    /**
     * Analyze text for phishing patterns — returns null if safe
     */
    private fun analyzeContent(content: String): AnalysisResult? {
        val lower = content.lowercase()
        var score = 0
        val indicators = mutableListOf<String>()

        // High risk keywords
        for (kw in HIGH_RISK) {
            if (lower.contains(kw)) {
                score += 3
                indicators.add("Contains: \"$kw\"")
            }
        }

        // India-specific scams
        for (p in INDIA_SCAMS) {
            if (lower.contains(p)) {
                score += 2
                indicators.add("India scam: \"$p\"")
            }
        }

        // Urgency
        for (u in URGENCY) {
            if (lower.contains(u)) {
                score += 1
                indicators.add("Urgency: \"$u\"")
            }
        }

        // Suspicious URLs
        if (Regex("https?://\\d+\\.\\d+\\.\\d+\\.\\d+").containsMatchIn(lower)) {
            score += 3
            indicators.add("URL uses raw IP address")
        }
        if (lower.contains("bit.ly/") || lower.contains("tinyurl.") || lower.contains("short.link/")) {
            score += 2
            indicators.add("Shortened URL detected")
        }

        // Personal info requests
        val personalInfo = listOf("password", "pin number", "cvv", "card number")
        for (p in personalInfo) {
            if (lower.contains(p)) {
                score += 3
                indicators.add("Asks for: \"$p\"")
            }
        }

        // Only alert if suspicious or phishing
        if (score < 3) return null

        val verdict = if (score >= 6) "PHISHING" else "SUSPICIOUS"
        val confidence = ((score.toFloat() / (score + 2)) * 100).toInt().coerceIn(50, 95)

        return AnalysisResult(verdict, confidence, indicators.take(5))
    }

    private fun getAppName(packageName: String): String {
        return when (packageName) {
            "com.whatsapp" -> "WhatsApp"
            "com.whatsapp.w4b" -> "WhatsApp Business"
            "org.telegram.messenger" -> "Telegram"
            "com.facebook.orca" -> "Messenger"
            "com.facebook.katana" -> "Facebook"
            "com.instagram.android" -> "Instagram"
            "com.google.android.apps.messaging" -> "Messages"
            "com.samsung.android.messaging" -> "Messages"
            "com.android.mms" -> "SMS"
            "com.twitter.android" -> "X (Twitter)"
            "com.snapchat.android" -> "Snapchat"
            "com.linkedin.android" -> "LinkedIn"
            "com.viber.voip" -> "Viber"
            "com.google.android.gm" -> "Gmail"
            "com.microsoft.office.outlook" -> "Outlook"
            else -> packageName.substringAfterLast(".")
        }
    }

    data class AnalysisResult(
        val verdict: String,
        val confidence: Int,
        val indicators: List<String>
    )
}
