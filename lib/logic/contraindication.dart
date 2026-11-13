import '../data/models.dart';

/// Cảnh báo gây nôn theo "Phân loại các trường hợp có thể / không được gây nôn
/// khi ngộ độc" (bản nội bộ PoisonHelp, 12/11/2026) — mục 1, 6 và 8.
///
/// Quy tắc của tờ:
///  - Mọi mục ngộ độc đường uống: mặc định "Không tự gây nôn".
///  - Có `hohap`/`da`/`mat`/`tiem`: thêm "Gây nôn không xử lý được đường phơi
///    nhiễm này".
///  - Tên hoặc mô tả có acid, kiềm, ăn mòn, xăng dầu, hydrocarbon, dung môi,
///    co giật, hôn mê, lơ mơ, suy hô hấp: "Tuyệt đối không gây nôn".
///
/// Không có chất nào trả về "được phép gây nôn".
class VomitWarning {
  /// true = mức "tuyệt đối không".
  final bool absolute;
  final String headline;
  final String detail;

  const VomitWarning(this.absolute, this.headline, this.detail);
}

/// Danh sách từ khóa đúng theo tờ phân loại, mục 8.
const List<String> _absoluteKeywords = [
  'acid',
  'axit',
  'kiềm',
  'kềm',
  'ăn mòn',
  'xăng',
  'dầu',
  'hydrocarbon',
  'dung môi',
  'co giật',
  'hôn mê',
  'lơ mơ',
  'suy hô hấp',
];

/// Đường phơi nhiễm mà gây nôn không loại bỏ được chất độc.
const List<RouteType> _nonOralRoutes = [
  RouteType.hohap,
  RouteType.da,
  RouteType.mat,
  RouteType.tiem,
];

const String _base =
    'Không móc họng, không dùng thuốc hoặc mẹo dân gian để gây nôn. '
    'Gọi 115 hoặc trung tâm chống độc để được hướng dẫn.';
const String _routeNote = ' Gây nôn không xử lý được đường phơi nhiễm này.';

/// Luôn trả cảnh báo — không có trường hợp nào được phép gây nôn tại nhà.
VomitWarning vomitWarning(Toxin t) {
  final hay = '${t.name} ${t.category} ${t.description} '
      '${t.aliases.join(' ')}'.toLowerCase();
  final isAbsolute =
      t.neverInduceVomiting || _absoluteKeywords.any(hay.contains);
  final detail =
      t.routes.any(_nonOralRoutes.contains) ? '$_base$_routeNote' : _base;

  return VomitWarning(
    isAbsolute,
    isAbsolute ? 'TUYỆT ĐỐI KHÔNG GÂY NÔN' : 'KHÔNG TỰ GÂY NÔN',
    detail,
  );
}

/// Lý do hiển thị trên banner. Luôn khác `null` sau khi áp tờ phân loại.
String? noInduceVomitingReason(Toxin t) => vomitWarning(t).detail;

/// Câu hiển thị đầy đủ trên banner đỏ.
String noInduceVomitingBanner(Toxin t) {
  final w = vomitWarning(t);
  return '${w.headline}. ${w.detail}';
}
