class TemplateService {
  Future<String> getWelcomeGreeting() async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
    return 'Welcome back!';
  }

  Future<List<String>> getHomeHighlights() async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
    return const ['Stat A', 'Stat B', 'Stat C'];
  }
}
