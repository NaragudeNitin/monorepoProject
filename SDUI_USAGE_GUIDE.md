# Server-Driven UI (SDUI) Usage Guide

This guide explains how to use the SDUI system to build and render dynamic screens.

## Table of Contents

1. [Overview](#overview)
2. [Running the Admin Web CRM](#running-the-admin-web-crm)
3. [Building Screens in the CRM](#building-screens-in-the-crm)
4. [Testing in Mobile Apps](#testing-in-mobile-apps)
5. [API Endpoints](#api-endpoints)
6. [Component Registration](#component-registration)
7. [Action Types](#action-types)
8. [Examples](#examples)

---

## Overview

The SDUI system allows admins to build screens visually in a Flutter Web CRM, which are then rendered dynamically in mobile apps. The system consists of:

- **Admin Web CRM** (`packages/admin_web`): Visual screen builder
- **SDUI Core** (`packages/sdui_core`): Rendering engine
- **SDUI Models** (`packages/sdui_models`): Data models
- **Templates** (`template_1`, `template_2`, `template_3`): Mobile apps that render screens

---

## Running the Admin Web CRM

### Prerequisites

1. Ensure all dependencies are installed:
   ```bash
   cd /Users/ni3/Projects/fynxt_arch
   flutter pub get
   ```

2. Make sure the backend API is running and accessible (or use mock mode)

### Start the Admin Web App

```bash
cd packages/admin_web
flutter run -d chrome
```

Or for web:
```bash
flutter run -d web-server --web-port 8080
```

The app will open at `http://localhost:8080/builder` (or the port shown in terminal).

### Access the Builder

Navigate to:
- **New Screen**: `http://localhost:8080/builder`
- **Edit Existing**: `http://localhost:8080/builder?screenId=home_v1&tenantId=tenant_123`

---

## Building Screens in the CRM

### Step 1: Add Components

1. **Left Sidebar**: Browse available components
2. **Click a Component**: Adds it to the canvas
3. Available components:
   - `fx_text` - Text display
   - `fx_button` - Button
   - `fx_image` - Image
   - `fx_chip` - Chip/Badge
   - `fx_action_buttons` - Action buttons (Cancel/Approve)
   - `fx_container` - Container with styling
   - `column` - Vertical layout
   - `row` - Horizontal layout
   - `padding` - Padding wrapper
   - `news_article_card` - News article card

### Step 2: Select and Edit Components

1. **Click a Component** in the canvas to select it
2. **Properties Panel** (right side) shows:
   - Component ID (read-only)
   - Component Type (read-only)
   - All properties (editable)
3. **Edit Properties**: Click any property field and type new values
4. **Add Actions**: Click "Add Action" button to bind user interactions

### Step 3: Reorder Components

- **Drag the handle** (☰ icon) on any component card to reorder
- Components render top-to-bottom in the order shown

### Step 4: Add Actions

1. Select a component
2. In Properties Panel, click **"Add Action"**
3. Fill in:
   - **Trigger**: `onTap`, `onSubmit`, `onLongPress`, etc.
   - **Action Type**: `navigate`, `openLink`, `showDialog`, `showSnackBar`, etc.
   - **Payload**: JSON object (e.g., `{"destination": "/home"}`)

### Step 5: Save Screen

1. Click **Save** button (💾) in the top bar
2. Enter:
   - **Screen ID**: Unique identifier (e.g., `home_v1`, `products_list`)
   - **Tenant ID**: Tenant identifier (e.g., `tenant_123`)
3. Click **Save**

The screen configuration is saved to the backend via the API.

---

## Testing in Mobile Apps

### Prerequisites

1. Ensure SDUI is initialized in your template's `main.dart` (already done)
2. Backend API should be running or use mock mode

### Navigate to Dynamic Screen

In your mobile app, navigate to a dynamic screen:

```dart
// Using GoRouter
context.go('/screen/home_v1?tenantId=tenant_123');

// Or programmatically
router.go('/screen/home_v1?tenantId=tenant_123');
```

### Route Format

```
/screen/:screenId?tenantId=:tenantId
```

**Parameters:**
- `screenId` (path parameter): The screen ID you saved in the CRM
- `tenantId` (query parameter, optional): Tenant ID for multi-tenant support

### Example Navigation

```dart
// In a button onTap
onPressed: () {
  context.go('/screen/home_v1?tenantId=tenant_123');
}

// Or in a controller
final router = GoRouter.of(context);
router.go('/screen/products_list?tenantId=tenant_123');
```

---

## API Endpoints

The system uses these endpoints (defined in `network_layer/lib/src/config/endpoints.dart`):

### Create Screen
```
POST /api/v1/screens
Headers: X-Tenant-ID: {tenantId}
Body: ScreenConfig JSON
```

### Fetch Screen
```
GET /api/v1/screens/:screenId
Headers: X-Tenant-ID: {tenantId} (optional)
Response: { "success": true, "data": ScreenConfig }
```

### Update Screen
```
PUT /api/v1/screens/:screenId
Headers: X-Tenant-ID: {tenantId}
Body: ScreenConfig JSON
```

### Delete Screen
```
DELETE /api/v1/screens/:screenId
Headers: X-Tenant-ID: {tenantId}
```

### List Tenant Screens
```
GET /api/v1/tenants/:tenantId/screens
Headers: X-Tenant-ID: {tenantId}
Response: { "success": true, "data": [ScreenConfig, ...] }
```

---

## Component Registration

### Available Components (Pre-registered)

All templates have these components registered:

- **Basic Components**: `fx_text`, `fx_button`, `fx_image`, `fx_chip`, `fx_action_buttons`, `fx_container`
- **Layout Components**: `column`, `row`, `padding`
- **Dashboard Components**: `news_article_card`

### Registering New Components

To add a new component type, edit the template's `sdui_setup.dart`:

**File**: `template_1/lib/src/config/sdui_setup.dart` (or template_2/template_3)

```dart
void initializeSduiComponents() {
  // ... existing registrations ...

  // Register your custom component
  WidgetRegistry.register('my_custom_component', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return MyCustomWidget(
      title: props['title'] as String? ?? '',
      value: props['value'] as num?,
      // ... other properties
    );
  });
}
```

**Important**: Call `initializeSduiComponents()` in `main.dart` before `runApp()` (already done).

---

## Action Types

### Navigate
Navigate to another route in the app.

```json
{
  "trigger": "onTap",
  "action": {
    "type": "navigate",
    "payload": {
      "destination": "/home"
    }
  }
}
```

### Open Link
Open a URL in external browser.

```json
{
  "trigger": "onTap",
  "action": {
    "type": "openLink",
    "payload": {
      "url": "https://example.com"
    }
  }
}
```

### Show Dialog
Display an alert dialog.

```json
{
  "trigger": "onTap",
  "action": {
    "type": "showDialog",
    "payload": {
      "title": "Confirm",
      "message": "Are you sure?",
      "actions": [
        { "label": "OK" },
        { "label": "Cancel" }
      ]
    }
  }
}
```

### Show SnackBar
Display a snackbar message.

```json
{
  "trigger": "onTap",
  "action": {
    "type": "showSnackBar",
    "payload": {
      "message": "Action completed!",
      "duration": 3
    }
  }
}
```

### Submit Form
Submit form data to an endpoint.

```json
{
  "trigger": "onSubmit",
  "action": {
    "type": "submitForm",
    "payload": {
      "endpoint": "/api/submit",
      "data": {
        "field1": "value1",
        "field2": "value2"
      }
    }
  }
}
```

### Go Back
Navigate back in the navigation stack.

```json
{
  "trigger": "onTap",
  "action": {
    "type": "goBack",
    "payload": {}
  }
}
```

---

## Examples

### Example 1: Simple Home Screen

**Components:**
1. `fx_text` - Title: "Welcome"
2. `fx_image` - Hero image
3. `fx_button` - "Get Started" button with navigate action

**JSON Structure:**
```json
{
  "screen_id": "home_v1",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "title_1",
      "type": "fx_text",
      "props": {
        "text": "Welcome to Our App",
        "size": 24,
        "weight": "bold"
      }
    },
    {
      "id": "hero_1",
      "type": "fx_image",
      "props": {
        "url": "https://example.com/hero.jpg",
        "width": 400,
        "height": 200
      }
    },
    {
      "id": "button_1",
      "type": "fx_button",
      "props": {
        "text": "Get Started"
      },
      "actions": [
        {
          "trigger": "onTap",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/dashboard"
            }
          }
        }
      ]
    }
  ]
}
```

### Example 2: Product List Screen

**Components:**
1. `fx_text` - "Products" heading
2. `column` - Container for product cards
3. Multiple `news_article_card` - Product items

### Example 3: Form Screen

**Components:**
1. `fx_text` - Form title
2. `fx_text_field` - Input fields (if registered)
3. `fx_action_buttons` - Submit/Cancel buttons

---

## Troubleshooting

### Screen Not Loading

1. **Check Network**: Ensure backend API is accessible
2. **Check Screen ID**: Verify the screen ID exists in the backend
3. **Check Tenant ID**: Ensure tenant ID matches (if using multi-tenant)
4. **Check Logs**: Look for errors in console/logs

### Component Not Rendering

1. **Check Registration**: Ensure component is registered in `sdui_setup.dart`
2. **Check Props**: Verify component props match expected format
3. **Check Fallback**: Unknown components show a warning widget

### Actions Not Working

1. **Check Action Type**: Verify action type is supported
2. **Check Payload**: Ensure payload format is correct
3. **Check Router**: Verify GoRouter is properly initialized

### Admin Web Not Starting

1. **Check Dependencies**: Run `flutter pub get` in `packages/admin_web`
2. **Check Port**: Ensure port 8080 (or specified port) is available
3. **Check Browser**: Try a different browser or clear cache

---

## Best Practices

1. **Naming Conventions**:
   - Screen IDs: Use descriptive names like `home_v1`, `products_list_v2`
   - Component IDs: Auto-generated, but can be customized

2. **Versioning**:
   - Increment version when making breaking changes
   - Keep old versions for backward compatibility

3. **Testing**:
   - Test screens in mobile app after building in CRM
   - Test on different screen sizes
   - Test with different tenant configurations

4. **Performance**:
   - Keep component trees shallow when possible
   - Avoid deeply nested structures
   - Cache screen configurations locally

5. **Security**:
   - Validate tenant access on backend
   - Never trust client-side tenant IDs
   - Sanitize user inputs in properties

---

## Next Steps

1. **Expand Component Library**: Register more components from `fx_components_package`
2. **Add Preview**: Integrate `device_preview` for live preview in CRM
3. **Add Templates**: Create screen templates for common layouts
4. **Add Validation**: Validate component props before saving
5. **Add Export/Import**: Export screens as JSON files for version control
6. **Add Collaboration**: Multiple admins editing screens simultaneously

---

## Support

For issues or questions:
1. Check the codebase documentation
2. Review `SDUI_IMPLEMENTATION_STATUS.md` for architecture details
3. Check component APIs in `fx_components_package`

---

## Quick Reference

### Admin Web URLs
- Builder: `http://localhost:8080/builder`
- Edit Screen: `http://localhost:8080/builder?screenId=SCREEN_ID&tenantId=TENANT_ID`

### Mobile App Routes
- Dynamic Screen: `/screen/:screenId?tenantId=:tenantId`

### Key Files
- Admin Web: `packages/admin_web/lib/main.dart`
- Screen Builder: `packages/admin_web/lib/screens/screen_builder/`
- Template Setup: `template_X/lib/src/config/sdui_setup.dart`
- Action Handler: `template_X/lib/src/sdui/template_action_handler.dart`
- Dynamic Page: `template_X/lib/src/screens/dynamic_screen/dynamic_screen_page.dart`

