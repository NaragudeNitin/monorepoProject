# Send Notification Script

This script allows you to send push notifications via Firebase Cloud Messaging (FCM) using the Firebase Admin SDK.

## Prerequisites

1. **Node.js** (v14 or higher) installed
2. **Firebase Service Account Key** (see setup below)

## Setup

### 1. Install Dependencies

```bash
cd scripts/send_notification
npm install
```

### 2. Get Firebase Service Account Key

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project (e.g., `fynxt-push-test`)
3. Click on the gear icon ⚙️ → **Project Settings**
4. Go to the **Service Accounts** tab
5. Click **Generate New Private Key**
6. Download the JSON file
7. Rename it to `firebase-messaging-key.json`
8. Place it in the `scripts/send_notification/` directory

⚠️ **Important**: Never commit `firebase-messaging-key.json` to version control! It's already in `.gitignore`.

## Quick Links

- 📘 **[How to Send Notifications with Action Buttons](./HOW_TO_SEND_WITH_ACTIONS.md)** - Step-by-step guide for sending notifications with Accept/Reject buttons

## Usage

### Send to a Specific Token (FCM Token)

```bash
# Basic usage (sends to all platforms: Web, Android, iOS)
node send_notification.js --token YOUR_FCM_TOKEN

# With custom title and body
node send_notification.js --token YOUR_FCM_TOKEN --title "Hello!" --body "This is a test notification"

# Target specific platform
node send_notification.js --token YOUR_FCM_TOKEN --platform android --title "Android Test"
node send_notification.js --token YOUR_FCM_TOKEN --platform ios --title "iOS Test"
node send_notification.js --token YOUR_FCM_TOKEN --platform web --title "Web Test"

# With additional data payload
node send_notification.js --token YOUR_FCM_TOKEN --title "Update" --body "New data available" --data '{"route":"/notifications","id":"123"}'

# Send notification with action buttons (Accept/Reject)
node send_notification.js --token YOUR_FCM_TOKEN --title "Deal Approval" --body "Review this deal" --data '{"notificationType":"highValueDeal","hasActions":"true"}'
```

### Send to a Topic

```bash
# Send to a topic (all platforms)
node send_notification.js --topic all

# Send to a specific topic with custom message
node send_notification.js --topic news --title "Breaking News" --body "Latest updates"

# Send to topic for specific platform
node send_notification.js --topic news --platform android --title "Android News"
```

### Using npm scripts

```bash
# Send to token (interactive)
npm run send-token

# Send to topic
npm run send-topic
```

## Getting FCM Token

To get an FCM token:

1. Run your Flutter app on the desired platform (Web, Android, or iOS)
2. Navigate to the Notifications screen
3. Copy the FCM token displayed there
4. Use it with the `--token` flag

**Note**: Each platform (Web, Android, iOS) generates its own unique FCM token. Use the token from the platform you want to target.

## Examples

### Example 1: Send test notification to a token

```bash
node send_notification.js \
  --token "dKx8Yz9...your-token-here" \
  --title "Test Notification" \
  --body "This is a test from the script"
```

### Example 2: Send notification to all subscribers of "news" topic

```bash
node send_notification.js \
  --topic news \
  --title "Breaking News" \
  --body "Important update for all subscribers"
```

### Example 3: Send notification with custom data

```bash
node send_notification.js \
  --token "dKx8Yz9...your-token-here" \
  --title "New Message" \
  --body "You have a new message" \
  --data '{"type":"message","sender":"John","messageId":"123"}'
```

### Example 4: Send to Android only

```bash
node send_notification.js \
  --token "YOUR_ANDROID_TOKEN" \
  --platform android \
  --title "Android Notification" \
  --body "This will only be sent to Android devices"
```

### Example 5: Send to iOS only

```bash
node send_notification.js \
  --token "YOUR_IOS_TOKEN" \
  --platform ios \
  --title "iOS Notification" \
  --body "This will only be sent to iOS devices"
```

### Example 6: Send to Web only

```bash
node send_notification.js \
  --token "YOUR_WEB_TOKEN" \
  --platform web \
  --title "Web Notification" \
  --body "This will only be sent to web browsers"
```

### Example 7: Send regular notification (dailySummary type)

```bash
node send_notification.js \
  --token "YOUR_FCM_TOKEN" \
  --title "Daily Summary" \
  --body "Your daily summary is ready" \
  --data '{"notificationType":"dailySummary"}'
```

### Example 8: Send notification with action buttons (highValueDeal type)

```bash
node send_notification.js \
  --token "YOUR_FCM_TOKEN" \
  --title "High Value Deal Alert" \
  --body "A deal worth $1M requires your approval" \
  --data '{"notificationType":"highValueDeal","hasActions":"true"}'
```

**Note**: Action buttons are configured in the Flutter app, not in the FCM payload. The FCM payload only signals that actions should be shown via the data payload. The app reads `hasActions` or `notificationType: "highValueDeal"` and configures the buttons using `AndroidNotificationAction` (Android) or notification categories (iOS).

### Example 9: Send other notification types

```bash
# Deal moved notification
node send_notification.js \
  --token "YOUR_FCM_TOKEN" \
  --title "Deal Status Changed" \
  --body "A deal has moved to a new stage" \
  --data '{"notificationType":"dealMoved","badgeCount":5}'

# Opportunity risk notification
node send_notification.js \
  --token "YOUR_FCM_TOKEN" \
  --title "Risk Alert" \
  --body "An opportunity requires attention" \
  --data '{"notificationType":"opportunityRisk"}'
```

## Notification Types

The app supports different notification types that display differently in the UI:

- **`dailySummary`** (default): Regular notification without action buttons
- **`highValueDeal`**: Notification with action buttons (e.g., Approve/Reject)
- **`dealMoved`**: Notification about deal status changes (can include `badgeCount` in data)
- **`opportunityRisk`**: Risk-related opportunity notifications

To specify a notification type, include it in the `--data` payload:

```bash
--data '{"notificationType":"highValueDeal"}'
```

## Customizing Notification Appearance

You can customize the notification tile appearance using data fields in the FCM payload:

### Icon Customization
- `icon`: Icon name (e.g., `'notification_important'`, `'notifications'`, `'info'`, `'warning'`, `'error'`)
- `iconColor`: Icon color as hex string (e.g., `'#FF9800'` or `'FF9800'`)

### Button Customization
- `acceptText`: Text for accept button (default: `'Accept'`)
- `rejectText`: Text for reject button (default: `'Reject'`)
- `acceptIcon`: Icon name for accept button (default: `'check'`)
- `rejectIcon`: Icon name for reject button (default: `'close'`)
- `acceptColor`: Accept button color as hex string (default: `'#4CAF50'` - green)
- `rejectColor`: Reject button color as hex string (default: `'#F44336'` - red)
- `acceptButtonType`: Button style - `'filled'` or `'outlined'` (default: `'filled'`)
- `rejectButtonType`: Button style - `'filled'` or `'outlined'` (default: `'outlined'`)

### Content Customization
- `title`: Override notification title (uses FCM notification title if not provided)
- `description` or `body`: Override notification body/description
- `timestamp`: Custom timestamp as ISO string (e.g., `'2024-01-15T10:30:00Z'`)

### Example: Fully Customized Notification

```bash
node send_notification.js \
  --token YOUR_FCM_TOKEN \
  --title "Deal Approval Required" \
  --body "A high-value deal needs your approval" \
  --data '{
    "notificationType": "highValueDeal",
    "hasActions": "true",
    "icon": "notification_important",
    "iconColor": "#FF9800",
    "acceptText": "Approve",
    "rejectText": "Decline",
    "acceptIcon": "check",
    "rejectIcon": "close",
    "acceptColor": "#4CAF50",
    "rejectColor": "#F44336",
    "acceptButtonType": "filled",
    "rejectButtonType": "outlined",
    "description": "Deal worth $1M requires immediate approval"
  }'
```

### Supported Icon Names
- `'check'`, `'accept'`, `'approve'` → ✓ icon
- `'close'`, `'reject'`, `'cancel'` → ✗ icon
- `'notification_important'`, `'important'` → ⚠ icon
- `'notifications'`, `'notification'` → 🔔 icon
- `'info'` → ℹ icon
- `'warning'` → ⚠ icon
- `'error'` → ❌ icon
- `'done'` → ✓ icon
- `'delete'` → 🗑 icon

## Command Line Options

| Option | Description | Required | Default |
|--------|-------------|----------|---------|
| `--token` | FCM token of the target device | Yes (if not using topic) | - |
| `--topic` | Topic name to send to | Yes (if not using token) | - |
| `--title` | Notification title | No | "Hello!" |
| `--body` | Notification body | No | "Sent from Node.js server" |
| `--data` | Additional data payload (JSON string) | No | - |
| `--platform` | Target platform: `web`, `android`, `ios`, or `all` | No | `all` |

### Platform-Specific Features

When you specify a platform, the script automatically configures:

- **Android**: High priority delivery, notification channel, click action
- **iOS**: APNs payload with badge, sound, and background data fetch
- **Web**: Web push notification with icon and badge
- **All** (default): Optimized configuration for all platforms

## Error Handling

The script will show helpful error messages for common issues:

- **Invalid token**: Token is malformed or expired
- **Token not registered**: Device is no longer registered
- **Missing key file**: Service account key not found
- **Invalid JSON**: Data payload is not valid JSON

## Platform Support

✅ **This script works for all platforms:**
- **Web**: Browser push notifications
- **Android**: Native Android notifications with proper channel configuration
- **iOS**: Native iOS notifications via APNs with badge and sound support

The script automatically applies platform-specific optimizations when you use the `--platform` flag, or sends optimized notifications to all platforms by default.

## Security Notes

- ⚠️ **Never commit** `firebase-messaging-key.json` to version control
- ⚠️ Keep your service account key secure
- ⚠️ Use environment variables in production
- ⚠️ Restrict service account permissions in Firebase Console

## Troubleshooting

### "firebase-messaging-key.json not found"
- Make sure you've downloaded the service account key from Firebase Console
- Rename it to `firebase-messaging-key.json`
- Place it in the `scripts/send_notification/` directory

### "Invalid registration token"
- The FCM token might be expired or invalid
- Get a fresh token from your app's notifications screen
- Make sure the token is for the correct Firebase project

### "Permission denied"
- Check that your service account has the necessary permissions
- Verify the service account key is for the correct Firebase project


