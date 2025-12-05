# Sidebar Migration Guide: DxShellController → go_router

## Summary

The sidebar has been refactored to use **go_router** as the single source of truth for navigation and active state, replacing the DxShellController system.

## What Changed

### Before (DxShellController)
```dart
FyNavigationItem(
  onClick: (index) => controller.selectNode(index),
  // ... other properties
)

FySideBarNavigationMenu(
  items: [...],
  shellController: dxShellController, // Required
)
```

### After (go_router)
```dart
FyNavigationItem(
  routePath: '/dashboard',  // Required - route path
  // onClick removed - navigation handled automatically
  // ... other properties
)

FySideBarNavigationMenu(
  items: [...],
  // shellController removed - no longer needed
)
```

## Key Changes

1. **FyNavigationItem**:
   - ✅ Added `routePath` (required) - the route path for this item (e.g., '/dashboard')
   - ❌ Removed `onClick` - navigation is now automatic via `context.go(routePath)`

2. **FySideBarNavigationMenu**:
   - ❌ Removed `shellController` parameter
   - ✅ Now uses `ListenableBuilder` with `GoRouter.routerDelegate` to listen to route changes

3. **Active State Detection**:
   - ✅ Uses `GoRouterState.of(context).uri.path` to get current route
   - ✅ Matches `currentRoute` with each item's `routePath` to determine active state
   - ✅ Handles routes with sub-paths, query params, and fragments

## How It Works

1. **Route Listening**: `ListenableBuilder` listens to `GoRouter.routerDelegate` (which is a `ChangeNotifier`)
2. **Current Route**: Gets current route from `GoRouterState.of(context).uri.path`
3. **Active Detection**: Compares each item's `routePath` with current route
4. **Navigation**: Tapping an item calls `context.go(item.routePath)`

## Usage Example

```dart
FySideBarNavigationMenu(
  items: [
    FyNavigationItem(
      routePath: '/dashboard',
      iconData: Icons.dashboard,
      title: 'Dashboard',
      activeColor: Colors.blue,
      activeBgColor: Colors.blue,
    ),
    FyNavigationItem(
      routePath: '/transactions',
      iconData: Icons.receipt,
      title: 'Transactions',
      activeColor: Colors.blue,
      activeBgColor: Colors.blue,
    ),
    FyNavigationItem(
      routePath: '/settings',
      iconData: Icons.settings,
      title: 'Settings',
      activeColor: Colors.blue,
      activeBgColor: Colors.blue,
    ),
  ],
)
```

## Route Matching Logic

An item is considered active if:
- `currentRoute == routePath` (exact match)
- `currentRoute.startsWith('$routePath/')` (sub-route, e.g., '/dashboard/123')
- `currentRoute.startsWith('$routePath?')` (with query params)
- `currentRoute.startsWith('$routePath#')` (with fragment)

This ensures items stay active even when navigating to sub-routes.

## Benefits

✅ **Single Source of Truth**: go_router is the only place managing routes  
✅ **Automatic Updates**: Sidebar automatically updates when routes change  
✅ **No Manual State Management**: No need to manually track selected index  
✅ **Type-Safe Routes**: Route paths are explicit and easy to verify  
✅ **Simpler API**: No need to pass controllers or callbacks

