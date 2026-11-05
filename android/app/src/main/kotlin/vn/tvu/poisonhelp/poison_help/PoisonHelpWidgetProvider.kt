package vn.tvu.poisonhelp.poison_help

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.RemoteViews

/**
 * Widget màn hình chính: 1 chạm gọi 115 (mở dialer, không cần quyền CALL_PHONE),
 * 2 nút mở thẳng màn Khai triệu chứng / Sơ cứu theo chất trong app.
 */
class PoisonHelpWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_poisonhelp)

            // Gọi 115: mở dialer với số đã điền sẵn — người dùng chỉ bấm gọi.
            val dial = Intent(Intent.ACTION_DIAL, Uri.parse("tel:115"))
            dial.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            views.setOnClickPendingIntent(
                R.id.widget_call,
                PendingIntent.getActivity(
                    context, 1001, dial,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
            )

            views.setOnClickPendingIntent(R.id.widget_triage, openApp(context, "triage", 1002))
            views.setOnClickPendingIntent(R.id.widget_emergency, openApp(context, "emergency", 1003))

            appWidgetManager.updateAppWidget(id, views)
        }
    }

    private fun openApp(context: Context, route: String, code: Int): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            action = Intent.ACTION_VIEW
            putExtra(MainActivity.EXTRA_ROUTE, route)
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        }
        return PendingIntent.getActivity(
            context, code, intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }
}
