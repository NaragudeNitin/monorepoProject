# Firebase Setup Instructions for Notifications

## Current Status

✅ **Web is configured** - Firebase is set up for web platform
⚠️ **Android/iOS need configuration** - You need to get the actual app IDs from Firebase Console

## Steps to Complete Setup

### 1. Get Android App ID

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: `fynxt-push-test`
3. Click the gear icon ⚙️ → Project Settings
4. Scroll down to "Your apps" section
5. Find your Android app (or create one if it doesn't exist)
6. Copy the **App ID** (format: `1:1088549254251:android:xxxxxxxxxxxxx`)
7. Replace `YOUR_ANDROID_APP_ID` in `main_app/lib/firebase_options.dart` with the actual App ID

### 2. Get iOS App ID

1. In the same Firebase Console → Project Settings
2. Find your iOS app (or create one if it doesn't exist)
3. Copy the **App ID** (format: `1:1088549254251:ios:xxxxxxxxxxxxx`)
4. Replace `YOUR_IOS_APP_ID` in `main_app/lib/firebase_options.dart` with the actual App ID
5. Also update `iosBundleId` with your actual iOS bundle ID (e.g., `com.yourcompany.mainApp`)

### 3. Download Configuration Files

#### For Android:
1. Download `google-services.json` from Firebase Console
2. Place it in: `main_app/android/app/`

#### For iOS:
1. Download `GoogleService-Info.plist` from Firebase Console
2. Add it to `main_app/ios/Runner/` in Xcode (drag and drop, ensure "Copy items if needed" is checked)

### 4. Verify Setup

After completing the above steps:

1. **For Web**: Should work immediately - check the notifications screen for FCM token
2. **For Android**: 
   - Run `flutter pub get` in `main_app` directory
   - Build and run the app
   - Check logs for FCM token
3. **For iOS**:
   - Open `main_app/ios/Runner.xcworkspace` in Xcode
   - Enable Push Notifications capability
   - Build and run the app
   - Check logs for FCM token

## Testing Notifications

### Test Local Notifications
- Open the Notifications screen in the app
- Tap the "Send test" button
- You should see a local notification appear

### Test Push Notifications
1. Get your FCM token from the notifications screen (it will be displayed if initialized)
2. Go to Firebase Console → Cloud Messaging → Send test message
3. Enter your FCM token
4. Send a test notification
5. You should receive it on your device

## Troubleshooting

### If FCM Token is null:
- Check that Firebase is properly initialized (check console logs)
- Verify `firebase_options.dart` has correct values
- For Android: Ensure `google-services.json` is in the correct location
- For iOS: Ensure `GoogleService-Info.plist` is added to Xcode project

### If notifications don't appear:
- Check device notification permissions (Settings → Apps → Your App → Notifications)
- Check console logs for errors
- Verify Firebase project is active and billing is enabled (if required)

### If initialization fails:
- Check that all dependencies are installed: `flutter pub get`
- Verify Firebase project ID matches in all configuration files
- Check network connectivity

## Current Configuration

- **Project ID**: `fynxt-push-test`
- **Web**: ✅ Configured
- **Android**: ⚠️ Needs App ID
- **iOS**: ⚠️ Needs App ID and Bundle ID






