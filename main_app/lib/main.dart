import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, kDebugMode, defaultTargetPlatform, TargetPlatform;
import 'package:core_app/core_app.dart';
import 'package:main_app/main_app.dart';
import 'package:main_app/firebase_options.dart';
import 'package:service_layer/service_layer.dart';
import 'src/config/app_config.dart';
import 'src/routing/route_registry_loader.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:template_1/template_1.dart' as template_1;
import 'package:template_2/template_2.dart' as template_2;
import 'package:template_3/template_3.dart' as template_3;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  RouteRegistryLoader.ensureRegistered();

  final navigationController = NavigationController.instance;
  await navigationController.init(
    defaults: createDefaultRoutesRegistry(),
  );

  if (kDebugMode) {
    await navigationController.loadFromBackend(exampleBackendRoutesPayload);
  }

  // Initialize Firebase once (avoid duplicate-app on hot restart)
  if (kIsWeb) {
    // On web, wait for Firebase scripts to be loaded by the Flutter Firebase package
    // Don't check Firebase.apps as it might throw if Firebase isn't loaded yet
    // Instead, just try to initialize and catch "duplicate-app" if already initialized
    int retryCount = 0;
    const maxRetries = 10;
    const initialDelay = 100; // milliseconds

    while (retryCount < maxRetries) {
      try {
        // Try to initialize directly - don't check Firebase.apps first
        // This avoids the "getApps" error when Firebase scripts aren't loaded
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
        print('Firebase initialized successfully on web');
        break; // Success
      } on FirebaseException catch (e) {
        if (e.code == 'duplicate-app') {
          // Already initialized, that's fine
          print('Firebase already initialized (duplicate-app)');
          break;
        }
        // If it's a "no-app" error, Firebase scripts might not be loaded yet
        if (e.code == 'no-app' ||
            e.message?.contains('initializeApp') == true ||
            e.message?.contains('getApps') == true ||
            e.message?.contains('undefined') == true) {
          retryCount++;
          if (retryCount < maxRetries) {
            final delay = initialDelay * retryCount;
            print(
                'Firebase not ready yet, retrying in ${delay}ms (attempt $retryCount/$maxRetries)');
            await Future.delayed(Duration(milliseconds: delay));
            continue;
          }
        }
        rethrow;
      } catch (e) {
        // Handle any other errors (including JavaScript errors from accessing Firebase before it's loaded)
        final errorStr = e.toString();
        if (errorStr.contains('getApps') ||
            errorStr.contains('initializeApp') ||
            errorStr.contains('no-app') ||
            errorStr.contains('undefined') ||
            errorStr.contains('Cannot read properties')) {
          retryCount++;
          if (retryCount < maxRetries) {
            final delay = initialDelay * retryCount;
            print(
                'Firebase not ready yet, retrying in ${delay}ms (attempt $retryCount/$maxRetries): $e');
            await Future.delayed(Duration(milliseconds: delay));
            continue;
          }
        }
        retryCount++;
        if (retryCount < maxRetries) {
          final delay = initialDelay * retryCount;
          print(
              'Firebase initialization error, retrying in ${delay}ms (attempt $retryCount/$maxRetries): $e');
          await Future.delayed(Duration(milliseconds: delay));
          continue;
        }
        print(
            'Error: Failed to initialize Firebase after $maxRetries attempts: $e');
        rethrow;
      }
    }
  } else {
    // Non-web platforms - safe to check Firebase.apps
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
    } on FirebaseException catch (e) {
      if (e.code != 'duplicate-app') {
        rethrow;
      }
    }
  }

  // Activate Firebase App Check for supported platforms
  if (kIsWeb) {
    // For web, you must configure reCAPTCHA site key in your env and pass it here
    // Skip activation if not configured to avoid runtime errors
  } else {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        await FirebaseAppCheck.instance.activate(
          androidProvider: AndroidProvider.playIntegrity,
        );
        break;
      case TargetPlatform.iOS:
        await FirebaseAppCheck.instance.activate(
          appleProvider: AppleProvider.appAttestWithDeviceCheckFallback,
        );
        break;
      default:
        break;
    }
  }

  // Change template here: 'template_2' or 'default_template'
  final config = AppConfig(templateName: 'template_2');

  // Initialize FontCore from tenant config
  try {
    final jsonString = await rootBundle.loadString(config.tenantConfigAsset);
    final Map<String, dynamic> jsonConfig =
        jsonDecode(jsonString) as Map<String, dynamic>;
    await FontCore.initFromConfig(jsonConfig);
  } catch (e) {
    debugPrint('FontCore initialization error: $e');
    // Continue with defaults if font config fails
    await FontCore.initFromConfig(null);
  }

  final initializer = AppInitializer(config: config);

  // Initialize services (including notifications)
  await initializer.initializeServices();

  // Initialize SDUI components for the active template
  _initializeSduiForTemplate(config.templateName ?? 'template_2');

  final appRouter = initializer.createRouter();

  runApp(_MainApp(
    appRouter,
    initializer.tenantConfig,
    config.tenantConfigAsset,
  ));
}

/// Initialize SDUI components for the specified template
void _initializeSduiForTemplate(String? templateName) {
  final template = templateName ?? 'template_2';
  switch (template) {
    case 'template_1':
      template_1.initializeSduiComponents();
      break;
    case 'template_2':
      template_2.initializeSduiComponents();
      break;
    case 'template_3':
      template_3.initializeSduiComponents();
      break;
    default:
      debugPrint('SDUI: Unknown template $template, skipping initialization');
  }
}

class _MainApp extends StatefulWidget {
  final AppRouter appRouter;
  final TenantConfig? tenantConfig;
  final String tenantConfigAsset;

  const _MainApp(
    this.appRouter,
    this.tenantConfig,
    this.tenantConfigAsset,
  );

  @override
  State<_MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<_MainApp> {
  late final TenantThemeController _themeController;

  @override
  void initState() {
    super.initState();
    _themeController = TenantThemeController(
      initialConfig: widget.tenantConfig ?? TenantConfig.fallback(),
      initialAssetPath: widget.tenantConfigAsset,
    );
  }

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TenantThemeControllerProvider(
      controller: _themeController,
      child: AnimatedBuilder(
        animation: _themeController,
        builder: (_, __) {
          final config = _themeController.config;
          final themeData = TenantThemeData.fromConfig(config);

          ThemeHandler.update(themeData);

          return TenantConfigScope(
            config: config,
            child: MaterialApp.router(
              title: 'Main App',
              routerConfig: widget.appRouter.router,
              // Example navigation helpers once BuildContext is available:
              // await NavigationController.instance.pushByName(context, 'wallets');
              // or simply:
              // await context.pushRouteByName('wallets');
              theme: ThemeData.light().copyWith(
                primaryColor: themeData.primaryColor,
                colorScheme: ColorScheme.light(
                  primary: themeData.primaryColor,
                  onPrimary: themeData.buttonTextColor,
                  secondary: themeData.secondaryColor,
                  onSecondary: themeData.buttonTextColor,
                  tertiary: themeData.tertiaryColor,
                  onTertiary: themeData.buttonTextColor,
                  surface: themeData.navBarColor,
                  onSurface: themeData.headingColor,
                  surfaceContainerHighest: themeData.navBarColor,
                  surfaceContainerHigh: themeData.backgroundColor,
                  onSurfaceVariant: themeData.bodyTextColor,
                  error: Colors.red,
                  onError: Colors.white,
                  outline: themeData.bodyTextColor.withValues(alpha: 0.3),
                  outlineVariant:
                      themeData.bodyTextColor.withValues(alpha: 0.1),
                ),
                scaffoldBackgroundColor: themeData.backgroundColor,
                appBarTheme: AppBarTheme(
                  backgroundColor: themeData.navBarColor,
                  foregroundColor: themeData.headingColor,
                  elevation: 0,
                ),
                cardTheme: CardThemeData(
                  color: themeData.navBarColor,
                  elevation: 0,
                ),
                textTheme: FontCore.textTheme(
                  headingColor: themeData.headingColor,
                  bodyColor: themeData.bodyTextColor,
                ),
                dialogTheme: DialogThemeData(
                  backgroundColor: themeData.navBarColor,
                  titleTextStyle: FontCore.headingStyle(
                    color: themeData.headingColor,
                    fontWeight: FontWeight.w600,
                  ),
                  contentTextStyle: FontCore.bodyStyle(
                    color: themeData.bodyTextColor,
                  ),
                ),
                snackBarTheme: SnackBarThemeData(
                  backgroundColor: themeData.navBarColor,
                  contentTextStyle: FontCore.bodyStyle(
                    color: themeData.bodyTextColor,
                  ),
                ),
              ),
              darkTheme: ThemeData.dark().copyWith(
                primaryColor: themeData.primaryColor,
                colorScheme: ColorScheme.dark(
                  primary: themeData.primaryColor,
                  onPrimary: themeData.buttonTextColor,
                  secondary: themeData.secondaryColor,
                  onSecondary: themeData.buttonTextColor,
                  tertiary: themeData.tertiaryColor,
                  onTertiary: themeData.buttonTextColor,
                  surface: themeData.navBarColor,
                  onSurface: themeData.headingColor,
                  surfaceContainerHighest: themeData.navBarColor,
                  surfaceContainerHigh: themeData.backgroundColor,
                  onSurfaceVariant: themeData.bodyTextColor,
                  error: Colors.red,
                  onError: Colors.white,
                  outline: themeData.bodyTextColor.withValues(alpha: 0.3),
                  outlineVariant:
                      themeData.bodyTextColor.withValues(alpha: 0.1),
                ),
                scaffoldBackgroundColor: themeData.backgroundColor,
                appBarTheme: AppBarTheme(
                  backgroundColor: themeData.navBarColor,
                  foregroundColor: themeData.headingColor,
                  elevation: 0,
                ),
                cardTheme: CardThemeData(
                  color: themeData.navBarColor,
                  elevation: 0,
                ),
                textTheme: FontCore.textTheme(
                  headingColor: themeData.headingColor,
                  bodyColor: themeData.bodyTextColor,
                ),
                dialogTheme: DialogThemeData(
                  backgroundColor: themeData.navBarColor,
                  titleTextStyle: FontCore.headingStyle(
                    color: themeData.headingColor,
                    fontWeight: FontWeight.w600,
                  ),
                  contentTextStyle: FontCore.bodyStyle(
                    color: themeData.bodyTextColor,
                  ),
                ),
                snackBarTheme: SnackBarThemeData(
                  backgroundColor: themeData.navBarColor,
                  contentTextStyle: FontCore.bodyStyle(
                    color: themeData.bodyTextColor,
                  ),
                ),
              ),
              debugShowCheckedModeBanner: false,
            ),
          );
        },
      ),
    );
  }
}
