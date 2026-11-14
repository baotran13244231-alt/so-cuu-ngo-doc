import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/history_service.dart';
import '../../data/case_images.dart';
import 'session_screen.dart';
import '../../data/models.dart';
import '../../logic/contraindication.dart';
import '../../widgets/no_vomit_banner.dart';
import '../../data/poison_repo.dart';
import '../../widgets/call_script.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';

String _fmt(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)}';
}

/// Luồng khẩn cấp 2 bước: chọn chất → sơ cứu + kịch bản gọi 115 + lưu ca.
class EmergencyScreen extends StatefulWidget {
  final Toxin? initialToxin;

  const EmergencyScreen({super.key, this.initialToxin});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  late Toxin? _toxin = widget.initialToxin;
  DateTime? _exposureTime;
  final _q = TextEditingController();
  final List<String> _draftImages =
      []; // đường dẫn tạm, lưu thật khi bấm Lưu ca
  final _picker = ImagePicker();
  bool _calling = false; // đang mở ứng dụng gọi điện
  bool _saving = false; // đang lưu ca

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _call115() async {
    if (_calling) return;
    setState(() => _calling = true);
    var ok = false;
    try {
      ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      ok = false;
    }
    if (mounted) setState(() => _calling = false);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.',
          ),
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  Future<void> _pickTime() async {
    final now = DateTime.now();
    try {
      final picked = await showDatePicker(
        context: context,
        initialDate: _exposureTime ?? now,
        firstDate: now.subtract(const Duration(days: 30)),
        lastDate: now,
      );
      if (picked == null || !mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_exposureTime ?? now),
      );
      if (time == null || !mounted) return;
      setState(() {
        _exposureTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không chọn được thời gian.')),
        );
      }
    }
  }

  Future<void> _saveCase() async {
    final t = _toxin;
    if (t == null || _saving) return;
    setState(() => _saving = true);
    final timeText = _exposureTime == null ? 'chưa rõ' : _fmt(_exposureTime!);
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    final saved = <String>[];
    for (final path in _draftImages) {
      try {
        saved.add(await CaseImages.save(path, id));
      } catch (_) {
        // Ảnh lỗi thì bỏ, ca vẫn lưu.
      }
    }
    if (!mounted) return;
    try {
      await context.read<HistoryService>().add(
        ExposureCase(
          id: id,
          created: DateTime.now(),
          toxinId: t.id,
          toxinName: t.name,
          summary: 'Khẩn cấp: ${t.name}. Tiếp xúc lúc $timeText.',
          symptoms: t.earlySymptoms.take(5).toList(),
          images: saved,
        ),
      );
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đã lưu ca vào lịch sử.')));
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Không lưu được ca này.'),
          action: SnackBarAction(label: 'Thử lại', onPressed: _saveCase),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final t = _toxin;
    if (t == null) return _buildPicker(repo);
    return _buildDetail(t);
  }

  Widget _buildPicker(PoisonRepo repo) {
    final list = repo.search(_q.text);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Sơ cứu khẩn cấp'),
      ),
      body: SafeArea(
        bottom: false,
        child: GlassSurface(
          liquid: false,
          radius: 0,
          tint: AppColors.surface,
          padding: EdgeInsets.zero,
          border: BorderSide.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpace.screen,
                  4,
                  AppSpace.screen,
                  0,
                ),
                child: DisclaimerBanner(),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.screen,
                  12,
                  AppSpace.screen,
                  0,
                ),
                child: TextField(
                  controller: _q,
                  style: AppText.body,
                  decoration: InputDecoration(
                    hintText: 'Gõ tên chất độc...',
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                      color: AppColors.ink2,
                    ),
                    isDense: true,
                    // Ô nhập phải có nền sáng, không để chữ nằm trên ảnh nền.
                    filled: true,
                    fillColor: AppColors.surface,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              Expanded(
                child: !repo.loaded
                    ? Center(
                        child: CircularProgressIndicator(color: AppColors.info),
                      )
                    : list.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GlassSurface(
                                liquid: false,
                                radius: AppRadius.card,
                                tint: AppColors.surface,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                child: const Text(
                                  'Không tìm thấy chất độc này. Bạn vẫn gọi 115 được ở nút bên dưới.',
                                  textAlign: TextAlign.center,
                                  style: AppText.bodyMuted,
                                ),
                              ),
                              const SizedBox(height: AppSpace.gap),
                              if (_q.text.trim().isNotEmpty)
                                SizedBox(
                                  height: 52,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      _q.clear();
                                      setState(() {});
                                    },
                                    icon: const Icon(
                                      Icons.search_off,
                                      size: 18,
                                    ),
                                    label: const Text(
                                      'Xoá từ khoá, xem tất cả',
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpace.screen,
                          12,
                          AppSpace.screen,
                          8,
                        ),
                        itemCount: list.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, i) => _toxinTile(list[i]),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.screen,
                  4,
                  AppSpace.screen,
                  AppSpace.screen,
                ),
                child: _EmergencyAction(
                  label: 'GỌI 115 NGAY',
                  color: AppColors.danger,
                  icon: Icons.emergency,
                  busy: _calling,
                  onTap: _call115,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toxinTile(Toxin x) {
    return ContentCard(
      onTap: () => setState(() => _toxin = x),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.dangerBg,
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 20,
                color: AppColors.danger,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    x.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.heading,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    x.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.small,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: AppColors.ink2),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(Toxin t) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text(t.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Chọn chất khác',
          onPressed: () => setState(() => _toxin = null),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: GlassSurface(
          liquid: false,
          radius: 0,
          tint: AppColors.surface,
          padding: EdgeInsets.zero,
          border: BorderSide.none,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              4,
              AppSpace.screen,
              AppSpace.screen,
            ),
            children: [
              _EmergencyAction(
                label: 'GỌI 115 NGAY',
                color: AppColors.danger,
                icon: Icons.emergency,
                busy: _calling,
                onTap: _call115,
              ),
              SizedBox(height: AppSpace.gap),
              CallScript(
                toxinName: t.name,
                exposureTime: _exposureTime == null
                    ? null
                    : _fmt(_exposureTime!),
                symptoms: t.earlySymptoms.take(3).toList(),
              ),
              const SizedBox(height: AppSpace.gap),
              _exposureCard(),
              if (!kIsWeb) ...[
                const SizedBox(height: AppSpace.gap),
                _evidenceCard(),
              ],
              const SizedBox(height: AppSpace.gap),
              _EmergencyAction(
                label: 'BẮT ĐẦU SƠ CỨU TỪNG BƯỚC',
                color: AppColors.safe,
                icon: Icons.checklist_rtl,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FirstAidSessionScreen(toxin: t),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.gap),
              if (noInduceVomitingReason(t) != null)
                NoVomitBanner(
                  reason: noInduceVomitingReason(t)!,
                  margin: const EdgeInsets.only(bottom: 12),
                ),
              _Section(
                title: 'SƠ CỨU NGAY',
                icon: Icons.healing,
                items: t.firstAid,
                color: AppColors.safe,
                numbered: true,
              ),
              if (t.avoid.isNotEmpty) ...[
                const SizedBox(height: AppSpace.gap),
                _Section(
                  title: 'TUYỆT ĐỐI TRÁNH',
                  icon: Icons.dangerous,
                  items: t.avoid,
                  color: AppColors.danger,
                  tint: AppColors.dangerBg,
                ),
              ],
              if (t.severeSymptoms.isNotEmpty) ...[
                const SizedBox(height: AppSpace.gap),
                _Section(
                  title: 'TRIỆU CHỨNG NGHIÊM TRỌNG',
                  icon: Icons.warning_amber,
                  items: t.severeSymptoms,
                  color: AppColors.warnInk,
                  tint: AppColors.warnBg,
                ),
              ],
              const SizedBox(height: AppSpace.gap),
              SizedBox(
                height: 56,
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _saving ? null : _saveCase,
                  icon: _saving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2.4),
                        )
                      : const Icon(Icons.save_outlined, size: 20),
                  label: Text(
                    _saving ? 'Đang lưu ca...' : 'Lưu ca này vào lịch sử',
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.gap),
              const DisclaimerBanner(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _addImage(ImageSource source) async {
    try {
      final f = await _picker.pickImage(
        source: source,
        imageQuality: 82,
        maxWidth: 1600,
      );
      if (f == null) return;
      setState(() => _draftImages.add(f.path));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không mở được camera/thư viện ảnh.')),
      );
    }
  }

  /// Ảnh chai thuốc / lá cây / tổn thương — bằng chứng cho nhân viên y tế.
  Widget _evidenceCard() {
    return ContentCard(
      radius: AppRadius.card,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.photo_camera_outlined,
                size: 18,
                color: AppColors.ink2,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Ảnh đính kèm (chai thuốc, lá cây, tổn thương)',
                  style: AppText.label,
                ),
              ),
              Text(
                '${_draftImages.length}',
                style: TextStyle(fontSize: 12, color: AppColors.ink2),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_draftImages.isNotEmpty)
            SizedBox(
              height: 72,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _draftImages.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) => Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(_draftImages[i]),
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 72,
                          height: 72,
                          color: AppColors.neutral,
                          child: const Icon(Icons.broken_image, size: 20),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: InkResponse(
                        onTap: () => setState(() => _draftImages.removeAt(i)),
                        radius: 24,
                        child: Container(
                          width: 48,
                          height: 48,
                          alignment: Alignment.topRight,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.ink2,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              size: 13,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _addImage(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera, size: 18),
                  label: const Text('Chụp'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _addImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined, size: 18),
                  label: const Text('Thư viện'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _exposureCard() {
    return ContentCard(
      radius: AppRadius.card,
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.infoBg,
              borderRadius: BorderRadius.circular(AppRadius.button),
            ),
            child: Icon(Icons.access_time, size: 22, color: AppColors.info),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Thời gian tiếp xúc', style: AppText.label),
                const SizedBox(height: 2),
                Text(
                  _exposureTime == null
                      ? 'Chưa ghi giờ'
                      : 'Tiếp xúc: ${_fmt(_exposureTime!)}',
                  style: AppText.body,
                  maxLines: 2,
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: _pickTime,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            child: const Text('Chọn giờ'),
          ),
        ],
      ),
    );
  }
}

/// Card mục nội dung: checklist sơ cứu (số tròn safeBg) hoặc danh sách tránh.
class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> items;
  final Color color;
  final bool numbered;
  final Color? tint;

  const _Section({
    required this.title,
    required this.icon,
    required this.items,
    required this.color,
    this.numbered = false,
    this.tint,
  });

  @override
  Widget build(BuildContext context) {
    final bg = tint ?? AppColors.surface;
    return GlassSurface(
      liquid: false,
      radius: AppRadius.card,
      tint: bg,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(child: Text(title, style: AppText.label)),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i == items.length - 1 ? 0 : 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (numbered)
                    Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.safeBg,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.safe,
                          height: 1,
                        ),
                      ),
                    )
                  else
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.only(top: 7),
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(items[i], style: AppText.body)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Nút hành động khẩn cấp: nền ĐẶC (liquid: false) để chữ trắng tương phản
/// ngay cả khi ảnh nền phía sau sáng. Dùng cho GỌI 115 / bắt đầu sơ cứu.
class _EmergencyAction extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  /// true = đang mở ứng dụng gọi điện: hiện vòng xoay, chặn bấm lặp.
  final bool busy;

  const _EmergencyAction({
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
    this.busy = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: SizedBox(
        width: double.infinity,
        child: GlassSurface(
          radius: AppRadius.button,
          tint: color,
          liquid: false,
          border: BorderSide.none,
          onTap: busy ? null : onTap,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (busy)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  else
                    Icon(icon, size: 20, color: Colors.white),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      busy ? 'Đang mở ứng dụng gọi...' : label,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.25,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
