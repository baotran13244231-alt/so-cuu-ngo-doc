/// M1 — Model dữ liệu cho PoisonHelp.
///
/// Schema JSON là hợp đồng giữa đội code (M1/M4/M5) và đội wiki (M7).
/// Không đổi tên enum/trường ở đây khi chưa báo người điều phối.
library;

/// Mức độ nguy hiểm — từ vựng cố định trong `assets/poisons/*.json`.
enum Severity { nhe, nang, nguyhip }

/// Đường phơi nhiễm — từ vựng cố định trong `assets/poisons/*.json`.
enum RouteType { da, mat, hohap, anuong, tiem }

/// Một chất độc / tác nhân trong wiki.
class Toxin {
  final String id;
  final String name;
  final String category;
  final List<String> aliases;
  final String description;
  final List<RouteType> routes;
  /// Nguyên nhân / cơ chế (nếu wiki có ghi).
  final String cause;

  /// Triệu chứng chung do wiki liệt kê (khác early/severe).
  final List<String> symptoms;

  /// Chẩn đoán tại cơ sở y tế — thông tin tham khảo cho bác sĩ.
  final String diagnosis;

  final List<String> earlySymptoms;
  final List<String> severeSymptoms;
  final List<String> firstAid;
  final List<String> avoid;
  final String antidote;

  /// Bắt buộc: giáo trình/y văn do đội wiki ghi. Rỗng → hiện "Chưa ghi nguồn".
  final String source;
  final Severity severity;

  /// true = TUYỆT ĐỐI không gây nôn cho chất này (acid/kiềm/dung môi...).
  final bool neverInduceVomiting;

  const Toxin({
    required this.id,
    required this.name,
    required this.category,
    required this.aliases,
    required this.description,
    required this.routes,
    required this.earlySymptoms,
    required this.severeSymptoms,
    required this.firstAid,
    required this.avoid,
    required this.antidote,
    required this.source,
    required this.severity,
    this.neverInduceVomiting = false,
    this.cause = '',
    this.symptoms = const [],
    this.diagnosis = '',
  });

  /// Parse dung sai: thiếu trường tùy chọn → mặc định, KHÔNG ném exception.
  /// Chỉ `id`, `name`, `category` là bắt buộc (thiếu thì coi là dữ liệu hỏng).
  factory Toxin.fromJson(Map<String, dynamic> j) {
    RouteType parseRoute(String s) => RouteType.values
        .firstWhere((e) => e.name == s, orElse: () => RouteType.anuong);
    Severity parseSeverity(String? s) => Severity.values
        .firstWhere((e) => e.name == s, orElse: () => Severity.nhe);

    final rawSource = j['source'];
    final source = (rawSource is String ? rawSource.trim() : '');
    final rawRoutes = j['routes'] as List? ?? const [];

    return Toxin(
      id: j['id'] as String,
      name: j['name'] as String,
      category: j['category'] as String,
      aliases: List<String>.unmodifiable(
        List<String>.from(j['aliases'] as List? ?? const []),
      ),
      description: j['description'] as String? ?? '',
      cause: j['cause'] as String? ?? '',
      symptoms: List<String>.unmodifiable(
        List<String>.from(j['symptoms'] as List? ?? const []),
      ),
      diagnosis: j['diagnosis'] as String? ?? '',
      routes: List<RouteType>.unmodifiable(
        rawRoutes.map((e) => parseRoute(e is String ? e : '$e')),
      ),
      earlySymptoms: List<String>.unmodifiable(
        List<String>.from(j['earlySymptoms'] as List? ?? const []),
      ),
      severeSymptoms: List<String>.unmodifiable(
        List<String>.from(j['severeSymptoms'] as List? ?? const []),
      ),
      firstAid: List<String>.unmodifiable(
        List<String>.from(j['firstAid'] as List? ?? const []),
      ),
      avoid: List<String>.unmodifiable(
        List<String>.from(j['avoid'] as List? ?? const []),
      ),
      antidote: j['antidote'] as String? ?? '',
      source: source.isEmpty ? 'Chưa ghi nguồn' : source,
      severity: parseSeverity(
        j['severity'] is String ? j['severity'] as String : null,
      ),
      neverInduceVomiting: j['neverInduceVomiting'] == true,
    );
  }
}

/// Một câu trả lời trong flow hỏi triệu chứng (M5).
class TriageAnswer {
  final String symptomId;
  final bool yes;

  const TriageAnswer(this.symptomId, this.yes);
}

/// Kết quả phân loại sơ bộ: danh sách ứng viên + điểm + cờ cấp cứu.
class TriageResult {
  final List<Toxin> candidates;
  final List<double> scores;

  /// Số triệu chứng trong wiki của chất đó khớp với câu trả lời "có".
  /// Đây là **bằng chứng đếm được** — hiển thị cho người dùng thay cho "xác suất".
  final List<int> hits;

  /// Tổng số dấu hiệu người dùng đã khai "có" (mẫu số của [hits]).
  final int answeredCount;

  final bool needsEmergency;

  const TriageResult(
    this.candidates,
    this.scores,
    this.needsEmergency, {
    this.hits = const [],
    this.answeredCount = 0,
  });
}

/// Một ca phơi nhiễm đã ghi lại trong lịch sử máy (M6).
/// Một mốc trong ca: 'Nôn', 'Khó thở', 'Gọi 115', 'Đã rửa mắt 15 phút'…
class CaseEvent {
  final DateTime at;
  final String label;

  const CaseEvent({required this.at, required this.label});

  factory CaseEvent.fromJson(Map<String, dynamic> j) => CaseEvent(
        at: DateTime.tryParse(j['at'] as String? ?? '') ?? DateTime.now(),
        label: j['label'] as String? ?? '',
      );

  Map<String, dynamic> toJson() =>
      {'at': at.toIso8601String(), 'label': label};
}

class ExposureCase {
  final String id;
  final DateTime created;
  final String? toxinId;
  final String toxinName;

  /// Tóm tắt một dòng, hiện trong danh sách lịch sử.
  final String summary;

  /// Triệu chứng người dùng khai / ghi nhận được.
  final List<String> symptoms;

  /// Các bước sơ cứu đã làm (từ checklist "Đang sơ cứu").
  final List<String> firstAidDone;

  /// Tên file ảnh trong `<appDocs>/case_images/` — KHÔNG lưu đường dẫn tuyệt đối.
  final List<String> images;

  final String notes;

  /// Diễn biến theo giờ — dùng cho phiếu in và QR cho bác sĩ.
  final List<CaseEvent> timeline;

  const ExposureCase({
    required this.id,
    required this.created,
    this.toxinId,
    this.toxinName = '',
    required this.summary,
    this.symptoms = const [],
    this.firstAidDone = const [],
    this.images = const [],
    this.notes = '',
    this.timeline = const [],
  });

  ExposureCase copyWith({List<CaseEvent>? timeline, String? notes}) => ExposureCase(
        id: id,
        created: created,
        toxinId: toxinId,
        toxinName: toxinName,
        summary: summary,
        symptoms: symptoms,
        firstAidDone: firstAidDone,
        images: images,
        notes: notes ?? this.notes,
        timeline: timeline ?? this.timeline,
      );

  /// Parse dung sai: ca lưu từ bản cũ (chỉ 4 trường) vẫn đọc được.
  factory ExposureCase.fromJson(Map<String, dynamic> j) {
    List<String> strList(Object? v) => List<String>.unmodifiable(
          List<String>.from(v is List ? v.whereType<String>() : const []),
        );
    return ExposureCase(
      id: j['id'] as String? ?? '',
      created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
      toxinId: j['toxinId'] as String?,
      toxinName: j['toxinName'] as String? ?? '',
      summary: j['summary'] as String? ?? '',
      symptoms: strList(j['symptoms']),
      firstAidDone: strList(j['firstAidDone']),
      images: strList(j['images']),
      notes: j['notes'] as String? ?? '',
      timeline: List<CaseEvent>.unmodifiable(
        (j['timeline'] is List ? j['timeline'] as List : const [])
            .whereType<Map>()
            .map((e) => CaseEvent.fromJson(Map<String, dynamic>.from(e))),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'created': created.toIso8601String(),
        'toxinId': toxinId,
        'toxinName': toxinName,
        'summary': summary,
        'symptoms': symptoms,
        'firstAidDone': firstAidDone,
        'images': images,
        'notes': notes,
        'timeline': [for (final e in timeline) e.toJson()],
      };
}
