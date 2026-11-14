import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../data/models.dart';

/// Số chất độc tối đa ghép vào prompt (giữ token thấp khi wiki lớn).
const int kMaxContextToxins = 8;

/// Số lần thử lại sau lần gọi đầu (tổng cộng 3 lần gọi).
const int kMaxRetries = 2;

/// Thời gian chờ tối đa cho một lần gọi Gemini.
const Duration kGeminiTimeout = Duration(seconds: 30);

/// Trợ lý hỏi đáp online (tùy chọn). KHÔNG dùng trong flow khẩn cấp.
///
/// Mọi lỗi đều trả về chuỗi tiếng Việt — không bao giờ ném exception ra UI.
class GeminiService {
  /// Danh sách model ưu tiên → dự phòng. Google khai tử gemini-2.0-flash
  /// (giờ trả 404) nên tên model phải sửa được ở một chỗ duy nhất này.
  static const List<String> models = <String>[
    'gemini-3-flash-preview',
    'gemini-3.1-flash-lite-preview',
  ];

  static String endpointFor(String model) =>
      'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent';

  /// Từ khóa tiếng Việt quá ngắn/phổ biến, không dùng để dò chất độc.
  static const Set<String> _stopWords = {
    'toi', 'minh', 'ban', 'cua', 'cho', 'thi', 'nhu', 'khi', 'nay', 'do',
    'giup', 'lam', 'sao', 'the', 'nao', 'phai', 'can', 'uong', 'nhung', 'voi',
    'trong', 'ngoai', 'tren', 'duoi', 'mot', 'hai', 'co', 'khong', 'hay',
    'la', 'va', 'da', 'bi', 'an',
  };

  final List<Toxin> toxins;

  GeminiService(this.toxins);

  /// Có mạng thật sự không (không tính `ConnectivityResult.none`).
  static bool hasNetwork(List<ConnectivityResult> results) {
    if (results.isEmpty) return false;
    return results.any((r) => r != ConnectivityResult.none);
  }

  /// Kiểm tra mạng hiện tại. Lỗi nền tảng → coi như có mạng để `ask`
  /// tự báo lỗi mạng chính xác hơn.
  static Future<bool> isOnline() async {
    try {
      final results = await Connectivity().checkConnectivity();
      return hasNetwork(results);
    } catch (_) {
      return true;
    }
  }

  /// Bỏ dấu tiếng Việt + hạ chữ thường để so khớp từ khóa linh hoạt
  /// ("tẩy" khớp "tay", "Paracetamol" khớp "paracetamol").
  static String fold(String s) {
    const map = {
      'à': 'a', 'á': 'a', 'ạ': 'a', 'ả': 'a', 'ã': 'a',
      'â': 'a', 'ầ': 'a', 'ấ': 'a', 'ậ': 'a', 'ẩ': 'a', 'ẫ': 'a',
      'ă': 'a', 'ằ': 'a', 'ắ': 'a', 'ặ': 'a', 'ẳ': 'a', 'ẵ': 'a',
      'è': 'e', 'é': 'e', 'ẹ': 'e', 'ẻ': 'e', 'ẽ': 'e',
      'ê': 'e', 'ề': 'e', 'ế': 'e', 'ệ': 'e', 'ể': 'e', 'ễ': 'e',
      'ì': 'i', 'í': 'i', 'ị': 'i', 'ỉ': 'i', 'ĩ': 'i',
      'ò': 'o', 'ó': 'o', 'ọ': 'o', 'ỏ': 'o', 'õ': 'o',
      'ô': 'o', 'ồ': 'o', 'ố': 'o', 'ộ': 'o', 'ổ': 'o', 'ỗ': 'o',
      'ơ': 'o', 'ờ': 'o', 'ớ': 'o', 'ợ': 'o', 'ở': 'o', 'ỡ': 'o',
      'ù': 'u', 'ú': 'u', 'ụ': 'u', 'ủ': 'u', 'ũ': 'u',
      'ư': 'u', 'ừ': 'u', 'ứ': 'u', 'ự': 'u', 'ử': 'u', 'ữ': 'u',
      'ỳ': 'y', 'ý': 'y', 'ỵ': 'y', 'ỷ': 'y', 'ỹ': 'y',
      'đ': 'd',
    };
    final lower = s.toLowerCase();
    final sb = StringBuffer();
    for (final r in lower.runes) {
      final ch = String.fromCharCode(r);
      sb.write(map[ch] ?? ch);
    }
    return sb.toString();
  }

  /// Chọn ≤ [kMaxContextToxins] chất độc liên quan nhất tới [question].
  ///
  /// Điểm: khớp tên/alias = 3, khớp mô tả = 1. Không khớp gì → lấy
  /// [kMaxContextToxins] chất đầu tiên để prompt vẫn có ngữ cảnh và
  /// không phình token.
  static List<Toxin> pickRelevant(String question, List<Toxin> all) {
    if (all.isEmpty) return const [];

    final tokens = fold(question)
        .split(RegExp(r'[^a-z0-9]+'))
        .where((w) => w.length >= 3 && !_stopWords.contains(w))
        .toSet();
    if (tokens.isEmpty) return all.take(kMaxContextToxins).toList();

    final scored = <MapEntry<Toxin, int>>[];
    for (final t in all) {
      final names = fold('${t.name} ${t.aliases.join(' ')} ${t.id}');
      final desc = fold('${t.description} ${t.firstAid.join(' ')}');
      var score = 0;
      for (final w in tokens) {
        if (names.contains(w)) {
          score += 3;
        } else if (desc.contains(w)) {
          score += 1;
        }
      }
      if (score > 0) scored.add(MapEntry(t, score));
    }

    if (scored.isEmpty) return all.take(kMaxContextToxins).toList();

    final order = {for (var i = 0; i < all.length; i++) all[i].id: i};
    scored.sort((a, b) {
      final byScore = b.value.compareTo(a.value);
      if (byScore != 0) return byScore;
      return (order[a.key.id] ?? 0).compareTo(order[b.key.id] ?? 0);
    });
    return scored.take(kMaxContextToxins).map((e) => e.key).toList();
  }

  /// Prompt hệ thống — nguồn duy nhất cho câu trả lời (không bịa).
  static String buildSystemPrompt(String context) {
    return 'Bạn là trợ lý sơ cứu ngộ độc cấp tính bằng tiếng Việt. '
        'CHỈ được dùng NGUỒN SAU, không dùng kiến thức ngoài nguồn:\n\n'
        '$context\n\n'
        'Quy tắc bắt buộc:\n'
        '1) Nếu tình trạng nguy hiểm (co giật, khó thở, hôn mê, nôn ra máu) '
        '→ nhắc gọi 115 NGAY ở câu đầu.\n'
        '2) Không bịa tên chất, liều, thuốc giải. Nếu nguồn không có → '
        'nói rõ "Nguồn hiện có chưa đề cập" và khuyên gọi 115.\n'
        '3) Trả lời ngắn gọn, tối đa 5 câu, gạch đầu dòng khi liệt kê bước '
        'sơ cứu.\n'
        '4) Không chẩn đoán, không kê đơn.\n';
  }

  /// Ghép ngữ cảnh từ danh sách chất đã chọn thành text cho prompt.
  static String buildContext(List<Toxin> picked) {
    final sb = StringBuffer();
    for (final t in picked) {
      sb.writeln('- ${t.name} (${t.id}): ${t.description}');
      if (t.aliases.isNotEmpty) {
        sb.writeln('  Tên khác: ${t.aliases.join(', ')}');
      }
      if (t.firstAid.isNotEmpty) {
        sb.writeln('  Sơ cứu: ${t.firstAid.join('; ')}');
      }
      if (t.avoid.isNotEmpty) {
        sb.writeln('  Tránh: ${t.avoid.join('; ')}');
      }
      if (t.antidote.trim().isNotEmpty) {
        sb.writeln('  Thuốc giải: ${t.antidote}');
      }
    }
    return sb.toString().trim();
  }

  /// Body REST — tách riêng để test được mà không gọi mạng.
  static Map<String, dynamic> buildRequestBody({
    required String question,
    required String context,
    List<Map<String, String>> history = const [],
  }) {
    final contents = <Map<String, dynamic>>[];
    for (final h in history) {
      final role = h['role'];
      final text = (h['text'] ?? '').trim();
      if (text.isEmpty) continue;
      if (role != 'user' && role != 'model') continue;
      contents.add({
        'role': role,
        'parts': [
          {'text': text},
        ],
      });
    }
    contents.add({
      'role': 'user',
      'parts': [
        {'text': question},
      ],
    });

    return {
      'system_instruction': {
        'parts': [
          {'text': buildSystemPrompt(context)},
        ],
      },
      'contents': contents,
      'safetySettings': const [
        {'category': 'HARM_CATEGORY_HARASSMENT', 'threshold': 'BLOCK_NONE'},
        {'category': 'HARM_CATEGORY_HATE_SPEECH', 'threshold': 'BLOCK_NONE'},
        {
          'category': 'HARM_CATEGORY_SEXUALLY_EXPLICIT',
          'threshold': 'BLOCK_NONE',
        },
        {
          'category': 'HARM_CATEGORY_DANGEROUS_CONTENT',
          'threshold': 'BLOCK_NONE',
        },
      ],
      'generationConfig': const {
        'temperature': 0.2,
        // Gemini 3 là model suy luận: nếu không tắt thinking, phần "suy nghĩ"
        // ăn hết token và câu trả lời bị cắt sau ~1,5 dòng.
        'maxOutputTokens': 1024,
        'thinkingConfig': {'thinkingBudget': 0},
      },
    };
  }

  /// Key nhúng lúc build: `--dart-define=GEMINI_API_KEY=...`.
  /// Bắt buộc với bản web vì file `.env` không được đóng gói vào build web.
  static const String _definedKey = String.fromEnvironment('GEMINI_API_KEY');

  /// Key mặc định đi kèm app (bản miễn phí). Người dùng đổi được ở Cài đặt.
  static const String kDefaultGeminiKey =
      'AQ.Ab8RN6KD3YfZj7STQGIRKdHHicc2DBHq__yxsG7LgErW5HGo1g';

  /// Ghi đè từ Cài đặt (do `main.dart` gán khi người dùng tự nhập key).
  static String customKey = '';

  /// Đọc key: key người dùng nhập → dart-define → `.env` → key mặc định.
  static String _readKey() {
    if (customKey.trim().isNotEmpty) return customKey.trim();
    if (_definedKey.trim().isNotEmpty) return _definedKey.trim();
    try {
      final env = (dotenv.maybeGet('GEMINI_API_KEY') ?? '').trim();
      if (env.isNotEmpty) return env;
    } catch (_) {
      // chưa nạp .env — rơi xuống key mặc định
    }
    return kDefaultGeminiKey;
  }

  /// Hỏi trợ lý. Luôn trả String; lỗi → câu tiếng Việt dễ hiểu.
  ///
  /// [history]: `[{'role': 'user'|'model', 'text': '...'}]` các lượt trước.
  Future<String> ask(
    String question, {
    List<Map<String, String>> history = const [],
  }) async {
    final key = _readKey();
    if (key.isEmpty) {
      return 'App chưa cấu hình API key Gemini. Bạn vẫn dùng được phần '
          'sơ cứu và tra cứu offline.';
    }

    final body = jsonEncode(
      buildRequestBody(
        question: question,
        context: buildContext(pickRelevant(question, toxins)),
        history: history,
      ),
    );

    for (final model in models) {
      for (var attempt = 0; attempt <= kMaxRetries; attempt++) {
        final isLastTry = model == models.last && attempt == kMaxRetries;
        try {
          final res = await http
              .post(
                Uri.parse('${endpointFor(model)}?key=$key'),
                headers: const {'Content-Type': 'application/json'},
                body: body,
              )
              .timeout(kGeminiTimeout);

          if (res.statusCode == 200) {
            return _parseAnswer(res.body);
          }
          if (res.statusCode == 404) {
            break; // model bị gỡ/đổi tên → thử model kế tiếp
          }
          if (res.statusCode == 429) {
            return 'Đang quá giới hạn câu hỏi. Vui lòng đợi khoảng 1 phút '
                'rồi hỏi lại.';
          }
          if (res.statusCode == 400 || res.statusCode == 403) {
            return 'API key Gemini không hợp lệ hoặc chưa bật quyền '
                '(mã ${res.statusCode}). Kiểm tra lại tệp .env.';
          }
          if (res.statusCode >= 500 && !isLastTry) {
            await Future<void>.delayed(Duration(seconds: 1 << attempt));
            continue;
          }
          if (res.statusCode >= 500) {
            break; // model đang quá tải → thử model dự phòng
          }
          return 'Dịch vụ tạm thời lỗi (mã ${res.statusCode}). '
              'Thử lại sau hoặc dùng phần sơ cứu offline.';
        } on TimeoutException {
          if (!isLastTry) {
            await Future<void>.delayed(Duration(seconds: 1 << attempt));
            continue;
          }
          break;
        } catch (_) {
          if (!isLastTry) {
            await Future<void>.delayed(Duration(seconds: 1 << attempt));
            continue;
          }
          return 'Không gửi được câu hỏi. Kiểm tra kết nối mạng rồi thử lại.';
        }
      }
    }
    return 'Trợ lý đang quá tải hoặc model tạm ngưng. Thử lại sau ít phút; '
        'phần sơ cứu offline vẫn dùng bình thường.';
  }

  /// Bóc text từ response; rỗng/bị chặn → câu thông báo tiếng Việt.
  static String _parseAnswer(String rawBody) {
    try {
      final data = jsonDecode(rawBody);
      if (data is! Map<String, dynamic>) {
        return 'Không đọc được phản hồi từ trợ lý.';
      }

      final feedback = data['promptFeedback'];
      final blocked = feedback is Map ? feedback['blockReason'] : null;
      if (blocked is String && blocked.isNotEmpty) {
        return 'Câu hỏi bị bộ lọc an toàn chặn. Hãy diễn đạt lại hoặc dùng '
            'phần tra cứu offline.';
      }

      final candidates = data['candidates'];
      if (candidates is! List || candidates.isEmpty) {
        return 'Trợ lý chưa trả lời được. Thử hỏi lại ngắn gọn hơn.';
      }
      final first = candidates.first;
      if (first is! Map) {
        return 'Trợ lý chưa trả lời được. Thử hỏi lại ngắn gọn hơn.';
      }
      final content = first['content'];
      if (content is! Map) {
        return 'Trợ lý chưa trả lời được. Thử hỏi lại ngắn gọn hơn.';
      }
      final parts = content['parts'];
      if (parts is! List) {
        return 'Trợ lý chưa trả lời được. Thử hỏi lại ngắn gọn hơn.';
      }
      final sb = StringBuffer();
      for (final p in parts) {
        if (p is Map && p['text'] is String) {
          sb.write(p['text'] as String);
        }
      }
      final text = sb.toString().trim();
      return text.isEmpty
          ? 'Trợ lý chưa trả lời được. Thử hỏi lại ngắn gọn hơn.'
          : text;
    } catch (_) {
      return 'Không đọc được phản hồi từ trợ lý.';
    }
  }
}
