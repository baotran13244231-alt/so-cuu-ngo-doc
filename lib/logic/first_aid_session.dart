import '../data/models.dart';

/// Một bước sơ cứu có thể có thời lượng (phút) — vd "rửa mắt 15 phút".
class FirstAidStep {
  final String text;
  final int durationMin;

  const FirstAidStep(this.text, {this.durationMin = 0});

  /// Bước cần bấm giờ: rửa mắt/da/vết thương, súc miệng kéo dài.
  bool get needsTimer => durationMin > 0;
}

/// Danh sách bước của một chất + trạng thái tick. Dùng chung cho màn
/// "Đang sơ cứu" và cho việc ghi ca vào lịch sử.
class FirstAidSession {
  final Toxin toxin;
  final List<FirstAidStep> steps;
  final DateTime startedAt;
  final Set<int> doneIndexes = {};

  FirstAidSession(this.toxin)
      : steps = toxin.firstAid.map(guessDuration).toList(growable: false),
        startedAt = DateTime.now();

  double get progress =>
      steps.isEmpty ? 0 : doneIndexes.length / steps.length;

  bool get finished => steps.isNotEmpty && doneIndexes.length == steps.length;

  void toggle(int i) {
    if (doneIndexes.contains(i)) {
      doneIndexes.remove(i);
    } else {
      doneIndexes.add(i);
    }
  }

  ExposureCase toCase(String id) => ExposureCase(
        id: id,
        created: DateTime.now(),
        toxinId: toxin.id,
        toxinName: toxin.name,
        summary: 'Đang sơ cứu: ${toxin.name}. '
            'Đã làm ${doneIndexes.length}/${steps.length} bước.',
        symptoms: toxin.earlySymptoms.take(5).toList(),
        firstAidDone: [
          for (var i = 0; i < steps.length; i++)
            if (doneIndexes.contains(i)) steps[i].text,
        ],
      );
}

/// Đoán thời lượng từ nội dung bước. Cố ý dè dặt: chỉ gắn đồng hồ khi
/// văn bản nói rõ "phút"; các bước khác để người dùng tự bấm giờ nếu muốn.
FirstAidStep guessDuration(String text) {
  final t = text.toLowerCase();
  final needsWash = t.contains('rửa mắt') ||
      t.contains('rửa da') ||
      t.contains('rửa vùng') ||
      t.contains('rửa vết');
  final mouthRinse = t.contains('súc miệng');
  if (!needsWash && !mouthRinse) return FirstAidStep(text);

  final m = RegExp(r'(\d{1,2})\s*phút').firstMatch(t);
  if (m != null) {
    final minutes = int.tryParse(m.group(1)!) ?? 15;
    return FirstAidStep(text, durationMin: minutes.clamp(1, 60));
  }
  // Rửa mắt/da: mặc định 15 phút theo khuyến cáo sơ cứu.
  // Súc miệng: không tự đặt đồng hồ khi văn bản không nêu thời lượng.
  return needsWash ? FirstAidStep(text, durationMin: 15) : FirstAidStep(text);
}
