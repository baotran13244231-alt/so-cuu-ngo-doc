import '../data/models.dart';

/// Nhóm chất mà nôn ra sẽ gây bỏng thực quản lần hai hoặc sặc vào phổi
/// (viêm phổi hoá chất) — TUYỆT ĐỐI không gây nôn.
///
/// Đây là lớp chặn an toàn, độc lập với nội dung wiki: kể cả khi đội wiki
/// quên ghi trong `firstAid`, app vẫn cảnh báo.
const List<String> _burnHazardKeywords = [
  'acid',
  'axit',
  'kiềm',
  'kềm',
  'xăng',
  'dầu hoả',
  'dầu hỏa',
  'dầu',
  'dung môi',
  'tẩy',
  'clo',
  'hydrocarbon',
  'phenol',
  'formaldehyde',
  'formalin',
  'thuỷ ngân',
  'thủy ngân',
  'chì',
];

/// Trả lý do KHÔNG được gây nôn, hoặc `null` nếu không thuộc nhóm nguy hiểm.
String? noInduceVomitingReason(Toxin t) {
  if (t.neverInduceVomiting) {
    return 'Chất này gây bỏng hoặc sặc vào phổi nếu nôn ra.';
  }
  final hay = '${t.name} ${t.category} ${t.aliases.join(' ')}'.toLowerCase();
  if (_burnHazardKeywords.any(hay.contains)) {
    return 'Chất này gây bỏng hoặc sặc vào phổi nếu nôn ra.';
  }
  return null;
}

/// Câu hiển thị trên banner đỏ — ngắn, in hoa phần cảnh báo.
String noInduceVomitingBanner(Toxin t) {
  final reason = noInduceVomitingReason(t);
  if (reason == null) return '';
  return 'KHÔNG GÂY NÔN. $reason';
}
