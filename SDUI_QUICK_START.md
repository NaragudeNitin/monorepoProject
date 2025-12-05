# SDUI Quick Start Guide

Get up and running with SDUI in 5 minutes.

## 1. Start Admin Web CRM

```bash
cd packages/admin_web
flutter run -d chrome
```

Open: `http://localhost:8080/builder`

## 2. Build Your First Screen

1. **Click "Text"** in the left sidebar → Adds a text component
2. **Select the component** in canvas → Properties panel opens
3. **Edit "text" property** → Type "Hello SDUI!"
4. **Click Save** (💾) → Enter:
   - Screen ID: `my_first_screen`
   - Tenant ID: `test_tenant`
5. **Click Save**

## 3. Test in Mobile App

### Option A: Using GoRouter Navigation

```dart
// In any screen/widget
context.go('/screen/my_first_screen?tenantId=test_tenant');
```

### Option B: Programmatic Navigation

```dart
final router = GoRouter.of(context);
router.go('/screen/my_first_screen?tenantId=test_tenant');
```

## 4. Add More Components

In the Admin Web CRM:

1. **Add Image**: Click "Image" → Set `url` property to an image URL
2. **Add Button**: Click "Button" → Set `text` property
3. **Add Action**: Select button → Click "Add Action" → Set:
   - Trigger: `onTap`
   - Action Type: `navigate`
   - Payload: `{"destination": "/home"}`

## 5. Reorder Components

Drag the ☰ handle on any component card to reorder.

## Common Component Properties

### fx_text
- `text`: String - The text to display
- `size`: Number - Font size
- `weight`: String - "bold", "normal", etc.
- `color`: String - Hex color (e.g., "#FF0000")

### fx_button
- `text`: String - Button label

### fx_image
- `url`: String - Image URL or asset path
- `width`: Number - Image width
- `height`: Number - Image height

### fx_chip
- `labelText`: String - Chip label
- `backgroundColor`: String - Hex color

## Common Actions

### Navigate to Route
```json
{
  "trigger": "onTap",
  "action": {
    "type": "navigate",
    "payload": {"destination": "/home"}
  }
}
```

### Open URL
```json
{
  "trigger": "onTap",
  "action": {
    "type": "openLink",
    "payload": {"url": "https://example.com"}
  }
}
```

### Show Message
```json
{
  "trigger": "onTap",
  "action": {
    "type": "showSnackBar",
    "payload": {"message": "Hello!"}
  }
}
```

## Troubleshooting

**Screen not loading?**
- Check backend API is running
- Verify screen ID exists
- Check network logs

**Component not showing?**
- Ensure component is registered in `sdui_setup.dart`
- Check component props are correct

**Action not working?**
- Verify action type is supported
- Check payload format

## Next Steps

- Read full guide: `SDUI_USAGE_GUIDE.md`
- Check architecture: `SDUI_IMPLEMENTATION_STATUS.md`
- Explore components: `fx_components_package/lib/`

