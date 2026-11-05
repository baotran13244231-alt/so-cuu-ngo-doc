@Tags(['live'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/logic/gemini_service.dart';

/// Test gọi Gemini THẬT — không chạy trong CI, chạy tay:
///   flutter test test/gemini_live_test.dart --run-skipped --dart-define=GEMINI_API_KEY=KEY
/// Mục đích: bắt lỗi "trả lời bị cắt sau 1,5 dòng" (thinking token ăn hết budget).
void main() {
  test('live: câu trả lời đủ dài, không bị cắt vì thinking', () async {
    final svc = GeminiService(const <Toxin>[]);
    final answer = await svc.ask('Tôi uống nhầm nước tẩy clo, phải làm gì?');

    // ignore: avoid_print
    print('--- ANSWER (${answer.length} ký tự) ---\n$answer');

    expect(answer, isNot(contains('chưa cấu hình')));
    expect(answer.length, greaterThan(150),
        reason: 'Câu trả lời quá ngắn = thinking ăn hết maxOutputTokens');
    expect(answer, contains('115'));
  }, timeout: const Timeout(Duration(seconds: 90)));
}
