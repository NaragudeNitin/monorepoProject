// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file

import 'package:flutter/material.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';
import 'package:core_app/src/controllers/providers.dart';
import 'package:core_app/src/routing/route_registrar.dart';
import 'package:template_1/src/routing/home_shell.dart' as template_1_src_routing_home_shell_dart;
import 'package:template_1/src/screens/common/notifications_screen.dart' as template_1_src_screens_common_notifications_screen_dart;
import 'package:template_1/src/screens/home/home_screen.dart' as template_1_src_screens_home_home_screen_dart;
import 'package:template_1/src/screens/profile/profile_screen.dart' as template_1_src_screens_profile_profile_screen_dart;
import 'package:template_1/src/screens/settings/settings_screen.dart' as template_1_src_screens_settings_settings_screen_dart;
import 'package:template_2/src/routing/home_shell.dart' as template_2_src_routing_home_shell_dart;
import 'package:template_2/src/screens/common/notifications_screen.dart' as template_2_src_screens_common_notifications_screen_dart;
import 'package:template_2/src/screens/home/home_screen.dart' as template_2_src_screens_home_home_screen_dart;
import 'package:template_2/src/screens/profile/profile_screen.dart' as template_2_src_screens_profile_profile_screen_dart;
import 'package:template_2/src/screens/settings/settings_screen.dart' as template_2_src_screens_settings_settings_screen_dart;
import 'package:template_3/src/screens/home/home_screen.dart' as template_3_src_screens_home_home_screen_dart;
import 'package:template_3/src/screens/profile/profile_screen.dart' as template_3_src_screens_profile_profile_screen_dart;
import 'package:template_3/src/screens/settings/settings_screen.dart' as template_3_src_screens_settings_settings_screen_dart;

void registerGeneratedRouteTemplates() {
  final registrar = RouteRegistrar.instance;
  registrar.resetAllTemplates();
  registrar.setFallbackTemplate('template_2');
  registrar.registerTemplateAlias('template_default', 'template_2');
  registrar.registerTemplateAlias('default_template', 'template_2');
  registrar.registerTemplate(
    templateName: 'template_1',
    routes: _template_1Routes,
    homeShellBuilder: (child) => template_1_src_routing_home_shell_dart.HomeShell(child: child),
  );
  registrar.registerTemplate(
    templateName: 'template_2',
    routes: _template_2Routes,
    homeShellBuilder: (child) => template_2_src_routing_home_shell_dart.HomeShell(child: child),
  );
  registrar.registerTemplate(
    templateName: 'template_3',
    routes: _template_3Routes,
  );
}

final Map<String, RouteMeta> _template_1Routes = <String, RouteMeta>{
  'home': RouteMeta(
    name: 'home',
    path: '/home',
    template: 'template_1',
    annotation: 'Home',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_1',
        tenantConfig: tenantConfig,
      );
      return HomeControllerProvider(
        input: input,
        builder: (controller) =>
            template_1_src_screens_home_home_screen_dart.HomeScreen(controller: controller),
      );
    },
  ),
  'notifications': RouteMeta(
    name: 'notifications',
    path: '/notifications',
    template: 'template_1',
    annotation: 'Notification',
    builder: (context, tenantConfig) {
      return template_1_src_screens_common_notifications_screen_dart.NotificationsScreen();
    },
  ),
  'profile': RouteMeta(
    name: 'profile',
    path: '/profile',
    template: 'template_1',
    annotation: 'Profile',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_1',
        tenantConfig: tenantConfig,
      );
      return ProfileControllerProvider(
        input: input,
        builder: (controller) =>
            template_1_src_screens_profile_profile_screen_dart.ProfileScreen(controller: controller),
      );
    },
  ),
  'settings': RouteMeta(
    name: 'settings',
    path: '/settings',
    template: 'template_1',
    annotation: 'Setting',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_1',
        tenantConfig: tenantConfig,
      );
      return SettingsControllerProvider(
        input: input,
        builder: (controller) =>
            template_1_src_screens_settings_settings_screen_dart.SettingsScreen(controller: controller),
      );
    },
  ),
};

final Map<String, RouteMeta> _template_2Routes = <String, RouteMeta>{
  'home': RouteMeta(
    name: 'home',
    path: '/home',
    template: 'template_2',
    annotation: 'Home',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_2',
        tenantConfig: tenantConfig,
      );
      return HomeControllerProvider(
        input: input,
        builder: (controller) =>
            template_2_src_screens_home_home_screen_dart.HomeScreen(controller: controller),
      );
    },
  ),
  'notifications': RouteMeta(
    name: 'notifications',
    path: '/notifications',
    template: 'template_2',
    annotation: 'Notification',
    builder: (context, tenantConfig) {
      return template_2_src_screens_common_notifications_screen_dart.NotificationsScreen();
    },
  ),
  'profile': RouteMeta(
    name: 'profile',
    path: '/profile',
    template: 'template_2',
    annotation: 'Profile',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_2',
        tenantConfig: tenantConfig,
      );
      return ProfileControllerProvider(
        input: input,
        builder: (controller) =>
            template_2_src_screens_profile_profile_screen_dart.ProfileScreen(controller: controller),
      );
    },
  ),
  'settings': RouteMeta(
    name: 'settings',
    path: '/settings',
    template: 'template_2',
    annotation: 'Setting',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_2',
        tenantConfig: tenantConfig,
      );
      return SettingsControllerProvider(
        input: input,
        builder: (controller) =>
            template_2_src_screens_settings_settings_screen_dart.SettingsScreen(controller: controller),
      );
    },
  ),
};

final Map<String, RouteMeta> _template_3Routes = <String, RouteMeta>{
  'home': RouteMeta(
    name: 'home',
    path: '/home',
    template: 'template_3',
    annotation: 'Home',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_3',
        tenantConfig: tenantConfig,
      );
      return HomeControllerProvider(
        input: input,
        builder: (controller) =>
            template_3_src_screens_home_home_screen_dart.HomeScreen(controller: controller),
      );
    },
  ),
  'profile': RouteMeta(
    name: 'profile',
    path: '/profile',
    template: 'template_3',
    annotation: 'Profile',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_3',
        tenantConfig: tenantConfig,
      );
      return ProfileControllerProvider(
        input: input,
        builder: (controller) =>
            template_3_src_screens_profile_profile_screen_dart.ProfileScreen(controller: controller),
      );
    },
  ),
  'settings': RouteMeta(
    name: 'settings',
    path: '/settings',
    template: 'template_3',
    annotation: 'Setting',
    builder: (context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: 'template_3',
        tenantConfig: tenantConfig,
      );
      return SettingsControllerProvider(
        input: input,
        builder: (controller) =>
            template_3_src_screens_settings_settings_screen_dart.SettingsScreen(controller: controller),
      );
    },
  ),
};
