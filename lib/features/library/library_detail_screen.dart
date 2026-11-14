import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/models.dart';
import '../../logic/contraindication.dart';
import '../../logic/voice_guide.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/no_vomit_banner.dart';
import '../emergency/emergency_screen.dart';
import '../../theme.dart';
import '../../widgets/golden_window_block.dart';

/// Chi tiết một chất độc.
///
/// Bố cục theo **block** (không card lồng card): mỗi block có tiêu đề 24 px,
/// nội dung padding 16, ngăn cách bằng khoảng 24 px + đường kẻ mảnh.
/// Nút **GỌI 115** dính đáy màn hình để luôn bấm được khi cuộn.
class LibraryDetailScreen extends StatelessWidget {
  final Toxin toxin;

  LibraryDetailScreen({super.key, required this.toxin});

  static const _blockTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    height: 1.2,
    letterSpacing: -0.3,
  );

  Future<void> _call115(BuildContext context) async {
    try {
      final ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.',
            ),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.',
            ),
          ),
        );
      }
    }
  }

  String get _severityLabel {
    switch (toxin.severity) {
      case Severity.nhe:
        return 'Nhẹ';
      case Severity.nang:
        return 'Nặng';
      case Severity.nguyhip:
        return 'Nguy hiểm';
    }
  }

  String get _routeLabel => toxin.routes
      .map((r) {
        switch (r) {
          case RouteType.da:
            return 'Qua da';
          case RouteType.mat:
            return 'Qua mắt';
          case RouteType.hohap:
            return 'Qua hô hấp';
          case RouteType.anuong:
            return 'Qua ăn uống';
          case RouteType.tiem:
            return 'Qua tiêm';
        }
      })
      .join(', ');

  @override
  Widget build(BuildContext context) {
    final noVomitReason = noInduceVomitingReason(toxin);

    return Scaffold(
      // Nền sáng đủ trắng: chữ tiêu đề/mô tả không nằm trực tiếp trên ảnh nền.
      backgroundColor: AppColors.canvas,
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          _Header(
            toxin: toxin,
            severityLabel: _severityLabel,
            routeLabel: _routeLabel,
          ),
          const _BlockGap(),
          _Block(
            title: 'Bắt đầu sơ cứu',
            child: SizedBox(
              height: 56,
              child: FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EmergencyScreen(initialToxin: toxin),
                  ),
                ),
                icon: const Icon(Icons.healing_outlined, size: 20),
                label: const Text(
                  'Sơ cứu theo chất này',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          _ListenBlock(toxin: toxin),
          GoldenWindowBlock(toxinId: toxin.id),
          if (noVomitReason != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.screen,
                12,
                AppSpace.screen,
                0,
              ),
              child: NoVomitBanner(reason: noVomitReason),
            ),
          _Block(
            title: 'Sơ cứu ngay',
            danger: true,
            child: _Items(
              toxin.firstAid,
              numbered: true,
              emptyText: 'Chưa có hướng dẫn sơ cứu cho chất này.',
            ),
          ),
          if (toxin.avoid.isNotEmpty)
            _Block(
              title: 'Tuyệt đối tránh',
              danger: true,
              child: _Items(toxin.avoid, danger: true),
            ),
          if (toxin.earlySymptoms.isNotEmpty)
            _Block(
              title: 'Triệu chứng sớm',
              child: _Items(toxin.earlySymptoms),
            ),
          if (toxin.severeSymptoms.isNotEmpty)
            _Block(
              title: 'Triệu chứng nặng',
              danger: true,
              child: _Items(toxin.severeSymptoms, danger: true),
            ),
          if (toxin.symptoms.isNotEmpty)
            _Block(title: 'Triệu chứng', child: _Items(toxin.symptoms)),
          if (toxin.cause.isNotEmpty)
            _Block(
              title: 'Nguyên nhân',
              child: Text(
                toxin.cause,
                style: AppText.body.copyWith(fontSize: 16),
              ),
            ),
          _Block(
            title: 'Giải độc',
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.safeBg,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.medication_outlined,
                    size: 18,
                    color: AppColors.safe,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    toxin.antidote.isEmpty
                        ? 'Chưa ghi thông tin giải độc.'
                        : toxin.antidote,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (toxin.diagnosis.isNotEmpty)
            _Block(
              title: 'Chẩn đoán tại cơ sở y tế',
              child: Text(
                toxin.diagnosis,
                style: AppText.body.copyWith(fontSize: 16),
              ),
            ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: Text('Nguồn: ${toxin.source}', style: AppText.small),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: DisclaimerBanner(),
          ),
        ],
      ),
      bottomNavigationBar: _CallBar(onPressed: () => _call115(context)),
    );
  }
}

/// Khối đầu trang: tên chất + nhãn mức độ + mô tả. Không card, chữ lớn.
class _Header extends StatelessWidget {
  final Toxin toxin;
  final String severityLabel;
  final String routeLabel;

  const _Header({
    required this.toxin,
    required this.severityLabel,
    required this.routeLabel,
  });

  Color get _severityColor => switch (toxin.severity) {
    Severity.nhe => AppColors.safe,
    Severity.nang => AppColors.warnInk,
    Severity.nguyhip => AppColors.danger,
  };

  Color get _severityBg => switch (toxin.severity) {
    Severity.nhe => AppColors.safeBg,
    Severity.nang => AppColors.warnBg,
    Severity.nguyhip => AppColors.dangerBg,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            toxin.name,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: LibraryDetailScreen._blockTitle.copyWith(
              fontSize: 30,
              height: 1.15,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Chip(text: severityLabel, fg: _severityColor, bg: _severityBg),
              if (toxin.category.isNotEmpty)
                _Chip(
                  text: toxin.category,
                  fg: AppColors.ink2,
                  bg: AppColors.neutral,
                ),
              if (routeLabel.isNotEmpty)
                _Chip(
                  text: routeLabel,
                  fg: AppColors.ink2,
                  bg: AppColors.neutral,
                ),
            ],
          ),
          if (toxin.description.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              toxin.description,
              style: AppText.body.copyWith(fontSize: 16, color: AppColors.ink2),
            ),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color fg;
  final Color bg;

  const _Chip({required this.text, required this.fg, required this.bg});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(AppRadius.pill),
    ),
    child: Text(
      text,
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
    ),
  );
}

/// Khoảng ngăn giữa các block: 20 px + đường kẻ mảnh.
class _BlockGap extends StatelessWidget {
  const _BlockGap();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(AppSpace.screen, 20, AppSpace.screen, 0),
    child: Divider(height: 1, thickness: 1, color: AppColors.sectionDivider),
  );
}

/// Một block nội dung: tiêu đề 24 px + vùng nội dung padding 16.
class _Block extends StatelessWidget {
  final String title;
  final Widget child;
  final bool danger;

  const _Block({required this.title, required this.child, this.danger = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        24,
        AppSpace.screen,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: LibraryDetailScreen._blockTitle.copyWith(
              color: danger ? AppColors.emergencyInk : AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: danger ? AppColors.emergencyBg : AppColors.surfaceCard,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: danger ? AppColors.emergencyBg : AppColors.line,
              ),
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}

/// Danh sách mục trong một block: đánh số (sơ cứu) hoặc gạch đầu dòng.
class _Items extends StatelessWidget {
  final List<String> items;
  final bool numbered;
  final bool danger;
  final String? emptyText;

  const _Items(
    this.items, {
    this.numbered = false,
    this.danger = false,
    this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Text(emptyText ?? 'Chưa có thông tin.', style: AppText.bodyMuted);
    }
    final color = danger ? AppColors.emergencyInk : AppColors.ink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.asMap().entries.map((e) {
        return Padding(
          padding: EdgeInsets.only(bottom: e.key == items.length - 1 ? 0 : 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (numbered)
                Container(
                  width: 22,
                  height: 22,
                  margin: const EdgeInsets.only(top: 1),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: danger ? AppColors.danger : AppColors.tealDark,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${e.key + 1}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(top: 8, right: 10),
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.55),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              if (numbered) const SizedBox(width: 10),
              Expanded(
                child: Text(
                  e.value,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: color,
                    fontWeight: danger ? FontWeight.w500 : FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// Block nghe đọc toàn bộ hướng dẫn.
class _ListenBlock extends StatelessWidget {
  final Toxin toxin;
  const _ListenBlock({required this.toxin});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        12,
        AppSpace.screen,
        0,
      ),
      child: SizedBox(height: 52, child: _ListenButton(toxin: toxin)),
    );
  }
}

/// Nút "Nghe hướng dẫn": đọc liền toàn bộ bước sơ cứu (dùng khi tay run, mắt mờ).
class _ListenButton extends StatefulWidget {
  final Toxin toxin;
  const _ListenButton({required this.toxin});

  @override
  State<_ListenButton> createState() => _ListenButtonState();
}

class _ListenButtonState extends State<_ListenButton> {
  final VoiceGuide _voice = VoiceGuide();

  @override
  void initState() {
    super.initState();
    _voice.init();
  }

  @override
  void dispose() {
    _voice.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _voice,
      builder: (context, _) => OutlinedButton.icon(
        onPressed: () => _voice.speaking
            ? _voice.stop()
            : _voice.speak(buildFullScript(widget.toxin)),
        icon: Icon(
          _voice.speaking ? Icons.stop : Icons.volume_up_outlined,
          size: 20,
        ),
        label: Text(
          _voice.speaking ? 'Dừng đọc' : 'Nghe hướng dẫn',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

/// Thanh gọi 115 dính đáy màn hình — luôn trong tầm ngón tay cái.
class _CallBar extends StatelessWidget {
  final VoidCallback onPressed;
  const _CallBar({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.sectionDivider)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.screen,
            10,
            AppSpace.screen,
            10,
          ),
          child: SizedBox(
            height: 56,
            child: FilledButton.icon(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.emergencyRed,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
              ),
              icon: const Icon(Icons.emergency, size: 20),
              label: const Text(
                'GỌI 115 NGAY',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
