import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/home_widget.dart';
import 'package:poison_help/data/models.dart';

void main() {
  test('nhãn widget: tên chất + ngày giờ', () {
    final c = ExposureCase(
      id: '1',
      created: DateTime(2026, 11, 6, 1, 45),
      toxinName: 'Cloramin B',
      summary: 'uống nhầm',
    );
    expect(formatWidgetLabel(c), 'Cloramin B · 06/11 01:45');
  });

  test('không có tên chất → dùng tóm tắt', () {
    final c = ExposureCase(
      id: '2',
      created: DateTime(2026, 1, 2, 9, 5),
      summary: 'Uống nhầm thuốc chuột',
    );
    expect(formatWidgetLabel(c), 'Uống nhầm thuốc chuột · 02/01 09:05');
  });

  test('rỗng hết → nhãn mặc định, không ném lỗi', () {
    final c = ExposureCase(id: '3', created: DateTime(2026, 1, 2), summary: '');
    expect(formatWidgetLabel(c), contains('Ca phơi nhiễm'));
  });
}
