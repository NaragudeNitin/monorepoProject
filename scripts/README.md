# Workspace Scripts

This repository includes helper scripts for various tasks.

## Scripts

### 1. Pub Utilities (`pub_get_all.sh`)
Helper script to run dependency and clean commands across all Dart/Flutter packages in the monorepo.

- Path: `scripts/pub_get_all.sh`
- Shell: zsh (works fine with bash too)

## Prerequisites
- Flutter SDK on PATH for Flutter packages
- Dart SDK on PATH for pure Dart packages (or just Flutter SDK)

## Make executable
```bash
chmod +x scripts/pub_get_all.sh
```

## Usage
```bash
# Default: run pub get in all packages
./scripts/pub_get_all.sh
# or explicitly
./scripts/pub_get_all.sh get

# Clean build artifacts in all packages
./scripts/pub_get_all.sh clean

# Clean then run pub get in all packages
./scripts/pub_get_all.sh clean-get
```

## What it does
- Discovers all `pubspec.yaml` files under the repo (excludes `build/` and `.dart_tool/`).
- For Flutter packages:
  - Uses `flutter clean` for clean
  - Uses `flutter pub get` for dependencies
- For pure Dart packages:
  - Removes `.dart_tool` and `build/` for clean
  - Uses `dart pub get` (or falls back to `flutter pub get` if `dart` is not on PATH)
- Prints a summary of any packages that failed the requested action.

## Examples
```bash
# Typical refresh after switching branches
./scripts/pub_get_all.sh clean-get

# CI step to ensure deps are fetched
./scripts/pub_get_all.sh get
```

---

### 2. Send Notification Script (`send_notification/`)
Node.js script to send push notifications via Firebase Cloud Messaging.

- Path: `scripts/send_notification/`
- Language: Node.js (ES modules)

#### Quick Start

```bash
# Install dependencies
cd scripts/send_notification
npm install

# Get Firebase service account key from Firebase Console
# Place it as firebase-messaging-key.json in this directory

# Send notification to a token
node send_notification.js --token YOUR_FCM_TOKEN --title "Hello" --body "Test message"

# Send notification to a topic
node send_notification.js --topic all --title "News" --body "Update"
```

For detailed documentation, see [send_notification/README.md](./send_notification/README.md)




