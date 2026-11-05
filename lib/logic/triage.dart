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
  /// So khớp theo **cụm từ** chứ không phải chuỗi tuyệt đối: câu trả lời
  /// "co giật" khớp với wiki ghi "co giật từng cơn tái diễn". Nhờ vậy wiki
  /// mô tả chi tiết (258 cách viết khác nhau) vẫn dùng được với 16 câu hỏi.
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
    final yes = answers.where((a) => a.yes).map((a) => a.symptomId).toList();
    final no = answers.where((a) => !a.yes).map((a) => a.symptomId).toList();
    final severeAll = toxins.expand((t) => t.severeSymptoms).toList();

    final scored = <MapEntry<Toxin, double>>[];
    for (final t in toxins) {
      final earlyHits = t.earlySymptoms.where((s) => _hit(s, yes)).length;
      final severeHits = t.severeSymptoms.where((s) => _hit(s, yes)).length;
      if (earlyHits == 0 && severeHits == 0) continue;
      final contradicts = t.earlySymptoms.where((s) => _hit(s, no)).length;
      final denom = t.earlySymptoms.length + t.severeSymptoms.length;
      final score = denom == 0
          ? 0.0
          : (earlyHits + 2.0 * severeHits - 0.5 * contradicts) / denom;
      if (score > 0) scored.add(MapEntry(t, score));
    }

    scored.sort((a, b) => b.value.compareTo(a.value));

    return TriageResult(
      List<Toxin>.unmodifiable(scored.map((e) => e.key)),
      List<double>.unmodifiable(scored.map((e) => e.value)),
      severeAll.any((s) => _hit(s, yes)),
    );
  }

  /// Một triệu chứng trong wiki được coi là khớp khi **tập từ** của nó và của
  /// câu trả lời lồng nhau (vd `co_giật` ⊂ `co_giật_từng_cơn_tái_diễn`),
  /// hoặc trùng nhau.
  bool _hit(String symptom, List<String> answered) {
    final st = _tokens(symptom);
    if (st.isEmpty) return false;
    for (final a in answered) {
      final at = _tokens(a);
      if (at.isEmpty) continue;
      if (st.containsAll(at) || at.containsAll(st)) return true;
    }
    return false;
  }

  Set<String> _tokens(String s) =>
      slugify(s).split('_').where((w) => w.isNotEmpty).toSet();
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
