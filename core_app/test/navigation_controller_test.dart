import 'dart:async';

import 'package:core_app/src/routing/context_navigation_extensions.dart';
import 'package:core_app/src/routing/navigation_controller.dart';
import 'package:core_app/src/routing/route_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fx_components/fx_components.dart';

void main() {
  final controller = NavigationController.instance;

  setUp(() {
    controller.resetForTest();
  });

  test('init seeds all and actual routes', () async {
    await controller.init(
      defaults: {
        'home': const RouteModel(name: 'home', path: '/home'),
        'wallets': const RouteModel(name: 'wallets', path: '/wallets'),
      },
    );

    expect(controller.isInitialized, isTrue);
    expect(controller.allRoutes.keys, containsAll(['home', 'wallets']));
    expect(controller.actualRoutes.keys, containsAll(['home', 'wallets']));
  });

  test('loadFromBackend merges overrides', () async {
    await controller.init(
      defaults: {
        'home': const RouteModel(name: 'home', path: '/home'),
      },
    );

    await controller.loadFromBackend({
      'routes': [
        {
          'name': 'home',
          'path': '/dashboard',
        },
        {
          'name': 'profile',
          'path': '/profile',
          'authRequired': true,
        },
      ],
    });

    expect(controller.actualRoutes['home']?.path, '/dashboard');
    expect(controller.actualRoutes['profile']?.path, '/profile');
    expect(controller.allRoutes['profile'], isNull);
  });

  testWidgets('pushByName pushes correct path', (tester) async {
    await controller.init(
      defaults: {
        'home': const RouteModel(name: 'home', path: '/home'),
      },
    );

    final observer = _RecordingNavigatorObserver();
    late BuildContext capturedContext;

    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [observer],
        routes: {
          '/home': (_) => const SizedBox.shrink(),
        },
        home: Builder(
          builder: (context) {
            capturedContext = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    unawaited(controller.pushByName(capturedContext, 'home'));
    await tester.pumpAndSettle();

    expect(observer.pushedNames.last, '/home');
  });

  testWidgets('context extension delegates to controller', (tester) async {
    await controller.init(
      defaults: {
        'notifications':
            const RouteModel(name: 'notifications', path: '/notifications'),
      },
    );

    final observer = _RecordingNavigatorObserver();
    late BuildContext capturedContext;

    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [observer],
        routes: {
          '/notifications': (_) => const SizedBox.shrink(),
        },
        home: Builder(
          builder: (context) {
            capturedContext = context;
            return ElevatedButton(
              onPressed: () => context.pushRouteByName('notifications'),
              child: const FxText('Go'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Go'));
    await tester.pumpAndSettle();

    expect(observer.pushedNames.last, '/notifications');
  });
}

class _RecordingNavigatorObserver extends NavigatorObserver {
  final List<String> pushedNames = [];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final name = route.settings.name;
    if (name != null) {
      pushedNames.add(name);
    }
    super.didPush(route, previousRoute);
  }
}
