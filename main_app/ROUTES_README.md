# Main App Routes

This document describes the route structure for the main application, including sidebar navigation and route names/paths.

## Route List

| Route Name         | Path                | Description                       |
|-------------------|---------------------|-----------------------------------|
| home              | /home               | Dashboard/Home screen             |
| wallets           | /wallets            | Wallets screen                    |
| trading-account   | /trading-account    | Trading Account screen            |
| statements        | /statements         | Statements screen                 |
| partners          | /partners           | Partners screen                   |
| fund-management   | /fund-management    | Fund Management screen            |
| trading-services  | /trading-services   | Trading Services screen           |
| settings          | /settings           | Settings screen                   |
| notifications     | /notifications      | Notifications screen              |
| profile           | /profile            | Profile screen                    |
| placeholder       | /placeholder        | Placeholder for unimplemented     |

## Sidebar Navigation

The sidebar uses these routes for navigation. Each item is mapped to a route path and icon in the sidebar configuration.

## Route Configuration

Routes are defined in `main_app/lib/src/routing/app_router.dart` and used in the sidebar via `SidebarItemModel` and `FyNavigationItem`.

## Adding New Routes

1. Define the route in `app_router.dart` with a unique name and path.
2. Add a corresponding sidebar item in `sidebar_tabs.json` (if needed).
3. Implement the screen for the route in the appropriate location.

## Notes
- All route names and paths must be unique.
- Placeholder routes are used for screens not yet implemented.
- The sidebar and bottom navigation use these routes for navigation.

---
For more details, see the code in `main_app/lib/src/routing/app_router.dart` and sidebar configuration in `assets/data/sidebar_tabs.json`.
