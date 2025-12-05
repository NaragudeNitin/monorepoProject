/// Web implementation using package:web and dart:ui_web
/// This file is only imported when dart.library.html is available

import 'dart:ui_web' as ui_web;
import 'package:web/web.dart' as web;

/// Creates an iframe element with the specified URL
dynamic createIframeElement(String url) {
  final iframe = web.HTMLIFrameElement()
    ..src = url
    ..style.border = 'none'
    ..style.width = '100%'
    ..style.height = '100%'
    ..allowFullscreen = true;
  return iframe;
}

/// Registers a view factory for creating iframe elements in Flutter web
void registerIframeViewFactory(String viewType, String url) {
  ui_web.platformViewRegistry.registerViewFactory(
    viewType,
    (int viewId) => createIframeElement(url),
  );
}

