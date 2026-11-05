package vn.tvu.poisonhelp.poison_help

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

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val ch = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        channel = ch
        ch.setMethodCallHandler { call, result ->
            if (call.method == "getInitialRoute") {
                result.success(pendingRoute)
                pendingRoute = null
            } else {
                result.notImplemented()
            }
        }
    }
}
