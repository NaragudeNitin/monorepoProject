# Quick Start Guide

## Step 1: Install Dependencies

```bash
cd scripts/send_notification
npm install
```

## Step 2: Verify Service Account Key

Your service account key file is already in place:
- `fynxt-push-test-firebase-adminsdk-fbsvc-44139ec5c7.json` ✅

The script will automatically detect and use this file.

## Step 3: Get FCM Token from Your App

1. Run your Flutter app on web:
   ```bash
   cd main_app
   flutter run -d chrome
   ```

2. Navigate to the **Notifications** screen

3. Copy the **FCM Token** displayed there (you can expand it and copy the full token)

## Step 4: Send a Notification

### Basic Example

```bash
node send_notification.js --token "YOUR_FCM_TOKEN_HERE"
```

### With Custom Title and Body

```bash
node send_notification.js \
  --token "YOUR_FCM_TOKEN_HERE" \
  --title "Hello from Script!" \
  --body "This notification was sent using the Node.js script"
```

### Send to a Topic (All Subscribers)

```bash
node send_notification.js \
  --topic all \
  --title "Announcement" \
  --body "Important update for everyone"
```

### With Additional Data

```bash
node send_notification.js \
  --token "YOUR_FCM_TOKEN_HERE" \
  --title "New Message" \
  --body "You have a new message" \
  --data '{"type":"message","id":"123","route":"/notifications"}'
```

### Platform-Specific Notifications

```bash
# Send to Android only
node send_notification.js \
  --token "YOUR_ANDROID_TOKEN" \
  --platform android \
  --title "Android Test" \
  --body "Android notification"

# Send to iOS only
node send_notification.js \
  --token "YOUR_IOS_TOKEN" \
  --platform ios \
  --title "iOS Test" \
  --body "iOS notification"

# Send to Web only
node send_notification.js \
  --token "YOUR_WEB_TOKEN" \
  --platform web \
  --title "Web Test" \
  --body "Web notification"
```

## Example Commands

### Test Notification
```bash
node send_notification.js \
  --token "dKx8Yz9abc123..." \
  --title "Test" \
  --body "Testing push notifications"
```

### Send to News Topic
```bash
node send_notification.js \
  --topic news \
  --title "Breaking News" \
  --body "Latest updates available"
```

## Troubleshooting

### "Firebase service account key file not found"
- Make sure you're in the `scripts/send_notification/` directory
- Verify the file `fynxt-push-test-firebase-adminsdk-fbsvc-44139ec5c7.json` exists

### "Invalid registration token"
- Get a fresh FCM token from your app's notifications screen
- Make sure the token is for the correct Firebase project (`fynxt-push-test`)

### "Permission denied"
- Verify the service account has Cloud Messaging permissions
- Check that the key file is for the correct Firebase project

## Platform Support

✅ **Works on all platforms:**
- **Web**: Browser push notifications
- **Android**: Native Android notifications
- **iOS**: Native iOS notifications via APNs

By default, notifications are sent to all platforms with optimized configurations. Use `--platform` to target a specific platform.

## Tips

- You can use the copy button in the notifications screen to get the FCM token easily
- Tokens can expire, so get a fresh one if sending fails
- Use topics for broadcasting to multiple users
- Use tokens for sending to specific devices
- Each platform (Web/Android/iOS) has its own unique FCM token
- Use `--platform` flag to optimize notifications for specific platforms


