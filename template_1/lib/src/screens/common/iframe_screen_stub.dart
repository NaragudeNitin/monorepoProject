/// Stub implementation for non-web platforms
/// This file is used when dart.library.html is not available
/// The functions here should never be called on non-web platforms
/// as they are guarded by kIsWeb checks in the main code

dynamic createIframeElement(String url) {
  throw UnsupportedError('Iframe is only supported on web');
}

void registerIframeViewFactory(String viewType, String url) {
  throw UnsupportedError('Iframe is only supported on web');
}
