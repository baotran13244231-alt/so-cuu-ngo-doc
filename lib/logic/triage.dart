import 'dart:convert';

import '../data/models.dart';

/// M4 — Bộ chấm điểm chẩn đoán phân biệt, chạy hoàn toàn offline.
///
/// Không gọi AI, không gọi mạng: chỉ so khớp slug triệu chứng người dùng khai
/// với `earlySymptoms` / `severeSymptoms` trong wiki rồi xếp hạng.
/// Nhờ vậy kết quả giải thích được từng bước (yêu cầu của đồ án).
class TriageEngine {
  final List<Toxin> toxins;

  const TriageEngine(this.toxins);

  /// Chấm điểm overlap:
  /// - triệu chứng **sớm** khớp và được trả lời "có"  → +1
  /// - triệu chứng **nặng** khớp và được trả lời "có"  → +2 (nguy hiểm hơn)
  /// - triệu chứng **sớm** của chất đó bị trả lời "không" → -0.5
  ///
  /// Điểm chia cho `early.length + severe.length` để chất có ít triệu chứng
  /// không bị xếp sau chất liệt kê dài dòng. Chỉ giữ chất có điểm > 0.
  ///
  /// Chỉ trừ điểm cho triệu chứng **sớm** bị trả lời "không": trả lời "không
  /// có vàng da" không loại paracetamol ngay, vì triệu chứng nặng có thể
  /// chưa xuất hiện.
  ///
  /// `needsEmergency` = có bất kỳ triệu chứng **nặng** nào trong toàn wiki
  /// được trả lời "có".
  TriageResult run(List<TriageAnswer> answers) {
    final yes = answers.where((a) => a.yes).map((a) => a.symptomId).toSet();
    final no = answers.where((a) => !a.yes).map((a) => a.symptomId).toSet();
    final severeVocab = _vocab(toxins.map((t) => t.severeSymptoms));

    final scored = <MapEntry<Toxin, double>>[];
    for (final t in toxins) {
      final earlyV = _vocab([t.earlySymptoms]).intersection(yes);
      final severeV = _vocab([t.severeSymptoms]).intersection(yes);
      if (earlyV.isEmpty && severeV.isEmpty) continue;
      final contradicts = _vocab([t.earlySymptoms]).intersection(no).length;
      final denom = t.earlySymptoms.length + t.severeSymptoms.length;
      final score = denom == 0
          ? 0.0
          : (earlyV.length + 2.0 * severeV.length - 0.5 * contradicts) / denom;
      if (score > 0) scored.add(MapEntry(t, score));
    }

    scored.sort((a, b) => b.value.compareTo(a.value));

    return TriageResult(
      List<Toxin>.unmodifiable(scored.map((e) => e.key)),
      List<double>.unmodifiable(scored.map((e) => e.value)),
      yes.intersection(severeVocab).isNotEmpty,
    );
  }

  Set<String> _vocab(Iterable<List<String>> lists) =>
      lists.expand((l) => l).map(slugify).toSet();
}

/// Slug triệu chứng: viết thường, gộp khoảng trắng thành `_`.
/// Giữ nguyên dấu tiếng Việt vì cả hai phía (JSON wiki và câu hỏi) đều dùng
/// cùng một hàm này.
String slugify(String s) =>
    s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_');

/// Một câu hỏi khai triệu chứng (đọc từ `assets/poisons/symptoms.json`).
class TriageQuestion {
  final String id;
  final String text;

  /// `yesno` (2 nút CÓ/KHÔNG) hoặc `choice` (radio).
  final String type;
  final List<String> options;

  /// Slug triệu chứng mà câu trả lời "có" sẽ gán.
  final List<String> mapsTo;

  const TriageQuestion({
    required this.id,
    required this.text,
    required this.type,
    this.options = const [],
    this.mapsTo = const [],
  });

  bool get isChoice => type == 'choice';
}

/// Đọc danh sách câu hỏi từ chuỗi JSON (thuần Dart, dễ test).
/// Ném [FormatException] nếu JSON hỏng để UI tự quyết định dùng fallback.
List<TriageQuestion> parseTriageQuestions(String jsonText) {
  final root = json.decode(jsonText);
  if (root is! Map<String, dynamic> || root['questions'] is! List) {
    throw const FormatException('symptoms.json thiếu mảng "questions"');
  }

  final out = <TriageQuestion>[];
  for (final raw in root['questions'] as List) {
    if (raw is! Map) continue;
    final id = raw['id'];
    final text = raw['text'];
    if (id is! String || id.isEmpty || text is! String || text.isEmpty) {
      continue; // bỏ câu hỏng, không làm chết cả flow
    }
    final mapsTo = (raw['mapsTo'] as List? ?? const [])
        .whereType<String>()
        .map(slugify)
        .toList();
    out.add(TriageQuestion(
      id: id,
      text: text,
      type: raw['type'] == 'choice' ? 'choice' : 'yesno',
      options: (raw['options'] as List? ?? const []).whereType<String>().toList(),
      mapsTo: List<String>.unmodifiable(mapsTo),
    ));
  }
  if (out.isEmpty) {
    throw const FormatException('symptoms.json không có câu hỏi hợp lệ');
  }
  return List<TriageQuestion>.unmodifiable(out);
}

/// Bản sao y hệt `assets/poisons/symptoms.json` — dùng khi asset load lỗi
/// (hiếm: sai pubspec hoặc file bị xoá). Nhờ vậy flow khai triệu chứng
/// không bao giờ trắng màn hình.
List<TriageQuestion> fallbackTriageQuestions() => const [
      TriageQuestion(
        id: 'route',
        text: 'Đường tiếp xúc?',
        type: 'choice',
        options: ['Ăn/uống', 'Da', 'Mắt', 'Hô hấp'],
      ),
      TriageQuestion(
        id: 'vomiting',
        text: 'Có nôn hoặc buồn nôn không?',
        type: 'yesno',
        mapsTo: ['nôn', 'buồn_nôn'],
      ),
      TriageQuestion(
        id: 'breath',
        text: 'Có khó thở hoặc ho không?',
        type: 'yesno',
        mapsTo: ['khó_thở', 'ho'],
      ),
      TriageQuestion(
        id: 'burn',
        text: 'Có bỏng rát ở da hoặc mắt không?',
        type: 'yesno',
        mapsTo: ['bỏng_rát_miệng', 'sặc'],
      ),
      TriageQuestion(
        id: 'eyes',
        text: 'Có chảy nước mắt không?',
        type: 'yesno',
        mapsTo: ['chảy_nước_mắt'],
      ),
      TriageQuestion(
        id: 'sweat',
        text: 'Có đổ mồ hôi nhiều hoặc mệt lả không?',
        type: 'yesno',
        mapsTo: ['đổ_mồ_hôi', 'mệt_mỏi'],
      ),
      TriageQuestion(
        id: 'jaundice',
        text: 'Có vàng da không?',
        type: 'yesno',
        mapsTo: ['vàng_da'],
      ),
      TriageQuestion(
        id: 'drowsy',
        text: 'Có ngủ lịm hoặc hôn mê không?',
        type: 'yesno',
        mapsTo: ['hôn_mê'],
      ),
    ];
