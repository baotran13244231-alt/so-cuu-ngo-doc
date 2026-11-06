import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:poison_help/data/wiki_updater.dart';
import 'package:poison_help/ui/theme.dart';
import 'package:poison_help/ui/widgets/wiki_update_tile.dart';

Widget _wrap(WikiUpdater? u, Widget child) => MultiProvider(
      providers: [ChangeNotifierProvider<WikiUpdater?>.value(value: u)],
      child: MaterialApp(theme: buildAppTheme(), home: Scaffold(body: child)),
    );

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('wikitile');
  });

  tearDown(() async {
    if (await root.exists()) await root.delete(recursive: true);
  });

  WikiUpdater make() => WikiUpdater(
        client: MockClient((_) async => throw const SocketException('off')),
        root: root,
      );

  testWidgets('không có updater → vẫn render, không lỗi', (tester) async {
    await tester.pumpWidget(_wrap(null, const WikiUpdateTile()));
    expect(find.textContaining('Bản dữ liệu đi kèm'), findsOneWidget);
  });

  testWidgets('upToDate → hiện "Đã là bản mới nhất"', (tester) async {
    final u = make()
      ..state = WikiUpdateState.upToDate
      ..currentVersion = '2026-11-05';
    await tester.pumpWidget(_wrap(u, const WikiUpdateTile()));
    expect(find.textContaining('2026-11-05'), findsWidgets);
    expect(find.text('Đã là bản mới nhất'), findsOneWidget);
    expect(find.text('Kiểm tra'), findsOneWidget);
  });

  testWidgets('available → nút "Tải"', (tester) async {
    final u = make()
      ..state = WikiUpdateState.available
      ..currentVersion = '2026-11-05'
      ..remoteVersion = '2026-11-20';
    await tester.pumpWidget(_wrap(u, const WikiUpdateTile()));
    expect(find.textContaining('Có bản mới'), findsOneWidget);
    expect(find.textContaining('Tải'), findsWidgets);
  });

  testWidgets('failed network → chữ cảnh báo', (tester) async {
    final u = make()
      ..state = WikiUpdateState.failed
      ..error = 'network'
      ..currentVersion = '2026-11-05';
    await tester.pumpWidget(_wrap(u, const WikiUpdateTile()));
    expect(find.textContaining('Không kiểm tra được'), findsOneWidget);
  });

  testWidgets('downloading → có progress bar', (tester) async {
    final u = make()
      ..state = WikiUpdateState.downloading
      ..progress = 0.4
      ..currentVersion = '2026-11-05';
    await tester.pumpWidget(_wrap(u, const WikiUpdateTile()));
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.textContaining('40%'), findsOneWidget);
  });

  testWidgets('chip ẩn khi không có bản mới, hiện khi có', (tester) async {
    final u = make()..state = WikiUpdateState.upToDate;
    await tester.pumpWidget(_wrap(u, const WikiUpdateChip()));
    expect(find.byType(InkWell), findsNothing);

    u.state = WikiUpdateState.available;
    u.remoteVersion = '2026-11-20';
    await tester.pumpWidget(_wrap(u, const WikiUpdateChip()));
    expect(find.textContaining('Có dữ liệu mới'), findsOneWidget);
  });
}
