import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/emergency_contacts.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';

/// Danh bạ khẩn cấp: 115 + trung tâm chống độc (dữ liệu tĩnh, có nguồn)
/// và danh bạ người thân do người dùng tự nhập (lưu máy, không gửi đi đâu).
class EmergencyContactsScreen extends StatefulWidget {
  static const prefsKey = 'poisonhelp_personal_contacts';

  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  List<EmergencyContact> _official = const [];
  List<EmergencyContact> _personal = const [];
  bool _loading = true;
  String? _callingId; // id danh bạ đang mở ứng dụng gọi điện

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final official = await loadEmergencyContacts();
    final personal = await _readPersonal();
    if (!mounted) return;
    setState(() {
      _official = official;
      _personal = personal;
      _loading = false;
    });
  }

  Future<List<EmergencyContact>> _readPersonal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getStringList(EmergencyContactsScreen.prefsKey) ?? [];
      return raw
          .map(
            (s) => EmergencyContact.fromJson(
              json.decode(s) as Map<String, dynamic>,
            ),
          )
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  Future<void> _writePersonal(List<EmergencyContact> list) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        EmergencyContactsScreen.prefsKey,
        list.map((c) => json.encode(c.toJson())).toList(),
      );
    } catch (_) {
      // Không ghi được → vẫn dùng danh sách trong bộ nhớ.
    }
  }

  Future<void> _call(String phone, String id) async {
    if (_callingId != null) return;
    setState(() => _callingId = id);
    final uri = Uri.parse('tel:${dialablePhone(phone)}');
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && mounted) _snack('Không mở được ứng dụng gọi điện.');
    } catch (_) {
      if (mounted) _snack('Không mở được ứng dụng gọi điện.');
    }
    if (mounted) setState(() => _callingId = null);
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _addPersonal() async {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final added = await showDialog<EmergencyContact>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Thêm người thân'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(hintText: 'Tên (vd: Mẹ)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(hintText: 'Số điện thoại'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            onPressed: () {
              final phone = phoneCtrl.text.trim();
              if (phone.isEmpty) return;
              Navigator.pop(
                ctx,
                EmergencyContact(
                  id: 'p${DateTime.now().millisecondsSinceEpoch}',
                  name: nameCtrl.text.trim().isEmpty
                      ? 'Người thân'
                      : nameCtrl.text.trim(),
                  phone: phone,
                  kind: 'canhan',
                  note: '',
                  sourceUrl: 'nguoi-dung-nhap',
                ),
              );
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
    if (added == null) return;
    final next = [..._personal, added];
    setState(() => _personal = next);
    await _writePersonal(next);
  }

  Future<void> _removePersonal(EmergencyContact c) async {
    final next = _personal.where((e) => e.id != c.id).toList();
    setState(() => _personal = next);
    await _writePersonal(next);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Danh bạ khẩn cấp'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : GlassSurface(
              liquid: false,
              radius: 0,
              tint: AppColors.surface,
              padding: EdgeInsets.zero,
              border: BorderSide.none,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                children: [
                  ContentCard(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      'Khi 115 quá tải, gọi trung tâm chống độc gần nhất. '
                      'Máy bận thì thử số khác — đừng chờ.',
                      style: AppText.bodyMuted,
                    ),
                  ),
                  const SectionLabel(
                    'Cấp cứu & chống độc',
                    padding: EdgeInsets.fromLTRB(0, 18, 0, 8),
                  ),
                  if (_official.isEmpty)
                    ContentCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Không tải được danh bạ có sẵn. Bấm thử lại, '
                            'hoặc gọi thẳng số 115.',
                            style: AppText.bodyMuted,
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 52,
                            child: OutlinedButton.icon(
                              onPressed: _load,
                              icon: const Icon(Icons.refresh, size: 18),
                              label: const Text('Thử lại'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  for (final c in _official) _contactCard(c),
                  const SectionLabel(
                    'Người thân',
                    padding: EdgeInsets.fromLTRB(0, 18, 0, 8),
                  ),
                  if (_personal.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ContentCard(
                        padding: const EdgeInsets.all(14),
                        child: Text(
                          'Chưa có ai. Bấm "Thêm người thân" bên dưới để gọi nhanh khi cần.',
                          style: AppText.small,
                        ),
                      ),
                    ),
                  for (final c in _personal)
                    _contactCard(c, onDelete: () => _removePersonal(c)),
                  SizedBox(
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: _addPersonal,
                      icon: const Icon(Icons.person_add_alt, size: 18),
                      label: const Text(
                        'Thêm người thân',
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.warnBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Số của bệnh viện có thể thay đổi. Danh bạ này là thông tin '
                      'tham khảo, không phải tổng đài cấp cứu 24/7 trừ khi ghi rõ.',
                      style: TextStyle(fontSize: 12, color: AppColors.warnInk),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _contactCard(EmergencyContact c, {VoidCallback? onDelete}) {
    final isEmergency = c.kind == 'capcuu';
    final calling = _callingId == c.id;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.name,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(c.phone, style: AppText.bodyMuted),
                    if (c.note.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(c.note, style: AppText.small),
                    ],
                  ],
                ),
              ),
              if (onDelete != null)
                IconButton(
                  onPressed: calling ? null : onDelete,
                  icon: const Icon(Icons.delete_outline, size: 20),
                  tooltip: 'Xoá',
                  constraints: const BoxConstraints(
                    minWidth: 48,
                    minHeight: 48,
                  ),
                ),
              // Chỉ số 115 là nút CHÍNH; số khác để viền.
              if (isEmergency)
                FilledButton(
                  onPressed: _callingId == null
                      ? () => _call(c.phone, c.id)
                      : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 48),
                    backgroundColor: AppColors.danger,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: calling
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Gọi'),
                )
              else
                OutlinedButton(
                  onPressed: _callingId == null
                      ? () => _call(c.phone, c.id)
                      : null,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 48),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: calling
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2.4),
                        )
                      : const Text('Gọi'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
