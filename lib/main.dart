import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isMacOS) {
    // macOS/iOS에서는 WebKit을 사용하도록 '플랫폼 인스턴스'를 설정합니다.
    WebViewPlatform.instance = WebKitWebViewPlatform();
  }
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: GeminiWebView());
  }
}

class GeminiWebView extends StatefulWidget {
  const GeminiWebView({super.key});

  @override
  State<GeminiWebView> createState() => _GeminiWebViewState();
}

class _GeminiWebViewState extends State<GeminiWebView> {
  late final WebViewController controller;
  final String uri = "https://gemini.google.com/app?hl=ko";

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Safari/605.1.15",
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            // 모든 탐색 요청을 허용합니다.
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(uri));

    if (kDebugMode && WebViewPlatform.instance is WebKitWebViewPlatform) {
      final webKitController = controller.platform as WebKitWebViewController;
      webKitController.setInspectable(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: WebViewWidget(controller: controller));
  }
}
