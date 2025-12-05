# How to View SDUI Screens in Your App

## Quick Navigation Guide

### Method 1: Using the Test Button (Easiest)

1. **In your running `main_app`**, go to the **Home screen**
2. You'll see a **"Test SDUI Screen"** button
3. Click it to navigate to a test screen
4. **Note**: You need to create the screen first in Admin Web

### Method 2: Programmatic Navigation

Add this code anywhere in your app (e.g., in a button's `onPressed`):

```dart
// Navigate to your SDUI screen
context.go('/screen/SCREEN_ID?tenantId=TENANT_ID');
```

**Example:**
```dart
ElevatedButton(
  onPressed: () {
    context.go('/screen/home_v1?tenantId=tenant_123');
  },
  child: const Text('View SDUI Screen'),
)
```

### Method 3: Direct URL (Web Only)

If running on web, navigate directly to:
```
http://localhost:PORT/screen/SCREEN_ID?tenantId=TENANT_ID
```

---

## Step-by-Step: View Your First Screen

### Step 1: Create Screen in Admin Web

1. **Start Admin Web**:
   ```bash
   cd packages/admin_web
   flutter run -d chrome
   ```

2. **Build a screen**:
   - Click "Text" → Set text to "Hello SDUI!"
   - Click "Button" → Set text to "Click Me"
   - **Save** with:
     - Screen ID: `my_first_screen`
     - Tenant ID: `test_tenant`

### Step 2: View in Mobile App

**Option A: Use Test Button**
- Go to Home screen in your app
- Click "Test SDUI Screen" button
- Change the screen ID in the code to `my_first_screen`

**Option B: Add Navigation Code**

In any screen, add:
```dart
ElevatedButton(
  onPressed: () {
    context.go('/screen/my_first_screen?tenantId=test_tenant');
  },
  child: const Text('View My Screen'),
)
```

---

## Route Format

```
/screen/:screenId?tenantId=:tenantId
```

**Parameters:**
- `screenId` (required): The screen ID you saved in Admin Web
- `tenantId` (optional): Tenant ID for multi-tenant support

**Examples:**
```dart
// With tenant ID
context.go('/screen/home_v1?tenantId=tenant_123');

// Without tenant ID (uses default)
context.go('/screen/home_v1');
```

---

## Common Issues & Solutions

### Error: "Failed to load screen"

**Causes:**
1. Screen doesn't exist in backend
2. Network error
3. Backend API not running

**Solutions:**
1. **Create the screen first** in Admin Web CRM
2. **Check backend API** is running
3. **Verify screen ID** matches what you saved
4. **Check network logs** for API errors

### Error: "LateInitializationError: Field '_terimalLoggingConfigutation'"

**Solution:** This is now fixed! The CodeScout logging is automatically initialized.

### Screen shows "No components to display"

**Cause:** Screen exists but has no components

**Solution:** Add components in Admin Web and save again

---

## Where to Add Navigation

You can add navigation buttons in:

1. **Home Screen** (already has test button)
2. **Settings Screen** - Add a ListTile:
   ```dart
   ListTile(
     leading: const Icon(Icons.dynamic_form),
     title: const Text('View SDUI Screen'),
     onTap: () {
       context.go('/screen/your_screen_id?tenantId=your_tenant_id');
     },
   )
   ```
3. **Profile Screen** - Same as above
4. **Any Custom Screen** - Add button anywhere

---

## Testing Checklist

- [ ] Admin Web is running
- [ ] Screen created and saved in Admin Web
- [ ] Screen ID noted (e.g., `home_v1`)
- [ ] Tenant ID noted (e.g., `tenant_123`)
- [ ] Mobile app is running
- [ ] Navigation code added or test button used
- [ ] Screen loads successfully
- [ ] Components render correctly
- [ ] Actions work (buttons, navigation, etc.)

---

## Quick Reference

| Action | Code |
|--------|------|
| Navigate to SDUI screen | `context.go('/screen/SCREEN_ID?tenantId=TENANT_ID')` |
| Example | `context.go('/screen/home_v1?tenantId=tenant_123')` |
| Route pattern | `/screen/:screenId?tenantId=:tenantId` |

---

## Example: Complete Flow

1. **Admin Web**: Create screen with ID `welcome_screen`, tenant `test_tenant`
2. **Mobile App**: Add button:
   ```dart
   ElevatedButton(
     onPressed: () => context.go('/screen/welcome_screen?tenantId=test_tenant'),
     child: const Text('View Welcome Screen'),
   )
   ```
3. **Click button** → See your customized UI!

---

## Need Help?

- Check `SDUI_QUICK_START.md` for basics
- Check `SDUI_EXAMPLES.md` for example screens
- Check `SDUI_USAGE_GUIDE.md` for detailed documentation

