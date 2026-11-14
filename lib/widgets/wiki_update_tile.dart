import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/wiki_updater.dart';
import '../theme.dart';

/// Khối "Dữ liệu wiki" trong Cài đặt: hiện version đang dùng và cho phép
/// kiểm tra / tải bản mới. Tự ẩn nếu app không có WikiUpdater (test, web cũ).
class WikiUpdateTile extends StatelessWidget {
  const WikiUpdateTile({super.key});

  @override
  Widget build(BuildContext context) {
    final updater = context.watch<WikiUpdater?>();

    if (updater == null) {
      return _shell(
        child: const Text(
          'Bản dữ liệu đi kèm ứng dụng. Cập nhật qua mạng chưa bật trên bản này.',
          style: AppText.small,
        ),
      );
    }

    final u = updater;
    final status = switch (u.state) {
      WikiUpdateState.checking => 'Đang kiểm tra…',
      WikiUpdateState.upToDate => 'Đã là bản mới nhất',
      WikiUpdateState.available => 'Có bản mới: ${u.remoteVersion}',
      WikiUpdateState.downloading => 'Đang tải ${(u.progress * 100).round()}%',
      WikiUpdateState.applied => 'Đã cập nhật ${u.currentVersion}',
      WikiUpdateState.failed => _errorText(u.error),
      WikiUpdateState.idle => 'Chưa kiểm tra',
    };

    return _shell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Dữ liệu wiki', style: AppText.heading),
                    const SizedBox(height: AppSpace.gap / 4),
                    Text(
                      'Đang dùng: ${u.currentVersion.isEmpty ? "bản đi kèm app" : u.currentVersion}',
                      style: AppText.small,
                    ),
                    Text(status, style: _statusStyle(u.state)),
                  ],
                ),
              ),
              const SizedBox(width: AppSpace.gap / 2),
              _actionButton(context, u),
            ],
          ),
          if (u.state == WikiUpdateState.downloading) ...[
            const SizedBox(height: AppSpace.gap),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: u.progress == 0 ? null : u.progress,
                minHeight: 6,
                backgroundColor: AppColors.neutral,
                color: AppColors.info,
              ),
            ),
          ],
          if (u.state == WikiUpdateState.applied) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.check_circle, size: 16, color: AppColors.safe),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Đóng rồi mở lại app để dùng dữ liệu mới ở mọi màn.',
                    style: AppText.small,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _actionButton(BuildContext context, WikiUpdater u) {
    if (u.state == WikiUpdateState.downloading) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2.4),
      );
    }
    if (u.state == WikiUpdateState.checking) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2.4),
      );
    }
    if (u.state == WikiUpdateState.available) {
      return FilledButton(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 14),
        ),
        onPressed: () => u.download(),
        child: Text('Tải (${(u.progress * 100).round()}%)'),
      );
    }
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 40),
        padding: const EdgeInsets.symmetric(horizontal: 14),
      ),
      onPressed: () => u.check(),
      child: const Text('Kiểm tra'),
    );
  }

  TextStyle _statusStyle(WikiUpdateState s) => TextStyle(
        fontSize: 12,
        height: 1.35,
        color: s == WikiUpdateState.failed
            ? AppColors.danger
            : s == WikiUpdateState.applied
                ? AppColors.safe
                : AppColors.ink2,
      );

  String _errorText(String? code) => switch (code) {
        'network' => 'Không kiểm tra được (mạng)',
        'checksum' => 'Gói tải về bị lỗi toàn vẹn — giữ nguyên dữ liệu cũ',
        'invalid-manifest' => 'Máy chủ trả manifest không hợp lệ',
        'invalid-content' => 'Nội dung gói không đọc được',
        'size-mismatch' => 'Kích thước file không khớp',
        _ => 'Không kiểm tra được${code == null ? "" : " ($code)"}',
      };

  Widget _shell({required Widget child}) => Padding(
        padding: const EdgeInsets.all(AppSpace.gap),
        child: child,
      );
}

/// Chip nhỏ ở Home, chỉ hiện khi có bản mới. Không chặn thao tác khẩn cấp.
class WikiUpdateChip extends StatelessWidget {
  const WikiUpdateChip({super.key});

  @override
  Widget build(BuildContext context) {
    final u = context.watch<WikiUpdater?>();
    if (u == null || u.state != WikiUpdateState.available) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.gap),
      child: Material(
        color: AppColors.infoBg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          onTap: () => u.download(),
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpace.gap, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.cloud_download_outlined,
                    size: 15, color: AppColors.info),
                const SizedBox(width: AppSpace.gap / 2),
                Flexible(
                  child: Text(
                    'Có dữ liệu mới (${u.remoteVersion}) — tải',
                    style: AppText.small.copyWith(
                      fontSize: 12,
                      color: AppColors.info,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
