package vn.tvu.poisonhelp.poison_help

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Nhận "route" từ widget màn hình chính và chuyển cho Flutter điều hướng.
 * - Nguội (app chưa chạy): lưu pendingRoute, Flutter hỏi qua getInitialRoute.
 * - Nóng (app đang chạy): đẩy thẳng qua kênh "route".
 */
class MainActivity : FlutterActivity() {
    companion object {
        const val EXTRA_ROUTE = "route"
        private const val CHANNEL = "poisonhelp/widget"
    }

    private var pendingRoute: String? = null
    private var channel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        pendingRoute = intent?.getStringExtra(EXTRA_ROUTE)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val route = intent.getStringExtra(EXTRA_ROUTE) ?: return
        val ch = channel
        if (ch == null) {
            pendingRoute = route
        } else {
            ch.invokeMethod("route", route)
        }
    }

    private fun refreshWidgets() {
        val manager = AppWidgetManager.getInstance(applicationContext)
        listOf(
            PoisonHelpWidgetProvider::class.java,
            PoisonHelpWideWidgetProvider::class.java
        ).forEach { cls ->
            val ids = manager.getAppWidgetIds(ComponentName(applicationContext, cls))
            if (ids.isNotEmpty()) {
                sendBroadcast(
                    Intent(applicationContext, cls).apply {
                        action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
                        putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
                    }
                )
            }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val ch = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        channel = ch
        ch.setMethodCallHandler { call, result ->
            when (call.method) {
                "getInitialRoute" -> {
                    result.success(pendingRoute)
                    pendingRoute = null
                }
                // Flutter vừa lưu ca mới → vẽ lại widget (3x3 và 4x2).
                "updateWidget" -> {
                    refreshWidgets()
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }
}
