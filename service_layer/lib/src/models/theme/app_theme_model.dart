class AppThemeModel {
  final String id;
  final String name;
  final String? countryGroup;
  final Map<String, dynamic> settings;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool applied;

  const AppThemeModel({
    required this.id,
    required this.name,
    this.countryGroup,
    this.settings = const {},
    this.createdAt,
    this.updatedAt,
    this.applied = false,
  });

  factory AppThemeModel.fromMap(Map<String, dynamic> map) {
    return AppThemeModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      countryGroup: map['countryGroup']?.toString(),
      settings: Map<String, dynamic>.from((map['settings'] as Map?) ?? const {}),
      createdAt: _parseDate(map['createdAt']),
      updatedAt: _parseDate(map['updatedAt']),
      applied: map['applied'] == true,
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }
}
