class AppConfig {
  final String? templateName; // 'default_template' or 'template_2'
  final String tenantConfigAsset;

  const AppConfig({
    this.templateName,
    this.tenantConfigAsset = 'assets/data/tenant_config.json',
  });

  // Default configuration uses default_template
  static const AppConfig defaultConfig = AppConfig(templateName: 'template_2');
}
