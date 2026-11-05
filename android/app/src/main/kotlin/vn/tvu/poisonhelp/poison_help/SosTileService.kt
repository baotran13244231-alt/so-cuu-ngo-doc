package vn.tvu.poisonhelp.poison_help

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.content.Intent
import android.graphics.drawable.Icon
import android.os.Build
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService
import androidx.annotation.RequiresApi

/**
 * Tile trong Quick Settings (kéo thanh thông báo → Sửa → "Gọi 115").
 * Bấm là mở thẳng dialer 115, không cần mở app.
 * Chỉ tồn tại trên Android 7.0+ (API 24), hệ thống tự bỏ qua máy cũ.
 */
@RequiresApi(Build.VERSION_CODES.N)
@SuppressLint("StartActivityAndCollapseDeprecated")
class SosTileService : TileService() {

    override fun onStartListening() {
        super.onStartListening()
        qsTile?.apply {
            label = "Gọi 115"
            state = Tile.STATE_INACTIVE
            icon = Icon.createWithResource(this@SosTileService, R.drawable.ic_tile_sos)
            updateTile()
        }
    }

    override fun onClick() {
        super.onClick()
        val dial = Intent(Intent.ACTION_DIAL, android.net.Uri.parse("tel:115"))
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        val pending = PendingIntent.getActivity(
            this, 21, dial,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startActivityAndCollapse(pending)
        } else {
            @Suppress("DEPRECATION")
            startActivityAndCollapse(dial)
        }
    }
}
