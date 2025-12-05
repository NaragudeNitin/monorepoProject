import admin from "firebase-admin";
import { readFileSync } from "fs";
import { fileURLToPath } from "url";
import { dirname, join } from "path";
import { existsSync } from "fs";

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

// Get command line arguments
const args = process.argv.slice(2);
const isTopic = args.includes("--topic");
const isToken = args.includes("--token") || (!isTopic && args.length === 0);

// Initialize Firebase Admin
let serviceAccount;
// Try multiple possible file names for the service account key
const possibleKeyFiles = [
  "fynxt-push-test-firebase-adminsdk-fbsvc-44139ec5c7.json", // Your specific file
  "firebase-messaging-key.json", // Standard name
  "service-account-key.json" // Alternative name
];

let keyPath = null;
for (const filename of possibleKeyFiles) {
  const path = join(__dirname, filename);
  if (existsSync(path)) {
    keyPath = path;
    break;
  }
}

if (!keyPath) {
  console.error("❌ Error: Firebase service account key file not found!");
  console.error(`   Tried: ${possibleKeyFiles.join(", ")}`);
  console.error(`   Directory: ${__dirname}`);
  console.error("\n   Please ensure one of these files exists:");
  console.error("   - fynxt-push-test-firebase-adminsdk-fbsvc-44139ec5c7.json");
  console.error("   - firebase-messaging-key.json");
  console.error("\n   Or download from:");
  console.error("   Firebase Console → Project Settings → Service Accounts → Generate New Private Key");
  process.exit(1);
}

console.log(`✅ Found service account key: ${keyPath.split('/').pop()}`);

try {
  const keyFile = readFileSync(keyPath, "utf8");
  serviceAccount = JSON.parse(keyFile);
} catch (error) {
  console.error("❌ Error reading firebase-messaging-key.json:", error.message);
  process.exit(1);
}

try {
  admin.initializeApp({
    credential: admin.credential.cert(serviceAccount)
  });
  console.log("✅ Firebase Admin initialized successfully");
} catch (error) {
  if (error.code === "app/duplicate-app") {
    console.log("ℹ️  Firebase Admin already initialized");
  } else {
    console.error("❌ Error initializing Firebase Admin:", error.message);
    process.exit(1);
  }
}

// Get notification details from command line or use defaults
const getArgValue = (flag) => {
  const index = args.indexOf(flag);
  return index !== -1 && args[index + 1] ? args[index + 1] : null;
};

const title = getArgValue("--title") || "Hello!";
const body = getArgValue("--body") || "Sent from Node.js server";
const token = getArgValue("--token") || null;
const topic = getArgValue("--topic") || null;
let data = getArgValue("--data") ? JSON.parse(getArgValue("--data")) : null;
const platform = getArgValue("--platform") || "all";

// Convert all data values to strings (FCM requirement)
// FCM data payload values must be strings
if (data) {
  const stringifiedData = {};
  for (const [key, value] of Object.entries(data)) {
    stringifiedData[key] = String(value);
  }
  data = stringifiedData;
}

// Build the message
const message = {
  notification: {
    title: title,
    body: body
  }
};

// Add data payload if provided
// Note: All data values are automatically converted to strings (FCM requirement)
if (data) {
  message.data = data;
  console.log(`📦 Data payload: ${JSON.stringify(data)}`);
}

// Platform-specific configurations for better delivery
// These are optional but recommended for iOS and Android

// Check if notification should have action buttons
const hasActions = data && (data.notificationType === "highValueDeal" || data.hasActions === "true" || data.hasActions === true);

// Only add platform-specific configs if targeting all platforms or specific platform
if (platform === "all" || platform === "android") {
  const androidConfig = {
    priority: "high", // Ensures notification is delivered immediately
    notification: {
      sound: "default",
      channelId: "high_importance_channel", // Should match your app's channel ID
      clickAction: "FLUTTER_NOTIFICATION_CLICK" // Opens app when tapped
    }
  };

  // Note: Android action buttons are configured in the Flutter app, not via FCM payload
  // The app reads 'hasActions' or 'notificationType' from the data payload
  // and configures the buttons using AndroidNotificationAction
  // We just need to include the data payload with hasActions/notificationType

  message.android = androidConfig;
}

if (platform === "all" || platform === "ios") {
  // iOS-specific configuration (APNs)
  const apnsConfig = {
    payload: {
      aps: {
        alert: {
          title: title,
          body: body
        },
        sound: "default",
        badge: 1, // Increment badge count
        contentAvailable: true // Enable background data fetch
      }
    }
  };

  // Add action buttons for iOS if needed
  if (hasActions) {
    // iOS uses category to define notification actions
    apnsConfig.payload.aps.category = "DEAL_APPROVAL";
    // Note: The actual action buttons are defined in the app's notification settings
    // This category identifier tells iOS to show the actions configured in the app
  }

  message.apns = apnsConfig;
}

if (platform === "all" || platform === "web") {
  // Web-specific configuration (optional)
  const webpushConfig = {
    notification: {
      title: title,
      body: body,
      icon: "/icons/Icon-192.png", // Path to your web app icon
      badge: "/icons/Icon-192.png"
    }
  };

  // Note: Web action buttons are handled by the app reading the data payload
  // The app will display action buttons in the notification tile based on
  // 'hasActions' or 'notificationType' in the data payload
  // Browser notifications may show actions if supported, but the app handles the UI

  message.webpush = webpushConfig;
}

// Log platform targeting
if (platform === "all") {
  console.log(`📱 Targeting all platforms: Web, Android, iOS`);
} else {
  console.log(`📱 Targeting platform: ${platform}`);
}

// Add target (token or topic)
if (isTopic || topic) {
  const targetTopic = topic || "all";
  message.topic = targetTopic;
  console.log(`📤 Sending notification to topic: ${targetTopic}`);
} else if (token) {
  message.token = token;
  console.log(`📤 Sending notification to token: ${token.substring(0, 20)}...`);
} else {
  console.error("❌ Error: No token or topic provided!");
  console.error("\nUsage:");
  console.error("  Send to token:");
  console.error("    node send_notification.js --token YOUR_FCM_TOKEN");
  console.error("  Send to topic:");
  console.error("    node send_notification.js --topic all");
  console.error("\nOptions:");
  console.error("  --title \"Title\"     Notification title (default: 'Hello!')");
  console.error("  --body \"Body\"       Notification body (default: 'Sent from Node.js server')");
  console.error("  --data '{\"key\":\"value\"}'  Additional data payload (JSON string)");
  console.error("  --platform \"web|android|ios|all\"  Target platform (default: all)");
  console.error("\nExamples:");
  console.error("  node send_notification.js --token YOUR_TOKEN --title \"Test\" --body \"Test message\"");
  console.error("  node send_notification.js --topic news --title \"Breaking\" --body \"News update\"");
  console.error("  node send_notification.js --token YOUR_TOKEN --data '{\"notificationType\":\"highValueDeal\"}'");
  console.error("  node send_notification.js --token YOUR_TOKEN --data '{\"notificationType\":\"dailySummary\"}'");
  process.exit(1);
}

// Send the notification
admin.messaging()
  .send(message)
  .then((response) => {
    console.log("✅ Message sent successfully!");
    console.log("   Message ID:", response);
  })
  .catch((err) => {
    console.error("❌ Error sending message:", err.message);
    if (err.code === "messaging/invalid-registration-token") {
      console.error("   The FCM token is invalid or expired.");
    } else if (err.code === "messaging/registration-token-not-registered") {
      console.error("   The FCM token is not registered.");
    }
    process.exit(1);
  });