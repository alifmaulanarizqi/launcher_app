package com.example.launcher

import android.content.Context
import android.view.View
import android.widget.LinearLayout
import android.widget.TextView
import android.graphics.Color
import android.graphics.Typeface
import android.view.Gravity
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Daftarkan PlatformView untuk embed Kotlin app
        flutterEngine.platformViewsController.registry.registerViewFactory(
            "kotlin-app-view",
            KotlinAppViewFactory(this)
        )
    }
}

// Factory untuk membuat PlatformView
class KotlinAppViewFactory(private val context: Context) :
    PlatformViewFactory(StandardMessageCodec.INSTANCE) {

    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        return KotlinAppPlatformView(context)
    }
}

// PlatformView yang me-render UI Kotlin
class KotlinAppPlatformView(context: Context) : PlatformView {

    // Ini adalah View dari Kotlin app
    // Ganti dengan import actual dari kotlin_app module ketika sudah diintegrasikan
    private val rootView: View = buildKotlinAppView(context)

    override fun getView(): View = rootView
    override fun dispose() {}

    private fun buildKotlinAppView(context: Context): View {
        // Temporary: render UI langsung di sini untuk testing
        // Nanti diganti dengan: import dari kotlin_app module
        val container = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundColor(Color.parseColor("#1A1A2E"))
            setPadding(64, 64, 64, 64)
        }

        val icon = TextView(context).apply {
            text = "🤖"
            textSize = 52f
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, 24)
        }

        val title = TextView(context).apply {
            text = "Kotlin App"
            setTextColor(Color.WHITE)
            textSize = 26f
            setTypeface(null, Typeface.BOLD)
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, 8)
        }

        val subtitle = TextView(context).apply {
            text = "Native Android · Kotlin"
            setTextColor(Color.parseColor("#A0A0B0"))
            textSize = 14f
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, 40)
        }

        val statusCard = buildCard(context, "Status", listOf("✓  App berjalan normal"))
        val infoCard = buildCard(
            context, "Info", listOf(
                "Platform   ·   Android Native",
                "Language  ·   Kotlin",
                "Embedded  ·   via PlatformView"
            )
        )

        container.addView(icon)
        container.addView(title)
        container.addView(subtitle)
        container.addView(statusCard)

        val space = View(context).apply {
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 12
            )
        }
        container.addView(space)
        container.addView(infoCard)

        return container
    }

    private fun buildCard(context: Context, label: String, items: List<String>): LinearLayout {
        return LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#16213E"))
            setPadding(40, 40, 40, 40)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )

            val labelView = TextView(context).apply {
                text = label.uppercase()
                setTextColor(Color.parseColor("#6C63FF"))
                textSize = 12f
                setTypeface(null, Typeface.BOLD)
                setPadding(0, 0, 0, 16)
            }
            addView(labelView)

            items.forEach { item ->
                val tv = TextView(context).apply {
                    text = item
                    setTextColor(Color.parseColor("#A0A0B0"))
                    textSize = 14f
                    setPadding(0, 0, 0, 10)
                }
                addView(tv)
            }
        }
    }
}
