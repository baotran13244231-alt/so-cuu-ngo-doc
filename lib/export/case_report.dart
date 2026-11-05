import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/case_images.dart';
import '../data/models.dart';

/// Dựng "Phiếu ca phơi nhiễm" A5 để đưa nhân viên y tế.
///
/// Font NotoSans được nhúng vì font mặc định của gói `pdf` không có dấu
/// tiếng Việt — thiếu font là chữ ra "So cuu ngo doc".
Future<Uint8List> buildCasePdf(ExposureCase c) async {
  final regular =
      pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSans-Regular.ttf'));
  final bold =
      pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSans-Bold.ttf'));

  final doc = pw.Document(
    theme: pw.ThemeData.withFont(base: regular, bold: bold),
    title: 'Phiếu ca phơi nhiễm ${c.id}',
  );

  final images = <pw.ImageProvider>[];
  for (final name in c.images) {
    final f = await CaseImages.file(name);
    if (f == null) continue;
    try {
      images.add(pw.MemoryImage(await f.readAsBytes()));
    } catch (_) {
      // Ảnh hỏng → bỏ qua, không làm hỏng cả phiếu.
    }
  }

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a5,
      margin: const pw.EdgeInsets.all(24),
      build: (ctx) => [
        pw.Container(
          padding: const pw.EdgeInsets.only(bottom: 8),
          decoration: const pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide(width: 2, color: PdfColors.red800)),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('PHIẾU CA PHƠI NHIỄM',
                  style: pw.TextStyle(
                      fontSize: 14, fontWeight: pw.FontWeight.bold)),
              pw.Text('PoisonHelp', style: const pw.TextStyle(fontSize: 10)),
            ],
          ),
        ),
        pw.SizedBox(height: 12),
        _field('Chất nghi ngờ',
            c.toxinName.isNotEmpty ? c.toxinName : 'Chưa xác định'),
        _field('Thời điểm', _fmtTime(c.created)),
        if (c.summary.isNotEmpty) _field('Tóm tắt', c.summary),
        _field('Triệu chứng',
            c.symptoms.isEmpty ? 'Chưa ghi nhận' : c.symptoms.join(', ')),
        _field('Đã sơ cứu',
            c.firstAidDone.isEmpty ? 'Chưa ghi nhận' : c.firstAidDone.join('; ')),
        if (c.notes.isNotEmpty) _field('Ghi chú', c.notes),
        if (images.isNotEmpty) ...[
          pw.SizedBox(height: 10),
          pw.Text('Ảnh đính kèm',
              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final img in images)
                pw.Container(
                  width: 120,
                  height: 120,
                  child: pw.Image(img, fit: pw.BoxFit.cover),
                ),
            ],
          ),
        ],
        pw.SizedBox(height: 16),
        pw.Container(
          padding: const pw.EdgeInsets.all(8),
          decoration: pw.BoxDecoration(
            color: PdfColors.orange50,
            borderRadius: pw.BorderRadius.circular(4),
          ),
          child: pw.Text(
            'Phiếu do ứng dụng tạo từ thông tin người bệnh/người nhà khai. '
            'Không thay thế chẩn đoán và xét nghiệm của nhân viên y tế. '
            'Nếu đang nguy kịch: gọi 115.',
            style: const pw.TextStyle(fontSize: 8.5),
          ),
        ),
      ],
      footer: (ctx) => pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text('Mã ca: ${c.id}', style: const pw.TextStyle(fontSize: 8)),
          pw.Text('Trang ${ctx.pageNumber}/${ctx.pagesCount}',
              style: const pw.TextStyle(fontSize: 8)),
        ],
      ),
    ),
  );

  return doc.save();
}

pw.Widget _field(String label, String value) => pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(label.toUpperCase(),
              style: pw.TextStyle(
                  fontSize: 8,
                  color: PdfColors.grey700,
                  fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 2),
          pw.Text(value, style: const pw.TextStyle(fontSize: 11)),
        ],
      ),
    );

String _fmtTime(DateTime t) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(t.hour)}:${two(t.minute)} ngày ${two(t.day)}/${two(t.month)}/${t.year}';
}
