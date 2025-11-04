# 🛰️ VPN App — Flutter + Supabase + WireGuard

A complete **VPN application** built with **Flutter**, allowing users to connect securely to VPN servers (from **ProtonVPN**) with authentication handled by **Supabase**.  
The app supports **email/password signup**, **Google login**, **password reset**, and uses **Riverpod** for state management and **flutter_secure_storage** for secure local data storage.

---

## 🧩 Features

- 🔐 **Full Authentication System** using [Supabase Auth]:
  - Sign up with email/password  
  - Login  
  - Reset password  
  - Login with Google

- 🌐 **Secure VPN Connection** using:
  - [`wireguard_flutter`](https://pub.dev/packages/wireguard_flutter)
  - Custom interface setup (`wg0`) connected to stored VPN servers

- ⚙️ **State Management** powered by [`flutter_riverpod`](https://riverpod.dev)
- 💾 **Secure Storage** via [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage)
- 📡 **Network Traffic Monitoring** (upload/download speed) via Android’s `TrafficStats`
- 🛰️ **Automatic Connection Probing** to detect no-internet or reconnect automatically


---

## ⚡ Core VPN Logic

Main file:  
`lib/manager/vpn_notifier`

Handles:
- VPN connection with WireGuard
- Periodic connection probing
- Real-time speed monitoring via `MethodChannel`

```dart
static const platform = MethodChannel('com.example.vpn_app/vpn');
final wireguard = WireGuardFlutter.instance;
```

Android channel implementation:  
`android/app/src/main/kotlin/com/example/vpn_app/MainActivity.kt`

```kotlin
MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.example.vpn_app/vpn")
  .setMethodCallHandler { call, result -> ... }
```

---

## 🧠 Workflow Overview

1. User logs in or signs up via Supabase.  
2. After successful authentication:
   - VPN servers are fetched from the `VPN_SERVERS` table in Supabase.
   - Data is securely stored locally using `flutter_secure_storage`.
3. When a server is selected:
   - Its configuration is passed to `WireGuardFlutter`.
   - The app tracks connection state changes (`connected`, `disconnected`, etc.).
4. Upload/download speeds are monitored via native Android `TrafficStats`.

---

## 🧰 Tech Stack & Libraries

| Function | Library |
|----------|----------|
| UI Framework | Flutter / Material |
| State Management | Riverpod |
| Authentication & Database | Supabase |
| VPN Integration | wireguard_flutter |
| Secure Local Storage | flutter_secure_storage |
| Network Traffic | Android TrafficStats |
| JSON Encoding | jsonEncode / jsonDecode |

---

## 🗄️ Supabase Database Structure

### Table: `VPN_SERVERS`

| Field | Type | Description |
|-------|------|-------------|
| `id` | integer | Unique server ID |
| `server` | text | Server or country name |
| `ip` | text | Server IP address |
| `config` | text | WireGuard configuration (text format) |
| `flag` | text | the country associated with each VPN server’s location |

---

## 🚀 How to Run Locally

### 1️⃣ Requirements
- Flutter SDK (v3.0 or later)  
- Android Studio / VSCode  
- A [Supabase](https://supabase.io) account  
- Google OAuth credentials (for Google login)

### 2️⃣ Install dependencies
```bash
flutter pub get
```

### 3️⃣ Configure Supabase
Initialize Supabase in your app:

```dart
Supabase.initialize(
  url: 'https://your-project.supabase.co',
  anonKey: 'YOUR_SUPABASE_ANON_KEY',
);
```

### 4️⃣ Run the app
```bash
flutter run
```

---

## 🔍 Additional Notes

- `flutter_secure_storage` ensures encrypted local data storage.  
- `VpnNotifier` uses `Timer` and `StreamSubscription` for real-time reactive state updates.  
- The app performs connection checks (TCP/UDP probes) to detect network loss and automatically attempt reconnection.  
- Internet connectivity is verified via `1.1.1.1:53` (Cloudflare DNS).

---

## 🧩 VPN Connection States

| State | Description |
|--------|-------------|
| `connecting` | Attempting to connect |
| `connected` | Connection established |
| `disconnected` | Disconnected from VPN |
| `reconnecting` | Trying to reconnect |
| `noInternet` | No internet connection detected |

---

## 📸 Screenshots

| Onboarding | Login | Sign Up |
|---------|--------|---------|
| <img src="assests/images/app_screen_shots/onboarding.png" width="220"/>  | <img src="assests/images/app_screen_shots/login.png" width="220"/>  | <img src="assests/images/app_screen_shots/signUP.png" width="220"/>  |

| Reset Password | Home |
|---------|---------|
| <img src="assests/images/app_screen_shots/reset.png" width="220"/>  | <img src="assests/images/app_screen_shots/home.png" width="220"/>  |




---
