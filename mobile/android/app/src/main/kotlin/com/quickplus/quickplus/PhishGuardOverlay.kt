package com.quickplus.quickplus

import android.annotation.SuppressLint
import android.content.Context
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView

/**
 * PhishGuard Overlay — shows phishing alert popup on top of ALL apps
 * Uses SYSTEM_ALERT_WINDOW permission to draw over other apps
 */
class PhishGuardOverlay(private val context: Context) {

    companion object {
        private const val TAG = "PhishGuardOverlay"
        private const val AUTO_DISMISS_MS = 12000L // 12 seconds
    }

    private val windowManager = context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
    private var overlayView: View? = null
    private val handler = Handler(Looper.getMainLooper())

    /**
     * Show a phishing alert overlay on top of everything
     */
    @SuppressLint("InflateParams")
    fun showAlert(appName: String, verdict: String, confidence: Int, content: String, indicators: List<String>) {
        // Dismiss existing overlay first
        dismiss()

        handler.post {
            try {
                val view = createAlertView(appName, verdict, confidence, content, indicators)

                val params = WindowManager.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.WRAP_CONTENT,
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
                        WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                    else
                        @Suppress("DEPRECATION")
                        WindowManager.LayoutParams.TYPE_SYSTEM_ALERT,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                            WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED,
                    PixelFormat.TRANSLUCENT
                )

                params.gravity = Gravity.TOP or Gravity.CENTER_HORIZONTAL
                params.y = 100 // offset from top

                windowManager.addView(view, params)
                overlayView = view

                // Auto-dismiss after 12 seconds
                handler.postDelayed({ dismiss() }, AUTO_DISMISS_MS)

                Log.d(TAG, "Overlay shown for $appName: $verdict ($confidence%)")
            } catch (e: Exception) {
                Log.e(TAG, "Failed to show overlay: ${e.message}")
            }
        }
    }

    /**
     * Dismiss the overlay
     */
    fun dismiss() {
        handler.post {
            try {
                overlayView?.let {
                    windowManager.removeView(it)
                    overlayView = null
                }
            } catch (_: Exception) {}
        }
    }

    /**
     * Build the alert view programmatically (no XML layout needed)
     */
    @SuppressLint("SetTextI18n")
    private fun createAlertView(
        appName: String,
        verdict: String,
        confidence: Int,
        content: String,
        indicators: List<String>
    ): View {
        val isPhishing = verdict == "PHISHING"
        
        // Define Theme Colors based on Phishing vs Warning (Red/Yellow Theme)
        val primaryColor = if (isPhishing) 0xFFDC2626.toInt() else 0xFFD97706.toInt() // Darker Red / Darker Yellow
        val headerBgColor = if (isPhishing) 0xFFFEE2E2.toInt() else 0xFFFEF3C7.toInt() // Red 100 / Amber 100
        val lightBgColor = if (isPhishing) 0xFFFEF2F2.toInt() else 0xFFFFFBEB.toInt() // Red 50 / Amber 50
        val borderColor = if (isPhishing) 0xFFFCA5A5.toInt() else 0xFFFCD34D.toInt()   // Red 300 / Amber 300
        val textColor = 0xFF1E293B.toInt() // Slate 800
        val mutedTextColor = 0xFF64748B.toInt() // Slate 500

        // ── Root container ──
        val root = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(android.graphics.Color.TRANSPARENT)
            
            // Layout params with horizontal margins
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                setMargins(40, 0, 40, 0)
            }
        }

        // Inner Card to handle shadows, rounded corners, and borders
        val card = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            elevation = 32f
            
            background = android.graphics.drawable.GradientDrawable().apply {
                setColor(lightBgColor)
                cornerRadius = 48f
                setStroke(4, borderColor)
            }
            
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        }

        // ── Header (Icon + Title + Close X) ──
        val header = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(48, 48, 48, 32)
            
            background = android.graphics.drawable.GradientDrawable().apply {
                setColor(headerBgColor)
                cornerRadii = floatArrayOf(48f, 48f, 48f, 48f, 0f, 0f, 0f, 0f)
            }
        }
        
        // Shield icon
        val iconView = ImageView(context).apply {
            setImageResource(android.R.drawable.ic_dialog_alert)
            setColorFilter(primaryColor)
            layoutParams = LinearLayout.LayoutParams(64, 64)
        }
        header.addView(iconView)
        
        // Title Column
        val titleCol = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(32, 0, 0, 0)
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        
        val titleText = TextView(context).apply {
            text = if (isPhishing) "Phishing Alert!" else "Warning!"
            setTextColor(primaryColor)
            textSize = 18f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
        }
        titleCol.addView(titleText)
        
        val sourceText = TextView(context).apply {
            text = "Detected in $appName"
            setTextColor(mutedTextColor)
            textSize = 12f
        }
        titleCol.addView(sourceText)
        
        header.addView(titleCol)
        
        // Close Button (X)
        val closeBtn = TextView(context).apply {
            text = "✕"
            textSize = 24f
            setTextColor(mutedTextColor)
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setPadding(16, 0, 0, 0)
            setOnClickListener { dismiss() }
        }
        header.addView(closeBtn)
        
        card.addView(header)

        // ── Body ──
        val body = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(48, 32, 48, 32)
        }

        // Confidence row
        val confRow = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        
        val confText = TextView(context).apply {
            text = "$confidence%"
            setTextColor(primaryColor)
            textSize = 32f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setPadding(0, 0, 32, 0)
        }
        confRow.addView(confText)
        
        val confBarCol = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        
        val confLabel = TextView(context).apply {
            text = "Threat Level"
            setTextColor(primaryColor)
            textSize = 12f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
        }
        confBarCol.addView(confLabel)
        
        val progressBar = ProgressBar(context, null, android.R.attr.progressBarStyleHorizontal).apply {
            max = 100
            progress = confidence
            progressDrawable.setColorFilter(primaryColor, android.graphics.PorterDuff.Mode.SRC_IN)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 16
            ).apply { topMargin = 8 }
        }
        confBarCol.addView(progressBar)
        
        confRow.addView(confBarCol)
        body.addView(confRow)

        // Content preview
        val previewBox = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(32, 24, 32, 24)
            background = android.graphics.drawable.GradientDrawable().apply {
                setColor(0xFFFFFFFF.toInt())
                cornerRadius = 24f
                setStroke(2, 0xFFE2E8F0.toInt()) // Slate 200
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { topMargin = 32 }
        }
        
        val previewText = TextView(context).apply {
            text = if (content.length > 100) content.substring(0, 100) + "..." else content
            setTextColor(textColor)
            textSize = 13f
            maxLines = 3
        }
        previewBox.addView(previewText)
        body.addView(previewBox)

        // Indicators
        if (indicators.isNotEmpty()) {
            val indContainer = LinearLayout(context).apply {
                orientation = LinearLayout.VERTICAL
                layoutParams = LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply { topMargin = 24 }
            }
            
            indicators.take(2).forEach { indicator ->
                val indRow = LinearLayout(context).apply {
                    orientation = LinearLayout.HORIZONTAL
                    gravity = Gravity.CENTER_VERTICAL
                    setPadding(0, 8, 0, 8)
                }
                
                val dot = TextView(context).apply {
                    text = "●"
                    setTextColor(primaryColor)
                    textSize = 10f
                    setPadding(0, 0, 16, 0)
                }
                indRow.addView(dot)
                
                val indText = TextView(context).apply {
                    text = indicator
                    setTextColor(mutedTextColor)
                    textSize = 12f
                    maxLines = 1
                }
                indRow.addView(indText)
                indContainer.addView(indRow)
            }
            body.addView(indContainer)
        }

        card.addView(body)

        // ── Footer (CTA Button) ──
        val footer = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(48, 16, 48, 48)
        }

        val ctaBtn = TextView(context).apply {
            text = "VIEW FULL ANALYSIS"
            setTextColor(0xFFFFFFFF.toInt())
            textSize = 14f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            gravity = Gravity.CENTER
            setPadding(0, 32, 0, 32)
            
            background = android.graphics.drawable.GradientDrawable().apply {
                setColor(primaryColor)
                cornerRadius = 24f
            }
            
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            
            setOnClickListener {
                dismiss()
                val intent = context.packageManager.getLaunchIntentForPackage(context.packageName)
                intent?.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
                context.startActivity(intent)
            }
        }
        footer.addView(ctaBtn)

        card.addView(footer)
        root.addView(card)

        return root
    }
}
