// lib/main.dart
// THUNDEROLL - WebView Stability Test

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );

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

class _GameScreenState extends State<GameScreen> {
  late final WebViewController _controller;

  bool _ready = false;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(
        const Color(0xFF070916),
      )
      ..setOnConsoleMessage((message) {
        debugPrint(
          'THUNDEROLL JS: ${message.message}',
        );
      })
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            debugPrint(
              'THUNDEROLL: Page loaded',
            );

            if (mounted) {
              setState(() {
                _ready = true;
              });
            }
          },
          onWebResourceError: (error) {
            debugPrint(
              'THUNDEROLL WEBVIEW ERROR: '
              '${error.description}',
            );
          },
        ),
      )
      ..loadFlutterAsset(
        'assets/web/index.html',
      );
  }

  // DIAGNOSTIC:
  // Flutter lifecycle pause/resume calls are
  // deliberately disabled in this version.

  Future<bool> _handleWebBack() async {
    try {
      final result =
          await _controller.runJavaScriptReturningResult(
        '(window.ThunderollHandleBack && '
        'window.ThunderollHandleBack()) '
        '? "true" : "false"',
      );

      return result
          .toString()
          .toLowerCase()
          .contains('true');
    } catch (error) {
      debugPrint(
        'THUNDEROLL BACK ERROR: $error',
      );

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
        backgroundColor:
            const Color(0xFF070916),
        body: SafeArea(
          top: false,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: WebViewWidget(
                  controller: _controller,
                ),
              ),
              if (!_ready)
                const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF4ECDC4),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
