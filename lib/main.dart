import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const ThunderollApp());
}

class ThunderollApp extends StatelessWidget {
  const ThunderollApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thunderoll',
      home: GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  late final WebViewController _controller;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF070916))
      ..setOnConsoleMessage((message) {
        debugPrint('THUNDEROLL JS: ${message.message}');
      })
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _ready = true);
          },
          onWebResourceError: (error) {
            debugPrint('WebView error: ${error.description}');
          },
        ),
      );

    _loadGame();
  }

  Future<void> _loadGame() async {
    try {
      String html = await rootBundle.loadString('assets/web/index.html');
      final String threeJs = await rootBundle.loadString('assets/web/three.min.js');

      html = html.replaceFirst(
        '<script src="./three.min.js"></script>',
        '<script>$threeJs</script>',
      );

      await _controller.loadHtmlString(html);
    } catch (e) {
      debugPrint('THUNDEROLL LOAD ERROR: $e');
      if (mounted) setState(() => _ready = true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _pauseGame() {
    _controller.runJavaScript(
      'window.ThunderollPause && window.ThunderollPause();',
    );
  }

  void _resumeGame() {
    _controller.runJavaScript(
      'window.ThunderollResume && window.ThunderollResume();',
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_ready) return;
    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
        _pauseGame();
        break;
      case AppLifecycleState.resumed:
        _resumeGame();
        break;
      default:
        break;
    }
  }

  Future<bool> _handleWebBack() async {
    try {
      final raw = await _controller.runJavaScriptReturningResult(
        '(window.ThunderollHandleBack && window.ThunderollHandleBack()) ? "true" : "false"',
      );
      return raw.toString().toLowerCase().contains('true');
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final handled = await _handleWebBack();
        if (!handled) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF070916),
        body: SafeArea(
          top: false,
          child: Stack(
            children: [
              WebViewWidget(controller: _controller),
              if (!_ready)
                const Center(
                  child: CircularProgressIndicator(color: Color(0xFF4ECDC4)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}