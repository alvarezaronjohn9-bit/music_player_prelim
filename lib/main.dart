import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_state.dart';
import 'pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LiquidMusicApp());
}

class LiquidMusicApp extends StatefulWidget {
  const LiquidMusicApp({super.key});

  @override
  State<LiquidMusicApp> createState() => _LiquidMusicAppState();
}

class _LiquidMusicAppState extends State<LiquidMusicApp> {
  late final AppState state;

  @override
  void initState() {
    super.initState();
    state = AppState();
  }

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Liquid Music',
      theme: ThemeData.dark(useMaterial3: true),
      home: CupertinoTheme(
        data: const CupertinoThemeData(brightness: Brightness.dark),
        child: HomePage(state: state),
      ),
    );
  }
}
