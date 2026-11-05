package vn.tvu.poisonhelp.poison_help

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.RemoteViews

/**
 * Widget 4x2: hiện ca gần nhất + 3 nút (115 / Khai triệu chứng / Mở app).
 *
 * Nội dung ca do Flutter ghi vào SharedPreferences của Flutter
 * (file "FlutterSharedPreferences", key có tiền tố "flutter.").
 */
class PoisonHelpWideWidgetProvider : AppWidgetProvider() {

    companion object {
        private const val PREFS = "FlutterSharedPreferences"
        private const val KEY_LAST_CASE = "flutter.poisonhelp_last_case"
        private const val EMPTY_TEXT = "Chưa có ca nào được lưu"
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (id in appWidgetIds) render(context, appWidgetManager, id)
    }

    private fun render(context: Context, manager: AppWidgetManager, id: Int) {
        val views = RemoteViews(context.packageName, R.layout.widget_poisonhelp_4x2)

        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val last = prefs.getString(KEY_LAST_CASE, null)
        views.setTextViewText(
            R.id.widget_last_case,
            if (last.isNullOrBlank()) EMPTY_TEXT else last
        )

        // Gọi 115: mở dialer với số điền sẵn — không cần quyền CALL_PHONE.
        val dial = Intent(Intent.ACTION_DIAL, Uri.parse("tel:115"))
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        views.setOnClickPendingIntent(
            R.id.widget_call,
            PendingIntent.getActivity(
                context, 11, dial,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
        )

        // Khai triệu chứng: mở app đúng màn.
        val triage = Intent(context, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            .putExtra(MainActivity.EXTRA_ROUTE, "triage")
        views.setOnClickPendingIntent(
            R.id.widget_triage,
            PendingIntent.getActivity(
                context, 12, triage,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
        )

        // Mở app (không route).
        val open = Intent(context, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        views.setOnClickPendingIntent(
            R.id.widget_open,
            PendingIntent.getActivity(
                context, 13, open,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
        )

        manager.updateAppWidget(id, views)
    }
}
