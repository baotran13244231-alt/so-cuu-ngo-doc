import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vibration/vibration.dart';

import '../../data/poison_repo.dart';
import '../../logic/rescue_kit.dart';
import '../../theme.dart';

/// Gói cứu hộ 1 chạm: vị trí + SMS cho người thân + đọc to kịch bản + gọi 115.
/// Mở ra là chạy song song: lấy vị trí, chuẩn bị tin nhắn, dựng nút gọi.
class RescuePackScreen extends StatefulWidget {
  final String toxinName;
  const RescuePackScreen({super.key, this.toxinName = ''});

  @override
  State<RescuePackScreen> createState() => _RescuePackScreenState();
}

class _RescuePackScreenState extends State<RescuePackScreen>
    with WidgetsBindingObserver {
  late final RescueKit _kit;
  final _manualCtrl = TextEditingController();
  bool _showManual = false;
  final String _person = 'Người nhà';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _kit = RescueKit();
    () async {
      await _kit.loadCache();
      if (mounted) await _kit.locate();
    }();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Vào cuộc gọi / rời app → tắt đọc to để không đè tiếng điện thoại.
    if (state != AppLifecycleState.resumed) _kit.stopSpeaking();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _manualCtrl.dispose();
    _kit.dispose();
    super.dispose();
  }

  String get _message => buildRescueMessage(
    personName: _person,
    toxin: widget.toxinName,
    location: _kit.location,
  );

  String get _script =>
      buildSpokenScript(toxin: widget.toxinName, location: _kit.location);

  Future<void> _sendSms() async {
    await HapticFeedback.mediumImpact();
    final body = Uri.encodeComponent(_message);
    final uri = Uri.parse('sms:?body=$body');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      await Clipboard.setData(ClipboardData(text: _message));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã sao chép nội dung tin nhắn')),
        );
      }
      return;
    }
    Vibration.vibrate(duration: 120);
  }

  Future<void> _share() async {
    await SharePlus.instance.share(ShareParams(text: _message));
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: _message));
    Vibration.vibrate(duration: 120);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã sao chép — đọc cho tổng đài 115')),
      );
    }
  }

  Future<void> _call115() async {
    await _kit.stopSpeaking();
    await launchUrl(Uri.parse('tel:115'), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return Scaffold(
      // Nền sáng đủ trắng: các card nội dung không nằm trực tiếp trên ảnh nền.
      backgroundColor: AppColors.canvas,
      appBar: AppBar(title: const Text('Cứu hộ khẩn cấp')),
      body: ListenableBuilder(
        listenable: _kit,
        builder: (context, _) => ListView(
          padding: EdgeInsets.fromLTRB(AppSpace.screen, 8, AppSpace.screen, 24),
          children: [
            if (_kit.state == RescueState.idle ||
                _kit.state == RescueState.locating) ...[
              LinearProgressIndicator(
                minHeight: 3,
                color: AppColors.info,
                backgroundColor: AppColors.neutral,
              ),
              const SizedBox(height: AppSpace.gap),
            ],
            _locationBlock(),
            const SizedBox(height: AppSpace.gap),
            _messageBlock(repo.all.length),
            const SizedBox(height: AppSpace.gap),
            _speakBlock(),
            const SizedBox(height: AppSpace.section),
            _callBlock(),
            const SizedBox(height: AppSpace.gap),
            Text(
              'Cứu hộ không thay thế bác sĩ. Tin nhắn chỉ được soạn sẵn — '
              'app không tự gửi, bạn bấm Gửi trong ứng dụng tin nhắn.',
              style: TextStyle(
                fontSize: 11.5,
                height: 1.45,
                color: AppColors.ink2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.ink2),
              const SizedBox(width: 8),
              Expanded(child: Text(title, style: AppText.heading)),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _locationBlock() {
    final loc = _kit.location;
    final status = switch (_kit.state) {
      RescueState.locating => 'Đang lấy vị trí…',
      RescueState.ready =>
        loc?.fromCache == true
            ? 'Vị trí lưu lần trước (có thể đã đổi)'
            : 'Đã có vị trí',
      RescueState.denied => 'Bạn chưa cho phép lấy vị trí',
      RescueState.failed => 'Không lấy được vị trí',
      RescueState.idle => 'Chưa lấy vị trí',
    };

    return _card(
      title: 'Vị trí',
      icon: Icons.place_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(status, style: TextStyle(fontSize: 13, color: AppColors.ink2)),
          const SizedBox(height: 6),
          if (loc != null)
            Text(
              loc.hasAddress
                  ? loc.address
                  : '${loc.lat.toStringAsFixed(5)}, ${loc.lng.toStringAsFixed(5)}',
              style: TextStyle(fontSize: 15, height: 1.4, color: AppColors.ink),
            ),
          if (_kit.state == RescueState.denied ||
              _kit.state == RescueState.failed ||
              _showManual) ...[
            const SizedBox(height: 10),
            TextField(
              controller: _manualCtrl,
              decoration: const InputDecoration(
                hintText: 'Nhập địa chỉ (số nhà, đường, phường…)',
                isDense: true,
              ),
              onSubmitted: (v) {
                _kit.setManualAddress(v);
                setState(() {});
              },
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton(
                onPressed: () {
                  _kit.setManualAddress(_manualCtrl.text);
                  setState(() {});
                },
                child: const Text('Dùng địa chỉ này'),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () =>
                    _kit.locate().then((_) => mounted ? setState(() {}) : null),
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Lấy lại vị trí'),
              ),
              if (!_showManual)
                TextButton(
                  onPressed: () => setState(() => _showManual = true),
                  child: const Text('Nhập tay'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _messageBlock(int toxinCount) {
    return _card(
      title: 'Tin nhắn cho người thân',
      icon: Icons.sms_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 12),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppColors.line, width: 3)),
            ),
            child: Text(
              _message,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: AppColors.ink,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _sendSms,
                  icon: const Icon(Icons.send, size: 16),
                  label: const Text('Gửi cho người thân'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _share,
                  icon: const Icon(Icons.ios_share, size: 16),
                  label: const Text('Chia sẻ'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _copy,
                  icon: const Icon(Icons.copy, size: 16),
                  label: const Text('Copy'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _speakBlock() {
    return _card(
      title: 'Đọc to kịch bản',
      icon: Icons.volume_up_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _script,
            style: TextStyle(fontSize: 13, height: 1.5, color: AppColors.ink2),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.info,
                  ),
                  onPressed: () => _kit
                      .speak(_script)
                      .then((_) => mounted ? setState(() {}) : null),
                  icon: const Icon(Icons.play_arrow, size: 18),
                  label: const Text('Đọc'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _kit.stopSpeaking().then(
                    (_) => mounted ? setState(() {}) : null,
                  ),
                  icon: const Icon(Icons.stop, size: 16),
                  label: const Text('Dừng'),
                ),
              ),
            ],
          ),
          if (_kit.error == 'tts-unsupported')
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                'Máy chưa có giọng đọc tiếng Việt. Vẫn dùng được SMS và 115.',
                style: TextStyle(fontSize: 11.5, color: AppColors.danger),
              ),
            ),
        ],
      ),
    );
  }

  Widget _callBlock() {
    return SizedBox(
      height: 96,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.danger,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.hero),
          ),
        ),
        onPressed: _call115,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.call, size: 26, color: Colors.white),
            const SizedBox(width: 12),
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GỌI 115',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Đọc tên chất và thời điểm tiếp xúc',
                    style: TextStyle(fontSize: 12, color: AppColors.textOnRed),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
