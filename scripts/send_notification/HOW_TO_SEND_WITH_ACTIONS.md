# How to Send Notifications with Action Buttons

This guide shows you how to send notifications with Accept/Reject action buttons using the Node.js script.

## Quick Start

### 1. Get Your FCM Token

First, get the FCM token from your app:
- Run your Flutter app
- Navigate to the Notifications screen
- Copy the FCM token displayed

### 2. Send Notification with Actions

#### Basic Notification with Actions (Simple)

```bash
node send_notification.js \
  --token YOUR_FCM_TOKEN \
  --title "Deal Approval Required" \
  --body "A high-value deal needs your approval" \
  --data '{"notificationType":"highValueDeal","hasActions":"true"}'
```

This will:
- ✅ Show action buttons in system notifications (Android/Web)
- ✅ Display Accept/Reject buttons in the app's notification tile
- ✅ Use default button text ("Accept" and "Reject")
- ✅ Use default colors (green for Accept, red for Reject)

#### Customized Notification with Actions (Full Control)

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

## Required Data Fields for Actions

To enable action buttons, include these in the `--data` payload:

| Field | Required | Description | Default |
|-------|----------|-------------|---------|
| `notificationType` | ✅ | Must be `"highValueDeal"` | - |
| `hasActions` | ✅ | Must be `"true"` | - |
| `acceptText` | ❌ | Text for accept button | `"Accept"` |
| `rejectText` | ❌ | Text for reject button | `"Reject"` |
| `acceptColor` | ❌ | Accept button color (hex) | `"#4CAF50"` (green) |
| `rejectColor` | ❌ | Reject button color (hex) | `"#F44336"` (red) |
| `acceptButtonType` | ❌ | `"filled"` or `"outlined"` | `"filled"` |
| `rejectButtonType` | ❌ | `"filled"` or `"outlined"` | `"outlined"` |

## Examples

### Example 1: Simple Action Notification

```bash
node send_notification.js \
  --token "dKx8Yz9...your-token" \
  --title "Approval Needed" \
  --body "Please review this deal" \
  --data '{"notificationType":"highValueDeal","hasActions":"true"}'
```

### Example 2: Custom Button Text

```bash
node send_notification.js \
  --token "dKx8Yz9...your-token" \
  --title "Deal Review" \
  --body "A deal requires your attention" \
  --data '{
    "notificationType": "highValueDeal",
    "hasActions": "true",
    "acceptText": "Approve Deal",
    "rejectText": "Reject Deal"
  }'
```

### Example 3: Custom Colors and Styles

```bash
node send_notification.js \
  --token "dKx8Yz9...your-token" \
  --title "Urgent Approval" \
  --body "Time-sensitive deal approval" \
  --data '{
    "notificationType": "highValueDeal",
    "hasActions": "true",
    "acceptText": "Yes",
    "rejectText": "No",
    "acceptColor": "#00C853",
    "rejectColor": "#D32F2F",
    "acceptButtonType": "filled",
    "rejectButtonType": "filled"
  }'
```

### Example 4: Fully Customized

```bash
node send_notification.js \
  --token "dKx8Yz9...your-token" \
  --title "Deal Approval" \
  --body "Review this high-value opportunity" \
  --data '{
    "notificationType": "highValueDeal",
    "hasActions": "true",
    "icon": "notification_important",
    "iconColor": "#FF6F00",
    "acceptText": "Approve",
    "rejectText": "Decline",
    "acceptIcon": "check",
    "rejectIcon": "close",
    "acceptColor": "#2E7D32",
    "rejectColor": "#C62828",
    "acceptButtonType": "filled",
    "rejectButtonType": "outlined",
    "description": "Deal worth $2.5M requires immediate approval"
  }'
```

## Platform-Specific Behavior

### How Action Buttons Work

**Important**: Action buttons are configured in the Flutter app, not directly in the FCM payload. The FCM payload only signals that actions should be shown by including `hasActions: "true"` or `notificationType: "highValueDeal"` in the data payload.

### Android
- Action buttons are configured in the app using `AndroidNotificationAction`
- The app reads `hasActions` or `notificationType` from the FCM data payload
- Button text in the app's notification tile comes from `acceptText` and `rejectText` in data payload
- System notification buttons use the app's configuration
- Actions are: `"accept"` and `"reject"`

### iOS
- Uses notification category `"DEAL_APPROVAL"` (set in FCM payload)
- Action buttons are configured in the app's notification settings
- The category identifier triggers the actions configured in the app
- Button text in the app's notification tile comes from `acceptText` and `rejectText` in data payload

### Web
- Action buttons appear in the app's notification tile (not browser notifications)
- Button text comes from `acceptText` and `rejectText` in data payload
- The app reads the data payload and displays custom buttons in the UI
- Actions are: `"accept"` and `"reject"`

## Troubleshooting

### Actions Not Showing

1. **Check data payload**: Ensure `"hasActions": "true"` and `"notificationType": "highValueDeal"` are included
2. **Check platform**: Some platforms require app-side configuration (especially iOS)
3. **Check token**: Make sure you're using a valid FCM token

### Button Text Not Custom

- Ensure `acceptText` and `rejectText` are in the data payload
- All data values are automatically converted to strings (FCM requirement)
- Use JSON format: `'{"acceptText":"Approve","rejectText":"Decline"}'`
- **Note**: Button text in system notifications (Android/iOS) is configured in the app. The `acceptText`/`rejectText` in the data payload is used for the app's notification tile UI.

### Colors Not Applied

- Colors are only applied in the app's notification tile (not system notifications)
- Use hex format: `"#4CAF50"` or `"4CAF50"` (with or without `#`)
- Colors must be valid hex color codes

## Testing

1. **Get FCM Token**: Run app → Notifications screen → Copy token
2. **Send Test**: Use one of the examples above
3. **Check System Notification**: Action buttons should appear
4. **Check App**: Open app → Notifications screen → See custom tile with buttons

## Next Steps

- See `README.md` for full documentation
- See examples in `README.md` for more notification types
- Customize appearance using data fields (see "Customizing Notification Appearance" in README)

