import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/models.dart';
import '../logic/contraindication.dart';
import '../logic/voice_guide.dart';
import 'widgets/golden_window_block.dart';
import '../widgets/no_vomit_banner.dart';
import '../widgets/disclaimer_banner.dart';
import 'emergency_screen.dart';
import 'theme.dart';

/// Chi tiết một chất độc — Sơ cứu đặt lên đầu vì đó là thứ cần nhất.
class LibraryDetailScreen extends StatelessWidget {
  final Toxin toxin;

  const LibraryDetailScreen({super.key, required this.toxin});

  Future<void> _call115(BuildContext context) async {
    try {
      final ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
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

  String get _routeLabel {
    return toxin.routes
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.screen, 4, AppSpace.screen, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  toxin.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.title,
                ),
                const SizedBox(height: 4),
                Text(
                  '${toxin.category} • Mức độ: $_severityLabel',
                  style: const TextStyle(fontSize: 12.5, color: AppColors.muted),
                ),
                if (_routeLabel.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    'Đường tiếp xúc: $_routeLabel',
                    style:
                        const TextStyle(fontSize: 12.5, color: AppColors.muted),
                  ),
                ],
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.infoBg,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    'Nguồn: ${toxin.source}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.info,
                    ),
                  ),
                ),
                if (toxin.description.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(
                    toxin.description,
                    style: AppText.body.copyWith(color: AppColors.ink2),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: Column(
              children: [
                FilledButton.icon(
                  onPressed: () => _call115(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.danger,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(56),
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
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EmergencyScreen(initialToxin: toxin),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    foregroundColor: AppColors.ink,
                    backgroundColor: AppColors.surface,
                  ),
                  icon: const Icon(Icons.healing_outlined, size: 20),
                  label: const Text(
                    'Sơ cứu theo chất này',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          _ListenButton(toxin: toxin),
          GoldenWindowBlock(toxinId: toxin.id),
          if (noInduceVomitingReason(toxin) != null)
            NoVomitBanner(reason: noInduceVomitingReason(toxin)!),
          _Section(
            title: 'SƠ CỨU NGAY',
            icon: Icons.healing,
            color: AppColors.info,
            numbered: true,
            items: toxin.firstAid,
            emptyText: 'Chưa có hướng dẫn sơ cứu cho chất này.',
          ),
          if (toxin.avoid.isNotEmpty)
            _Section(
              title: 'TUYỆT ĐỐI TRÁNH',
              icon: Icons.close,
              color: AppColors.danger,
              items: toxin.avoid,
            ),
          if (toxin.cause.isNotEmpty) ...[
            const SectionLabel('Nguyên nhân'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: Text(toxin.cause, style: AppText.body),
            ),
          ],
          if (toxin.symptoms.isNotEmpty)
            _Section(
              title: 'TRIỆU CHỨNG',
              icon: Icons.sick,
              color: AppColors.info,
              items: toxin.symptoms,
            ),
          if (toxin.earlySymptoms.isNotEmpty)
            _Section(
              title: 'TRIỆU CHỨNG SỚM',
              icon: Icons.sick,
              color: AppColors.info,
              items: toxin.earlySymptoms,
            ),
          if (toxin.severeSymptoms.isNotEmpty)
            _Section(
              title: 'TRIỆU CHỨNG NẶNG',
              icon: Icons.warning_amber_rounded,
              color: AppColors.danger,
              items: toxin.severeSymptoms,
            ),
          const SectionLabel('Giải độc'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.safeBg,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(Icons.medication_outlined,
                          size: 17, color: AppColors.safe),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        toxin.antidote.isEmpty
                            ? 'Chưa ghi thông tin giải độc.'
                            : toxin.antidote,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (toxin.diagnosis.isNotEmpty) ...[
            const SectionLabel('Chẩn đoán tại cơ sở y tế'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: Text(toxin.diagnosis, style: AppText.body),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: Text(
              'Nguồn: ${toxin.source}',
              style: const TextStyle(fontSize: 10.5, color: AppColors.muted),
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: DisclaimerBanner(),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;
  final String? emptyText;
  final bool numbered;

  const _Section({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
    this.emptyText,
    this.numbered = false,
  });

  bool get _isDanger => color == AppColors.danger;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(title),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
          child: _isDanger ? _filledCard() : _plainCard(),
        ),
      ],
    );
  }

  Widget _filledCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.dangerBg,
        borderRadius: BorderRadius.circular(AppRadius.button),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (items.isEmpty)
            Text(
              emptyText ?? 'Chưa có thông tin.',
              style: const TextStyle(fontSize: 12.5, color: AppColors.dangerInk),
            )
          else
            ...items.map(
              (s) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(icon, size: 14, color: AppColors.dangerInk),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                          color: AppColors.dangerInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _plainCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (items.isEmpty)
              Text(
                emptyText ?? 'Chưa có thông tin.',
                style: const TextStyle(fontSize: 12.5, color: AppColors.muted),
              )
            else
              ...items.asMap().entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (numbered) ...[
                            Container(
                              width: 20,
                              height: 20,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: AppColors.safeBg,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '${e.key + 1}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.safe,
                                  height: 1,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ] else ...[
                            Padding(
                              padding: const EdgeInsets.only(top: 7),
                              child: Container(
                                width: 5,
                                height: 5,
                                decoration: const BoxDecoration(
                                  color: AppColors.ink2,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Text(
                              e.value,
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.5,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ],
        ),
      ),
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
      builder: (context, _) => Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.screen, 4, AppSpace.screen, 10),
        child: OutlinedButton.icon(
          onPressed: () => _voice.speaking
              ? _voice.stop()
              : _voice.speak(buildFullScript(widget.toxin)),
          icon: Icon(_voice.speaking ? Icons.stop : Icons.volume_up_outlined, size: 18),
          label: Text(_voice.speaking ? 'Dừng đọc' : 'Nghe hướng dẫn'),
        ),
      ),
    );
  }
}
