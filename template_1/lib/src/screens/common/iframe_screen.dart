import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:webview_flutter/webview_flutter.dart';
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show FontCore;

// Conditional imports for web-specific functionality
// Uses iframe_screen_stub.dart for non-web platforms
// Uses iframe_screen_web.dart for web platforms (when dart.library.html is available)
import 'iframe_screen_stub.dart' if (dart.library.html) 'iframe_screen_web.dart'
    as iframe_web;

class IframeScreen extends StatefulWidget {
  const IframeScreen({super.key});

  @override
  State<IframeScreen> createState() => _IframeScreenState();
}

class _IframeScreenState extends State<IframeScreen> {
  String? _iframeUrl;
  int _viewId = 0;
  WebViewController? _webViewController;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _webViewController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.transparent)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (String url) {
              debugPrint('WebView page started loading: $url');
            },
            onPageFinished: (String url) {
              debugPrint('WebView page finished loading: $url');
            },
            onWebResourceError: (WebResourceError error) {
              debugPrint('WebView error: ${error.description}');
            },
          ),
        );
    }
  }

  /// Converts YouTube embed URL to watch URL for mobile webview
  /// YouTube embed URLs often fail in mobile webviews, so we convert them
  String _convertUrlForMobile(String url) {
    if (!kIsWeb) {
      // Convert YouTube embed URLs to watch URLs for mobile
      final embedPattern = RegExp(r'youtube\.com/embed/([a-zA-Z0-9_-]+)');
      final match = embedPattern.firstMatch(url);
      if (match != null) {
        final videoId = match.group(1);
        return 'https://www.youtube.com/watch?v=$videoId';
      }

      // Also handle youtu.be short URLs
      final shortPattern = RegExp(r'youtu\.be/([a-zA-Z0-9_-]+)');
      final shortMatch = shortPattern.firstMatch(url);
      if (shortMatch != null) {
        final videoId = shortMatch.group(1);
        return 'https://www.youtube.com/watch?v=$videoId';
      }
    }
    return url;
  }

  void _loadIframe(String url) {
    setState(() {
      _iframeUrl = url;
      if (kIsWeb) {
        _viewId++; // Increment to force view recreation on web
      } else {
        // Convert URL for mobile (especially YouTube embed URLs)
        final mobileUrl = _convertUrlForMobile(url);
        // Load URL in webview for mobile
        _webViewController?.loadRequest(Uri.parse(mobileUrl));
      }
    });
  }

  String _getViewType() {
    return 'iframe-view-$_viewId';
  }

  void _registerViewFactory(String viewType, String url) {
    if (!kIsWeb) return;
    iframe_web.registerIframeViewFactory(viewType, url);
  }

  @override
  Widget build(BuildContext context) {
    // Register view factory when URL is set
    if (kIsWeb && _iframeUrl != null) {
      final viewType = _getViewType();
      _registerViewFactory(viewType, _iframeUrl!);
    }

    return Scaffold(
      appBar: AppBar(title: FxText('Iframe Example', style: FontCore.headingStyle())),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                _loadIframe(
                  "https://www.youtube.com/embed/DEo742BF8eo",
                );
              },
              child: FxText('Load YouTube Video', style: FontCore.bodyStyle()),
            ),
          ),
          Expanded(
            child: _iframeUrl != null
                ? (kIsWeb
                    ? HtmlElementView(viewType: _getViewType())
                    : _webViewController != null
                        ? WebViewWidget(controller: _webViewController!)
                        : const Center(child: CircularProgressIndicator()))
                : Center(
                    child: FxText('Click the button to load the content', style: FontCore.bodyStyle()),
                  ),
          ),
        ],
      ),
    );
  }
}
