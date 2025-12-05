# Notification Badge Implementation Plan

## Overview
Add a notification badge (with incrementing count) to the bell icon in the sidebar header that updates when new notifications are received across all platforms (iOS, Android, Web).

## Current Architecture Analysis

### Existing Components:
1. **NotificationService** (`service_layer/lib/src/services/notification_service.dart`)
   - Has `notificationStream` that emits `NotificationModel` objects
   - Handles notifications across all platforms
   - Singleton pattern

2. **NotificationsController** (`core_app/lib/src/controllers/notifications_controller.dart`)
   - Uses GetX for state management
   - Maintains `RxList<NotificationModel> notifications`
   - Listens to `NotificationService.notificationStream`

3. **HomeShell** (`main_app/lib/src/routing/home_shell.dart`)
   - Contains the bell icon in the AppBar (line 76-79)
   - Uses `FySideBarBase` for layout

4. **FyNavigationItem** (`core_app/lib/src/fy_side_bar/fy_side_bar_children.dart`)
   - Used for sidebar menu items
   - Could potentially show badge on notifications menu item

## Implementation Plan

### Phase 1: Create Notification Badge State Manager

**File**: `core_app/lib/src/providers/notification_badge_provider.dart` (or use existing controller pattern)

**Approach Options:**

#### Option A: Extend NotificationService (Recommended)
- Add `unreadCount` property to `NotificationService`
- Add `Stream<int> unreadCountStream` 
- Increment count when new notification arrives
- Decrement when notifications are marked as read
- Reset when user views notifications screen

#### Option B: Create Separate Badge Provider
- Create `NotificationBadgeProvider` that listens to `NotificationService.notificationStream`
- Maintains unread count separately
- Can be used with Provider, GetX, or ValueNotifier

**Recommendation**: Option A (extend NotificationService) since it's already a singleton and handles all notification logic.

### Phase 2: Create Badge Widget Component

**File**: `core_app/lib/src/fy_side_bar/notification_badge_widget.dart`

**Features:**
- Reusable widget that wraps any icon/widget
- Shows badge with count when count > 0
- Shows red dot when count = 0 (optional)
- Animates when count changes
- Handles large numbers (99+)

**Widget Signature:**
```dart
class NotificationBadge extends StatelessWidget {
  final Widget child;
  final int count;
  final Color? badgeColor;
  final Color? textColor;
  final bool showZero;
  
  const NotificationBadge({
    required this.child,
    required this.count,
    this.badgeColor,
    this.textColor,
    this.showZero = false,
  });
}
```

### Phase 3: Update NotificationService

**Changes to `service_layer/lib/src/services/notification_service.dart`:**

1. Add unread count tracking:
   ```dart
   int _unreadCount = 0;
   final StreamController<int> _unreadCountController = StreamController<int>.broadcast();
   
   int get unreadCount => _unreadCount;
   Stream<int> get unreadCountStream => _unreadCountController.stream;
   ```

2. Increment on new notification:
   - In `_handleForegroundMessage()`: increment and emit
   - In background handler: increment and emit (via platform channel or shared state)

3. Add methods to manage count:
   ```dart
   void incrementUnreadCount() {
     _unreadCount++;
     _unreadCountController.add(_unreadCount);
   }
   
   void resetUnreadCount() {
     _unreadCount = 0;
     _unreadCountController.add(_unreadCount);
   }
   
   void decrementUnreadCount() {
     if (_unreadCount > 0) {
       _unreadCount--;
       _unreadCountController.add(_unreadCount);
     }
   }
   ```

### Phase 4: Update HomeShell UI

**Changes to `main_app/lib/src/routing/home_shell.dart`:**

1. Import notification service and badge widget
2. Listen to unread count stream
3. Wrap bell icon with NotificationBadge widget
4. Update when count changes

**Implementation:**
```dart
// In _buildHeader() method, replace IconButton with:
StreamBuilder<int>(
  stream: NotificationService().unreadCountStream,
  initialData: NotificationService().unreadCount,
  builder: (context, snapshot) {
    final count = snapshot.data ?? 0;
    return NotificationBadge(
      count: count,
      child: IconButton(
        icon: const Icon(Icons.notifications_outlined),
        onPressed: () {
          // Reset count when user opens notifications
          NotificationService().resetUnreadCount();
          context.push('/notifications');
        },
      ),
    );
  },
)
```

### Phase 5: Handle Background Notifications

**Challenge**: Background notifications need to update count even when app is not active.

**Solutions:**

1. **Local Storage**: Store unread count in SharedPreferences/Hive
   - Increment when background notification received
   - Read on app startup
   - Sync with stream

2. **Platform Channels**: Use method channel to communicate from native code
   - Less recommended, more complex

3. **Firebase Messaging Background Handler**: 
   - Update count in background handler
   - Store in local storage
   - Sync on app resume

**Recommended**: Use SharedPreferences to persist count, sync on app startup.

### Phase 6: Optional - Add Badge to Sidebar Navigation Item

If you want to show badge on a notifications menu item in sidebar:

**Changes to `FyNavigationItem`:**

1. Add optional `badgeCount` parameter
2. Update `_build()` method to show badge when count > 0
3. Use similar StreamBuilder pattern

## Implementation Steps

### Step 1: Create Badge Widget
- [ ] Create `notification_badge_widget.dart`
- [ ] Implement badge UI with count display
- [ ] Add animation for count changes
- [ ] Handle edge cases (large numbers, zero count)

### Step 2: Extend NotificationService
- [ ] Add unread count properties and stream
- [ ] Add increment/reset/decrement methods
- [ ] Update notification handlers to increment count
- [ ] Add persistence (SharedPreferences)

### Step 3: Update HomeShell
- [ ] Import required dependencies
- [ ] Replace bell icon with StreamBuilder + Badge
- [ ] Handle navigation and count reset

### Step 4: Test Across Platforms
- [ ] Test on iOS (foreground, background, terminated)
- [ ] Test on Android (foreground, background, terminated)
- [ ] Test on Web
- [ ] Verify count persistence across app restarts

### Step 5: Optional Enhancements
- [ ] Add badge to sidebar navigation item
- [ ] Add animation when count changes
- [ ] Add haptic feedback
- [ ] Add sound notification (optional)

## Technical Considerations

### State Management
- **Current**: Uses GetX in controllers, but HomeShell is a StatefulWidget
- **Solution**: Use StreamBuilder with NotificationService stream (no dependency on GetX)

### Persistence
- **Storage**: Use `shared_preferences` package (likely already in dependencies)
- **Key**: `'notification_unread_count'`
- **Sync**: Read on app startup, write on count change

### Performance
- StreamController is broadcast (efficient for multiple listeners)
- Badge widget rebuilds only when count changes
- Consider debouncing if needed

### Edge Cases
- App killed while notification arrives → count should persist
- Multiple notifications arrive simultaneously → count should increment correctly
- User clears notifications → count should reset
- Count exceeds 99 → show "99+" format

## Dependencies

Check if these are already in `pubspec.yaml`:
- `shared_preferences` (for persistence)
- Already have: `firebase_messaging`, `flutter_local_notifications`

## Files to Create/Modify

### New Files:
1. `core_app/lib/src/fy_side_bar/notification_badge_widget.dart`

### Modified Files:
1. `service_layer/lib/src/services/notification_service.dart` - Add unread count tracking
2. `main_app/lib/src/routing/home_shell.dart` - Update bell icon with badge
3. `service_layer/pubspec.yaml` - Add `shared_preferences` if not present

### Optional Files:
1. `core_app/lib/src/fy_side_bar/fy_side_bar_children.dart` - Add badge support to FyNavigationItem

## Testing Checklist

- [ ] Badge appears when notification received in foreground
- [ ] Badge appears when notification received in background
- [ ] Badge appears when notification received while app terminated
- [ ] Count increments correctly with multiple notifications
- [ ] Count resets when user opens notifications screen
- [ ] Count persists across app restarts
- [ ] Badge shows "99+" for counts > 99
- [ ] Badge hides when count is 0
- [ ] Works on iOS
- [ ] Works on Android
- [ ] Works on Web

## Future Enhancements

1. **Mark as Read**: Individual notification read status
2. **Badge on Sidebar**: Show badge on notifications menu item
3. **Custom Badge Styles**: Different colors/styles per notification type
4. **Notification Categories**: Separate counts for different notification types
5. **Server Sync**: Sync unread count with backend





