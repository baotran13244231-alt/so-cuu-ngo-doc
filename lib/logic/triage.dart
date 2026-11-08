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

  /// Trần mẫu số khi chấm điểm — xem giải thích ở [run].
  static const int _denomCap = 5;

  /// Chấm điểm overlap:
  /// - triệu chứng **sớm** khớp và được trả lời "có"  → +1
  /// - triệu chứng **nặng** khớp và được trả lời "có"  → +2 (nguy hiểm hơn)
  /// - triệu chứng **sớm** của chất đó bị trả lời "không" → -0.5
  ///
  /// So khớp theo **cụm từ** chứ không phải chuỗi tuyệt đối: câu trả lời
  /// "co giật" khớp với wiki ghi "co giật từng cơn tái diễn". Nhờ vậy wiki
  /// mô tả chi tiết (258 cách viết khác nhau) vẫn dùng được với bộ câu hỏi.
  ///
  /// Điểm chia cho `min(early.length + severe.length, _denomCap)` để chất có ít
  /// triệu chứng không bị xếp sau chất liệt kê dài dòng. **Chặn trần mẫu số**
  /// (đo trên 6 ca mẫu: tổng hạng chất đúng 89 → 53) vì chất được mô tả 17
  /// triệu chứng sẽ vĩnh viễn thua chất chỉ ghi 5 triệu chứng nếu chia hết —
  /// trong khi việc wiki ghi *thêm* triệu chứng hiếm không làm chất đó kém
  /// khớp hơn. Chỉ giữ chất có điểm > 0.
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

    final scored = <(double, int, Toxin)>[];
    for (final t in toxins) {
      final earlyHits = t.earlySymptoms.where((s) => _hit(s, yes)).length;
      final severeHits = t.severeSymptoms.where((s) => _hit(s, yes)).length;
      if (earlyHits == 0 && severeHits == 0) continue;
      final contradicts = t.earlySymptoms.where((s) => _hit(s, no)).length;
      final denom = t.earlySymptoms.length + t.severeSymptoms.length;
      final denomCapped = denom < _denomCap ? denom : _denomCap;
      final score = denomCapped == 0
          ? 0.0
          : (earlyHits + 2.0 * severeHits - 0.5 * contradicts) / denomCapped;
      if (score > 0) scored.add((score, earlyHits + severeHits, t));
    }

    // Sắp theo điểm rồi theo số dấu hiệu khớp — điểm và hits không bị lệch thứ tự.
    scored.sort((a, b) {
      final byScore = b.$1.compareTo(a.$1);
      return byScore != 0 ? byScore : b.$2.compareTo(a.$2);
    });

    return TriageResult(
      List<Toxin>.unmodifiable(scored.map((e) => e.$3)),
      List<double>.unmodifiable(scored.map((e) => e.$1)),
      severeAll.any((s) => _hit(s, yes)),
      hits: List<int>.unmodifiable(scored.map((e) => e.$2)),
      answeredCount: yes.length,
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

  /// Chọn các câu hỏi **đặc thù** đáng hỏi thêm, dựa trên danh sách chất đang
  /// nghi ngờ (kết quả sau các câu chung).
  ///
  /// Một câu được chọn khi có ít nhất một chất trong [candidates] mang triệu
  /// chứng mà câu đó hỏi. Thứ tự ưu tiên: **câu khớp càng ít chất càng được
  /// hỏi trước** — câu càng "hẹp" thì khả năng phân biệt càng cao
  /// (vd "đồng tử co nhỏ" chỉ gặp ở nhóm phospho hữu cơ / chất độc thần kinh).
  ///
  /// Trả về tối đa [max] câu; danh sách rỗng nghĩa là không cần hỏi thêm.
  List<TriageQuestion> relevantSpecific(
    List<Toxin> candidates,
    List<TriageQuestion> specific, {
    int max = 6,
  }) {
    if (candidates.isEmpty || specific.isEmpty) return const [];
    final scored = <MapEntry<TriageQuestion, int>>[];
    for (final q in specific) {
      if (q.mapsTo.isEmpty) continue;
      var inCandidates = 0;
      for (final t in candidates) {
        if (_toxinHasSignal(t, q.mapsTo)) inCandidates++;
      }
      if (inCandidates == 0) continue;
      scored.add(MapEntry(q, inCandidates));
    }
    scored.sort((a, b) => a.value.compareTo(b.value)); // hẹp trước
    return List<TriageQuestion>.unmodifiable(
      scored.take(max).map((e) => e.key),
    );
  }

  bool _toxinHasSignal(Toxin t, List<String> mapped) {
    if (mapped.isEmpty) return false;
    for (final s in t.earlySymptoms) {
      if (_hit(s, mapped)) return true;
    }
    for (final s in t.severeSymptoms) {
      if (_hit(s, mapped)) return true;
    }
    return false;
  }

  /// Tách cụm từ thành tập từ, **bỏ qua dấu câu và ngoặc**.
  ///
  /// Bản cũ chỉ đổi khoảng trắng thành `_` nên wiki ghi
  /// `co đồng tử (đồng tử co nhỏ)` sẽ sinh token `(đồng` và `nhỏ)` — câu hỏi
  /// "đồng tử co nhỏ" không khớp được. Tách theo mọi ký tự không phải chữ/số
  /// giúp `co đồng tử (đồng tử co nhỏ)` ⊇ `{đồng, tử, co, nhỏ}`.
  Set<String> _tokens(String s) => s
      .toLowerCase()
      .split(RegExp(r'[^\p{L}\p{N}]+', unicode: true))
      .where((w) => w.isNotEmpty)
      .toSet();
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

  /// `general` = hỏi cho mọi ca; `specific` = câu đặc thù, chỉ hỏi khi các
  /// chất đang nghi ngờ thật sự có dấu hiệu đó (xem
  /// [TriageEngine.relevantSpecific]) để không kéo dài flow khẩn cấp.
  final String group;

  const TriageQuestion({
    required this.id,
    required this.text,
    required this.type,
    this.options = const [],
    this.mapsTo = const [],
    this.group = 'general',
  });

  bool get isChoice => type == 'choice';
  bool get isSpecific => group == 'specific';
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
      group: raw['group'] == 'specific' ? 'specific' : 'general',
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
