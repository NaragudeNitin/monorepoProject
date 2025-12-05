import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core_app/core_app.dart';
import 'package:service_layer/service_layer.dart';
import 'package:fynxt_components_widgets/fynxt_components.dart' as fynxt;
import 'package:template_1/template_1.dart' as template_1;
import 'package:template_2/template_2.dart' as template_2;
import 'package:template_3/template_3.dart' as template_3;

class AppRouter {
  final String? templateName;
  final TenantConfig? tenantConfig;

  AppRouter({this.templateName, this.tenantConfig});

  GoRouter get router {
    final registrar = RouteRegistrar.instance;
    final template =
        templateName ?? (registrar.fallbackTemplate ?? 'template_2');
    return _createRouter(template);
  }

  GoRouter _createRouter(String template) {
    final registrar = RouteRegistrar.instance;
    registrar.setActiveTemplate(template);
    registrar.updateTenantConfig(tenantConfig);

    // Capture template for use in closures
    final currentTemplate = template;

    return GoRouter(
      initialLocation: '/home',
      redirect: (context, state) {
        // Redirect root path to home
        if (state.uri.path == '/') {
          return '/home';
        }
        return null; // No redirect needed
      },
      routes: [
        // Static route for components screen (outside shell)
        GoRoute(
          path: '/components',
          name: 'components',
          builder: (context, state) => const fynxt.HomeScreenApp(),
        ),
        // Shell route - different layouts per template
        // template_1: top navigation bar
        // template_2: sidebar navigation
        ShellRoute(
          builder: (context, state, child) {
            return registrar.getHomeShell(child);
          },
          routes: [
            ..._buildTemplateRoutes(template),
            ..._placeholderRoutes(currentTemplate),
          ],
        ),
      ],
    );
  }

  List<GoRoute> _buildTemplateRoutes(String template) {
    final registrar = RouteRegistrar.instance;
    final metas = registrar.listRoutes(template).toList()
      ..sort((a, b) => a.path.compareTo(b.path));

    return metas
        .map(
          (meta) => GoRoute(
            path: meta.path,
            name: meta.name,
            builder: (context, state) {
              final widget = registrar.buildWidget(meta.name, context);
              if (widget != null) {
                return widget;
              }
              return const PlaceholderScreen(targetKey: 'Unknown Route');
            },
          ),
        )
        .toList();
  }

  List<GoRoute> _placeholderRoutes(String template) {
    return [
      GoRoute(
        path: '/placeholder',
        name: 'placeholder',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Wallets'),
      ),
      GoRoute(
        path: '/wallets',
        name: 'wallets',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Wallets'),
      ),
      GoRoute(
        path: '/trading-account',
        name: 'trading-account',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Trading Account'),
      ),
      GoRoute(
        path: '/statements',
        name: 'statements',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Statements'),
      ),
      GoRoute(
        path: '/partners',
        name: 'partners',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Partners'),
      ),
      GoRoute(
        path: '/fund-management',
        name: 'fund-management',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Fund Management'),
      ),
      GoRoute(
        path: '/trading-services',
        name: 'trading-services',
        builder: (context, state) =>
            const PlaceholderScreen(targetKey: 'Trading Services'),
      ),
      // SDUI dynamic screen route
      GoRoute(
        path: '/screen/:screenId',
        name: 'dynamic-screen',
        builder: (context, state) {
          final screenId = state.pathParameters['screenId']!;
          final tenantId = state.uri.queryParameters['tenantId'];
          // Use the template that was passed to _placeholderRoutes
          return _buildDynamicScreen(template, screenId, tenantId);
        },
      ),
    ];
  }

  Widget _buildDynamicScreen(
      String template, String screenId, String? tenantId) {
    // Use the appropriate template's dynamic screen page
    switch (template) {
      case 'template_1':
        return template_1.DynamicScreenPage(
            screenId: screenId, tenantId: tenantId);
      case 'template_2':
        return template_2.DynamicScreenPage(
            screenId: screenId, tenantId: tenantId);
      case 'template_3':
        return template_3.DynamicScreenPage(
            screenId: screenId, tenantId: tenantId);
      default:
        return const PlaceholderScreen(targetKey: 'Dynamic Screen');
    }
  }
}
