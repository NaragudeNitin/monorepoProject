# Navigation Controller & Route Registry

This package now exposes a canonical route registry plus a `NavigationController`
that bridges backend-provided navigation data with Flutter's existing routing
stack (Navigator and `go_router` in `main_app`).

## Default Route Map

The canonical defaults live in `src/routing/default_routes.dart`. Use
`createDefaultRoutesRegistry()` to seed `NavigationController`:

```dart
final controller = NavigationController.instance;
await controller.init(defaults: createDefaultRoutesRegistry());
```

`controller.allRoutes` stores the immutable defaults, while
`controller.actualRoutes` is the runtime map that merges backend overrides.

## Backend Payload Structure

`NavigationController.loadFromBackend` expects a payload shaped like:

```json
{
  "routes": [
    { "name": "home", "path": "/home", "label": "Dashboard", "icon": "home" },
    {
      "name": "wallets",
      "path": "/wallets",
      "label": "Wallets",
      "icon": "wallet",
      "authRequired": true,
      "meta": { "section": "finance" }
    }
  ]
}
```

Provide only the routes you want to override—missing entries continue to fall
back to `allRoutes`.

Use `RouteBackendLoader` when you want to fetch from a service or simulate a
payload during development:

```dart
final loader = RouteBackendLoader(fetcher: myApi.fetchRoutes);
await loader.refreshRoutes();
```

The helper `RouteBackendLoader.simulated()` loads the example payload above and
is handy for smoke tests without a backend.

## Navigating by Route Keys

Any widget can now navigate via logical keys instead of hard-coded paths:

```dart
await NavigationController.instance.pushByName(context, 'wallets');
await context.pushRouteByName('wallets'); // BuildContext extension
await NavigationController.instance.replaceByName(context, 'home');
NavigationController.instance.pop(context);
```

If you need the resolved path for `go_router` or other adapters, call either
`NavigationController.instance.getPath('wallets')` or the convenience helper
`resolveRoutePath('wallets')`.

## Testing

Run the focused tests with:

```
flutter test core_app/test/navigation_controller_test.dart
```
