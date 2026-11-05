import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/logic/gemini_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

Toxin _toxin(
  String id,
  String name, {
  List<String> aliases = const [],
  String description = '',
  List<String> firstAid = const ['Rửa sạch vùng tiếp xúc'],
  List<String> avoid = const [],
  String antidote = '',
}) {
  return Toxin(
    id: id,
    name: name,
    category: 'Hóa chất',
    aliases: aliases,
    description: description,
    routes: const [RouteType.anuong, RouteType.da],
    earlySymptoms: const [],
    severeSymptoms: const [],
    firstAid: firstAid,
    avoid: avoid,
    antidote: antidote,
    source: 'Giáo trình thử',
    severity: Severity.nang,
  );
}

final List<Toxin> _toxins = [
  _toxin(
    'cloramin',
    'Cloramin B',
    aliases: const ['nước tẩy clo', 'tẩy clo'],
    description: 'Hóa chất khử trùng, uống nhầm gây bỏng miệng và dạ dày.',
    firstAid: const ['Xả nước sạch vào miệng', 'KHÔNG gây nôn'],
    avoid: const ['Không gây nôn'],
  ),
  _toxin(
    'paracetamol',
    'Paracetamol',
    aliases: const ['acetaminophen'],
    description: 'Thuốc giảm đau hạ sốt, quá liều gây suy gan.',
    antidote: 'N-acetylcysteine',
  ),
  _toxin(
    'la-ngon',
    'Lá ngón',
    aliases: const ['ngón độc'],
    description: 'Cây rừng chứa alkaloid, ăn nhầm gây co giật.',
  ),
  _toxin(
    'thuoc-chuot',
    'Thuốc diệt chuột',
    description: 'Chất chống đông, chảy máu kéo dài.',
  ),
  _toxin(
    'con-day',
    'Côn trùng đốt',
    description: 'Vết đốt gây sưng, sốc phản vệ.',
  ),
  _toxin(
    'ruou',
    'Cồn ethanol',
    description: 'Uống nhiều gây hôn mê, hạ đường huyết.',
  ),
  _toxin(
    'khi-gas',
    'Khí gas',
    description: 'Hít phải gây đau đầu, ngạt thở.',
  ),
  _toxin(
    'phan-bon',
    'Phân bón NPK',
    description: 'Nitrat, uống nhầm gây tím tái.',
  ),
  _toxin(
    'xit-axit',
    'Axit mạnh',
    description: 'Bỏng thực quản khi uống nhầm.',
  ),
];

void main() {
  group('fold', () {
    test('bỏ dấu tiếng Việt và hạ chữ thường', () {
      expect(GeminiService.fold('Nước TẨY Clo'), 'nuoc tay clo');
      expect(GeminiService.fold('Độc tố'), 'doc to');
    });
  });

  group('pickRelevant', () {
    test('khớp từ khóa không dấu vẫn chọn đúng chất', () {
      final picked = GeminiService.pickRelevant('uong nham nuoc tay clo', _toxins);
      expect(picked.first.id, 'cloramin');
      expect(picked.length, lessThanOrEqualTo(kMaxContextToxins));
    });

    test('khớp có dấu chọn đúng chất paracetamol', () {
      final picked =
          GeminiService.pickRelevant('Uống quá liều paracetamol thì sao?', _toxins);
      expect(picked.first.id, 'paracetamol');
    });

    test('ưu tiên khớp tên hơn khớp mô tả', () {
      final list = [
        _toxin('a', 'Chất A', description: 'có nhắc paracetamol trong mô tả'),
        _toxin('b', 'Paracetamol', description: 'thuốc giảm đau'),
      ];
      final picked = GeminiService.pickRelevant('paracetamol', list);
      expect(picked.first.id, 'b');
    });

    test('giới hạn top-k ≤ 8 khi nhiều chất cùng khớp', () {
      final list = List.generate(
        12,
        (i) => _toxin('t$i', 'Chất $i', description: 'hóa chất công nghiệp'),
      );
      final picked = GeminiService.pickRelevant('hóa chất công nghiệp', list);
      expect(picked.length, kMaxContextToxins);
      expect(picked, isNot(list));
    });

    test('không khớp gì → vẫn trả ngữ cảnh có giới hạn, không rỗng', () {
      final picked = GeminiService.pickRelevant('zzz qqq', _toxins);
      expect(picked, isNotEmpty);
      expect(picked.length, lessThanOrEqualTo(kMaxContextToxins));
    });

    test('danh sách rỗng → trả rỗng, không lỗi', () {
      expect(GeminiService.pickRelevant('tẩy clo', const []), isEmpty);
    });
  });

  group('buildRequestBody', () {
    final body = GeminiService.buildRequestBody(
      question: 'Uống nhầm nước tẩy clo phải làm gì?',
      context: '- Cloramin B: hóa chất khử trùng',
      history: const [
        {'role': 'user', 'text': 'Xin chào'},
        {'role': 'model', 'text': 'Chào bạn'},
        {'role': 'system', 'text': 'phải bị bỏ'},
        {'role': 'user', 'text': '   '},
      ],
    );

    test('system prompt nằm trong system_instruction, không nằm trong contents', () {
      final sys = body['system_instruction'] as Map<String, dynamic>;
      final parts = sys['parts'] as List;
      expect((parts.first as Map)['text'], contains('Cloramin B'));

      final contents = body['contents'] as List;
      final allText = contents
          .map((c) => ((c as Map)['parts'] as List).first['text'])
          .join(' ');
      expect(allText, isNot(contains('Bạn là trợ lý')));
      expect(allText, isNot(contains('phải bị bỏ')));
    });

    test('contents chỉ gồm lượt hợp lệ + câu hỏi cuối', () {
      final contents = body['contents'] as List;
      expect(contents.length, 3);
      expect((contents.last as Map)['role'], 'user');
      expect(
        ((contents.last as Map)['parts'] as List).first['text'],
        'Uống nhầm nước tẩy clo phải làm gì?',
      );
      expect((contents[1] as Map)['role'], 'model');
    });

    test('có đủ safetySettings và generationConfig theo spec', () {
      expect((body['safetySettings'] as List).length, 4);
      final gen = body['generationConfig'] as Map;
      expect(gen['temperature'], 0.2);
      expect(gen['maxOutputTokens'], 1024);
      // Gemini 3 là model suy luận: phải tắt thinking, nếu không phần "suy nghĩ"
      // ăn hết token và câu trả lời bị cắt sau ~1,5 dòng.
      expect((gen['thinkingConfig'] as Map)['thinkingBudget'], 0);
    });
  });

  group('buildSystemPrompt', () {
    test('chứa ngữ cảnh, quy tắc gọi 115 và tiếng Việt', () {
      final p = GeminiService.buildSystemPrompt('- Cloramin B: xả nước');
      expect(p, contains('Cloramin B'));
      expect(p, contains('115'));
      expect(p, contains('tiếng Việt'));
      expect(p, contains('Không bịa'));
      expect(p, contains('5 câu'));
    });
  });

  group('hasNetwork', () {
    test('none → offline', () {
      expect(
        GeminiService.hasNetwork(const [ConnectivityResult.none]),
        isFalse,
      );
      expect(GeminiService.hasNetwork(const []), isFalse);
    });

    test('wifi/mobile → online', () {
      expect(GeminiService.hasNetwork(const [ConnectivityResult.wifi]), isTrue);
      expect(
        GeminiService.hasNetwork(
          const [ConnectivityResult.none, ConnectivityResult.mobile],
        ),
        isTrue,
      );
    });
  });
}
