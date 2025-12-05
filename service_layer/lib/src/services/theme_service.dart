class ThemeService {
  Future<bool> getNotificationsEnabled() async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    return true;
  }

  Future<String?> getCurrentThemeName() async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    return 'Light';
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    // persist setting
  }

  Future<void> setCurrentThemeName(String themeName) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    // persist theme
  }
}
