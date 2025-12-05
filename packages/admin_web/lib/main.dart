import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:network_layer/network_layer.dart';
import 'screens/screen_builder/screen_builder_screen.dart';
import 'config/admin_sdui_setup.dart';

void main() {
  // Initialize CodeScout first (required for network calls)
  CodeScout.init(
    terimalLoggingConfigutation: CodeScoutLoggingConfiguration(
      isDebugMode: true,
      devTraces: false,
      devLogs: false,
      networkCall: true,
      analyticsLogs: false,
      crashLogs: true,
      errorLogs: true,
    ),
  );

  // Initialize component registry for preview
  initializeAdminSduiComponents();
  runApp(const AdminWebApp());
}

class AdminWebApp extends StatelessWidget {
  const AdminWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/builder',
      routes: [
        GoRoute(
          path: '/builder',
          builder: (context, state) {
            final screenId = state.uri.queryParameters['screenId'];
            final tenantId = state.uri.queryParameters['tenantId'];
            return ScreenBuilderScreen(
              screenId: screenId,
              tenantId: tenantId,
            );
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: 'SDUI Admin Web',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
