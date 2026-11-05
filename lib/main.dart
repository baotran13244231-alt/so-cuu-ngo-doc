import 'package:flutter/material.dart';

void main() => runApp(const PoisonHelpApp());

/// Placeholder tối thiểu — M2 sẽ thay bằng HomeScreen + Provider + dotenv.
class PoisonHelpApp extends StatelessWidget {
  const PoisonHelpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sơ cứu ngộ độc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB3261E)),
      ),
      home: const Scaffold(
        body: Center(child: Text('PoisonHelp')),
      ),
    );
  }
}
