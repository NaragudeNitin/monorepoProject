# Notification Setup Guide

This guide explains how to set up push and in-app notifications for Android, iOS, and Web platforms.

## Prerequisites

1. Firebase project created at [Firebase Console](https://console.firebase.google.com/)
2. FlutterFire CLI installed: `flutter pub global activate flutterfire_cli`

## Setup Steps

### 1. Configure Firebase

Run the following command in the `main_app` directory:

```bash
cd main_app
flutterfire configure
```

This will:
- Connect to your Firebase project
- Generate `firebase_options.dart` with your project configuration
- Configure Android, iOS, and Web platforms

### 2. Android Configuration

The Android configuration is already set up in `android/app/src/main/AndroidManifest.xml`:

- ✅ Internet permission
- ✅ Notification permissions (Android 13+)
- ✅ Firebase Cloud Messaging service
- ✅ Default notification channel

**Additional steps:**
1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/` directory
3. Ensure your `android/build.gradle` includes:
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.4.0'
   }
   ```
4. Ensure your `android/app/build.gradle` includes:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

### 3. iOS Configuration

The iOS configuration is already set up in `ios/Runner/Info.plist`:

- ✅ Background modes for remote notifications
- ✅ Firebase App Delegate configuration

**Additional steps:**
1. Download `GoogleService-Info.plist` from Firebase Console
2. Add it to `ios/Runner/` in Xcode (drag and drop, ensure "Copy items if needed" is checked)
3. Enable Push Notifications capability in Xcode:
   - Open `ios/Runner.xcworkspace` in Xcode
   - Select Runner target → Signing & Capabilities
   - Click "+ Capability" → Add "Push Notifications"
   - Add "Background Modes" → Enable "Remote notifications"
4. Configure APNs (Apple Push Notification service):
   - In Firebase Console → Project Settings → Cloud Messaging
   - Upload your APNs Authentication Key or Certificate

### 4. Web Configuration

The web configuration is set up with the following files:

- ✅ Firebase SDK scripts included in `web/index.html`
- ✅ Service worker (`web/firebase-messaging-sw.js`) for background notifications
- ✅ Manifest configuration with `gcm_sender_id`
- ✅ Service worker registration in `index.html`

**Additional steps:**
1. **Configure VAPID Key in Firebase Console:**
   - Go to Firebase Console → Project Settings → Cloud Messaging
   - Scroll to "Web configuration" section
   - Click "Generate key pair" if you don't have one
   - Copy the key pair (it will be automatically used by the service worker)
   - The service worker is already configured to use your Firebase project settings

2. **Verify Service Worker:**
   - The service worker file `web/firebase-messaging-sw.js` must be accessible at the root of your web app
   - Ensure it's included when you build your Flutter web app
   - Check browser console for service worker registration messages

3. **HTTPS Requirement:**
   - Web push notifications require HTTPS (except for localhost)
   - Make sure your production deployment uses HTTPS
   - For local testing, use `flutter run -d chrome --web-port=8080` (localhost works)

4. **Browser Permissions:**
   - Users must grant notification permissions when prompted
   - The app will request permissions automatically on first load
   - Check browser settings if notifications are blocked

## Usage

### Initialize Notifications

Notifications are automatically initialized when the app starts via `AppInitializer`.

### Using NotificationService

```dart
import 'package:service_layer/service_layer.dart';

// Get the notification service instance
final notificationService = NotificationService();

// Listen to notifications
notificationService.notificationStream.listen((notification) {
  print('Received notification: ${notification.title}');
  // Handle notification tap, navigate, etc.
});

// Show a local notification
await notificationService.showLocalNotification(
  id: 1,
  title: 'Test Notification',
  body: 'This is a test notification',
);

// Subscribe to a topic
await notificationService.subscribeToTopic('news');

// Get FCM token (for sending to your backend)
final token = notificationService.fcmToken;
```

### Handling Notification Taps

The `NotificationService` provides a stream of notifications. You can listen to this stream and handle navigation or actions based on the notification data:

```dart
notificationService.notificationStream.listen((notification) {
  if (notification.data != null) {
    final route = notification.data?['route'];
    if (route != null) {
      // Navigate to the specified route
      // Example: Get.toNamed(route);
    }
  }
});
```

## Testing

### Test Push Notifications

1. **Firebase Console:**
   - Go to Cloud Messaging → Send test message
   - Enter your FCM token (get it from `notificationService.fcmToken`)
   - Send a test notification

2. **Using cURL:**
   ```bash
   curl -X POST https://fcm.googleapis.com/v1/projects/YOUR_PROJECT_ID/messages:send \
     -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
     -H "Content-Type: application/json" \
     -d '{
       "message": {
         "token": "YOUR_FCM_TOKEN",
         "notification": {
           "title": "Test",
           "body": "Test notification"
         }
       }
     }'
   ```

### Test Local Notifications

```dart
await NotificationService().showLocalNotification(
  id: 1,
  title: 'Local Notification',
  body: 'This is a local notification',
);
```

## Platform-Specific Notes

### Android
- Requires Android 6.0 (API level 23) or higher for runtime permissions
- Notification channels are automatically created
- High importance channel is used by default

### iOS
- Requires iOS 10.0 or higher
- User must grant notification permissions
- APNs certificate/key must be configured in Firebase Console

### Web
- Requires HTTPS (except localhost)
- Browser must support Service Workers
- User must grant notification permissions in browser

## Troubleshooting

### Android: Notifications not showing
- Check if notification permissions are granted (Android 13+)
- Verify `google-services.json` is in the correct location
- Check logcat for Firebase errors

### iOS: Notifications not working
- Verify APNs is configured in Firebase Console
- Check if Push Notifications capability is enabled in Xcode
- Ensure `GoogleService-Info.plist` is added to the project
- Check device logs for errors

### Web: Notifications not working
- **Service Worker Issues:**
  - Check browser console for service worker registration errors
  - Verify `firebase-messaging-sw.js` is accessible at `/firebase-messaging-sw.js`
  - Ensure the service worker file is included in your build output
  - Check Application tab in Chrome DevTools → Service Workers

- **VAPID Key Configuration:**
  - Verify VAPID key is configured in Firebase Console → Cloud Messaging → Web configuration
  - The service worker uses the Firebase config automatically, but VAPID key must be set in Firebase Console

- **HTTPS Requirement:**
  - Ensure the app is served over HTTPS (localhost is allowed for testing)
  - Check browser console for mixed content errors

- **Permission Issues:**
  - Check if notification permissions are granted in browser settings
  - Look for permission prompts in the browser
  - Verify `requestPermissions()` is being called in `NotificationService`

- **FCM Token:**
  - Check browser console for FCM token generation errors
  - Verify the token is being generated (check notifications screen in app)
  - Ensure Firebase is properly initialized before requesting token

- **Common Issues:**
  - Clear browser cache and reload
  - Unregister old service workers in Chrome DevTools → Application → Service Workers
  - Check Network tab for failed requests to Firebase services
  - Verify `gcm_sender_id` in `manifest.json` matches your `messagingSenderId`

## Architecture

The notification system follows the existing architecture:

- **Service Layer**: `NotificationService` extends `BaseService`
- **Models**: `NotificationModel` in `service_layer/lib/src/models/notifications/`
- **Initialization**: Handled in `AppInitializer.initializeServices()`
- **Platform Configuration**: Separate files for Android, iOS, and Web

This maintains consistency with the existing codebase structure.

