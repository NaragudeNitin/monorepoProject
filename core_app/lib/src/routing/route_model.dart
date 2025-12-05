/// Simple DTO describing a navigable route.
class RouteModel {
  final String name; // logical key, e.g. 'home'
  final String path; // actual route path, e.g. '/home'
  final String? icon; // identifier sent from backend
  final String? label; // human readable label
  final bool authRequired;
  final Map<String, dynamic>? meta;

  const RouteModel({
    required this.name,
    required this.path,
    this.icon,
    this.label,
    this.authRequired = false,
    this.meta,
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) => RouteModel(
        name: json['name'] as String,
        path: json['path'] as String,
        icon: json['icon'] as String?,
        label: json['label'] as String?,
        authRequired: json['authRequired'] == true,
        meta: json['meta'] != null
            ? Map<String, dynamic>.from(json['meta'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'path': path,
        'icon': icon,
        'label': label,
        'authRequired': authRequired,
        'meta': meta,
      };
}
