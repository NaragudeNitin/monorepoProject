import 'package:flutter/material.dart';
import 'package:fx_components/core/themes/theme_handler.dart';
import 'package:fx_components/widgetbook.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeHandler().initializeTheme();
  runApp(const WidgetbookApp());
}
