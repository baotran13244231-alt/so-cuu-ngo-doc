import 'dart:typed_data';

import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../data/models.dart';
import 'case_report.dart';

String _fileName(ExposureCase c) {
  String two(int v) => v.toString().padLeft(2, '0');
  final d = c.created;
  return 'phieu-ca-${d.year}${two(d.month)}${two(d.day)}-${two(d.hour)}${two(d.minute)}.pdf';
}

/// Chia sẻ phiếu PDF qua Zalo/Messenger/Email/Drive… (share sheet hệ thống).
Future<void> shareCase(ExposureCase c) async {
  final Uint8List bytes = await buildCasePdf(c);
  final file = XFile.fromData(
    bytes,
    mimeType: 'application/pdf',
    name: _fileName(c),
  );
  await SharePlus.instance.share(
    ShareParams(
      files: [file],
      subject: 'Phiếu ca phơi nhiễm — PoisonHelp',
      text: 'Phiếu ca phơi nhiễm gửi nhân viên y tế.',
    ),
  );
}

/// Mở hộp thoại in của hệ thống (máy in hoặc "Lưu thành PDF").
Future<void> printCase(ExposureCase c) async {
  final bytes = await buildCasePdf(c);
  await Printing.layoutPdf(onLayout: (_) async => bytes, name: _fileName(c));
}
