# Route Generation & Runtime Wiring

The main app relies on annotations inside each template package instead of hand-maintained route tables. Everything is driven by `build_runner` and `RouteRegistrar`.

## High-Level Flow

1. **Annotate** screens/shells in templates using markers from `core_app/src/annotations.dart` (e.g. `@Home`, `@Profile`, `@Notification`, `@HomeShell`).
2. **Generate** code via `melos run gen` (or `flutter pub run build_runner build --delete-conflicting-outputs` from any package).  
   - The builder defined in `core_app/lib/src/generators/route_generator.dart` scans all template packages, creates per-template route maps, and emits `main_app/lib/generated/routes_index.g.dart`.
3. **Register** all generated templates at runtime by calling `RouteRegistryLoader.ensureRegistered()` (done in `main_app/lib/main.dart`).
4. **RouteRegistrar** stores the active template, merges routes with the fallback (`template_default` alias), and exposes helpers consumed by `AppRouter`.

## Files Worth Knowing

| Path | Purpose |
| --- | --- |
| `core_app/lib/src/annotations.dart` | Source of truth for route annotations. |
| `core_app/lib/src/generators/route_generator.dart` | build_runner builder that inspects templates and writes registries. |
| `main_app/lib/generated/routes_index.g.dart` | Output of the generator; registers every template and shell builder. |
| `main_app/lib/src/routing/route_registry_loader.dart` | One-liner bootstrap that runs the generated registration code. |
| `core_app/lib/src/routing/route_registrar.dart` | Runtime registry/fallback store used by the shell and `onGenerateRoute`. |
| `main_app/lib/src/routing/app_router.dart` | go_router configuration that reads templates from `RouteRegistrar`. |

## Adding / Updating Routes

1. Decorate the screen or shell widget with the relevant annotation.
2. Run `melos run gen` (or `flutter pub run build_runner build --delete-conflicting-outputs`).
3. Launch the app – the generated registry is loaded automatically during `main()` and `AppRouter` will now expose the new route.

No manual edits to `AppRouter` are required unless you want to add additional static routes (e.g., placeholder screens) outside of the template-driven set.
