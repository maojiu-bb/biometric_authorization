# Biometric Authorization

A Flutter plugin that provides easy-to-use biometric authentication for Android, iOS, and macOS platforms. This plugin allows your app to securely authenticate users using biometric features such as fingerprint, face recognition, and other available biometric methods.

![Platform Support](https://img.shields.io/badge/platform-android%20%7C%20ios%20%7C%20macos-green.svg)
[![Pub Version](https://img.shields.io/pub/v/biometric_authorization.svg)](https://pub.dev/packages/biometric_authorization)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

## Features

- Check if biometric authentication is available on the device
- Verify if biometric credentials are enrolled
- Get a list of available biometric types (fingerprint, face recognition)
- Authenticate users with biometric verification
- Support for both default system UI and custom UI for authentication
- Cross-platform implementations for Android, iOS, and macOS
- Native macOS Touch ID integration with SwiftUI custom UI

## Screenshots

### iOS Authentication

|                                                           Touch ID - System UI                                                           |                                                           Touch ID - Custom UI                                                            |                                                           Face ID - Custom UI                                                           |
| :--------------------------------------------------------------------------------------------------------------------------------------: | :---------------------------------------------------------------------------------------------------------------------------------------: | :-------------------------------------------------------------------------------------------------------------------------------------: |
| ![iOS Touch ID System UI](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/ios-touch-default-pop.png?raw=true) | ![iOS Touch ID Custom UI](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/ios-touch-custom-sheet.png?raw=true) | ![iOS Face ID Custom UI](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/ios-face-custom-sheet.png?raw=true) |

### Android Authentication

|                                                              Default UI                                                              |                                                             Custom UI (Sheet)                                                              |                                                              Custom UI (Dialog)                                                              |
| :----------------------------------------------------------------------------------------------------------------------------------: | :----------------------------------------------------------------------------------------------------------------------------------------: | :------------------------------------------------------------------------------------------------------------------------------------------: |
| ![Android Default UI](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/android-default-sheet.png?raw=true) | ![Android Custom UI (Sheet)](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/android-custom-sheet.png?raw=true) | ![Android Custom UI (Dialog)](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/android-custom-dialog.png?raw=true) |

### macOS Authentication

|                                                              Touch ID - System UI                                                               |                                                              Touch ID - Custom UI                                                              |
| :---------------------------------------------------------------------------------------------------------------------------------------------: | :--------------------------------------------------------------------------------------------------------------------------------------------: |
| ![macOS Touch ID System UI](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/macos-touch-default-dialog.png?raw=true) | ![macOS Touch ID Custom UI](https://github.com/maojiu-bb/biometric_authorization/blob/main/screenshots/macos-touch-custom-dialog.png?raw=true) |

## Platform Support

|            Android            |        iOS        |    macOS     |
| :---------------------------: | :---------------: | :----------: |
| Fingerprint, Face recognition | Face ID, Touch ID |   Touch ID   |
|            API 24+ (example)  |     iOS 13.0+     | macOS 10.15+ |

## Installation

For version 1.3.0, use Flutter 3.41 or later with Dart 3.11 or later.
Run `flutter pub add biometric_authorization` or add this dependency and run `flutter pub get`.

```yaml
dependencies:
  biometric_authorization: ^1.3.0
```

Projects using an older Flutter SDK can stay on 1.2.1 with CocoaPods.

### Swift Package Manager on iOS and macOS

Flutter resolves the native plugin when you build the host application.
Both platforms expose the Swift module `biometric_authorization` and the
library product `biometric-authorization`. The Flutter tool generates the
local `FlutterFramework` dependency. Adding this repository directly to
Xcode as a standalone Swift package skips that step.

For a project that needs to opt in, merge these settings into the **app's**
existing `flutter` section in `pubspec.yaml`.

```yaml
flutter:
  config:
    enable-swift-package-manager: true
```

Run the following commands from the app directory on a Mac with Xcode 15
or newer. Choose the build for the platform you target.

```sh
flutter pub get
flutter build ios --simulator --debug
flutter build macos --debug
```

Open the Runner workspace and check that `FlutterGeneratedPluginSwiftPackage`
depends on `biometric-authorization`. Flutter may still install pods for other
dependencies. To keep this plugin on CocoaPods, set
`enable-swift-package-manager: false` in the app, then run `flutter clean`,
`flutter pub get` and rebuild. Both integrations include the same Swift sources
and `PrivacyInfo.xcprivacy`. See the
[Flutter app migration guide](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers)
for manual project migration and rollback.

The plugin declares iOS 13 and macOS 10.15 as minimum deployment targets.
The selected Xcode and Flutter SDKs can require newer versions. The example
targets iOS 15 and macOS 12 for Xcode 27 compatibility.

### Android Setup

The custom authentication UI uses Jetpack Compose. Use JDK 17 to run Gradle
and install Android SDK Platform 35 for the plugin. The sample app uses
Flutter's Android defaults (compile SDK 36 and min SDK 24 on Flutter 3.41.6).
The plugin uses the host Kotlin version for the Compose compiler.

- **AGP 8** — declare Kotlin 2.0 or later in your Android project as in
  [the example](example/android/settings.gradle.kts). Older Flutter projects
  using Kotlin 1.9.22 through 1.9.25 use a matching Compose compiler 1.5.x.
- **AGP 9** — for built-in Kotlin, use Flutter 3.47 or later and migrate all
  Android plugins in the app. This plugin uses the Kotlin support provided by
  AGP. See [Flutter’s migration guide](https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin).

1. Add the following permission to your `AndroidManifest.xml` file:

```xml
<uses-permission android:name="android.permission.USE_BIOMETRIC" />
```

2. **Important**: You must use `FlutterFragmentActivity` instead of `FlutterActivity` in your Android project. In your `MainActivity.kt` file:

```kotlin
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity: FlutterFragmentActivity() {
    // ...
}
```

### iOS Setup

Add the following to your `Info.plist` file:

```xml
<key>NSFaceIDUsageDescription</key>
<string>Your app needs to authenticate using your biometric data for secure access</string>
```

### macOS Setup

Use a Mac with Touch ID or a compatible Magic Keyboard with Touch ID.
The plugin uses LocalAuthentication and requires no extra Touch ID entitlement.
Use the existing entitlements for your app.

### Verify plugin registration

Run these tests from the checked-out plugin's `example` directory.
For iOS, replace `SIMULATOR_ID` with an ID from `flutter devices`.

```sh
flutter pub get
flutter test integration_test/plugin_integration_test.dart -d macos
flutter test integration_test/plugin_integration_test.dart -d SIMULATOR_ID
```

On Apple silicon with Flutter 3.41.6 and Xcode 27, a generic simulator
build may fail in `lipo -verify_arch` when Flutter passes both architectures.
For local testing, use a simulator-specific xcconfig for a single command.
Keep the plugin's supported architectures unchanged.

```sh
mkdir -p build
printf 'ARCHS = arm64\nONLY_ACTIVE_ARCH = YES\n' > build/simulator.xcconfig
XCODE_XCCONFIG_FILE="$PWD/build/simulator.xcconfig" flutter build ios --simulator --debug
```

The tests check the native platform version, idle cancellation, and dispatch
of an unknown method. They do not start authentication. Use a device with
enrolled biometrics to check the actual system prompt and cancellation.

## Usage

Import the package:

```dart
import 'package:biometric_authorization/biometric_authorization.dart';
import 'package:biometric_authorization/biometric_type.dart';
```

### Check Biometric Availability

```dart
final biometricAuth = BiometricAuthorization();

// Check if biometric authentication is available
bool isAvailable = await biometricAuth.isBiometricAvailable();

// Check if biometric credentials are enrolled
bool isEnrolled = await biometricAuth.isBiometricEnrolled();

// Get available biometric types
List<BiometricType> types = await biometricAuth.getAvailableBiometricTypes();
```

### Authenticate with Biometrics

#### Using Default System UI

```dart
try {
  bool authenticated = await biometricAuth.authenticate(
    reason: 'Please authenticate to access your account',
    title: 'Biometric Authentication',
    confirmText: 'Verify',
  );

  if (authenticated) {
    // User authenticated successfully
    print('Authentication successful');
  } else {
    // Authentication failed or was cancelled
    print('Authentication failed');
  }
} catch (e) {
  print('Error during authentication: $e');
}
```

#### Using Custom UI

On Apple platforms, choose an available type to display the corresponding
custom prompt. If the list is empty or returns `none`, use the system prompt.

```dart
final availableTypes = await biometricAuth.getAvailableBiometricTypes();
final type = availableTypes.firstWhere(
  (type) => type == BiometricType.face || type == BiometricType.fingerprint,
  orElse: () => BiometricType.none,
);
bool authenticated = await biometricAuth.authenticate(
  biometricType: type,
  reason: 'Please authenticate to access your account',
  title: 'Biometric Authentication',
  confirmText: 'Verify',
  useCustomUI: true,
);
```

#### Using Dialog UI (Available on Android)

```dart
bool authenticated = await biometricAuth.authenticate(
  reason: 'Please authenticate to access your account',
  title: 'Biometric Authentication',
  confirmText: 'Verify',
  useCustomUI: true,
  useDialogUI: true,
);
```

### Platform-Specific Parameters

The `authenticate` method has some parameters that behave differently depending on the platform:

- On iOS and macOS, `biometricType` selects the custom prompt when `useCustomUI` is enabled. System authentication uses the default `BiometricType.none`. Android automatically uses the available methods.

- **cancelText**: This parameter is only effective on **Android**. It specifies the text for the cancel button in the authentication dialog. On iOS and macOS, this parameter is ignored.

  ```dart
  // Example for Android - can specify cancelText
  await biometricAuth.authenticate(
    reason: 'Authenticate to continue',
    cancelText: 'Not now',
  );
  ```

## API Reference

### BiometricAuthorization

Main class providing biometric authentication functionality.

#### Methods

- `Future<bool> isBiometricAvailable()` - Checks if biometric authentication is available on the device.
- `Future<bool> isBiometricEnrolled()` - Checks if biometric credentials are enrolled on the device.
- `Future<List<BiometricType>> getAvailableBiometricTypes()` - Gets available biometric types on the device.
- `Future<bool> authenticate({...})` - Authenticates the user with biometrics.
- `Future<bool> stopAuth()` - Requests cancellation of the active prompt. For example, call `await biometricAuth.stopAuth()` when leaving a sign-in flow.

### BiometricType

Enum representing different biometric authentication types:

- `BiometricType.face` - Face recognition (Face ID on iOS, face authentication on Android)
- `BiometricType.fingerprint` - Fingerprint recognition (Touch ID on iOS/macOS, fingerprint on Android)
- `BiometricType.none` - No biometric type available

## Platform-Specific Features

### Android

- Support for both fingerprint and face recognition
- Custom UI option with bottom sheet design
- Support for predictive back gesture navigation on Android 13+
- Handles biometric lockout scenarios gracefully
- Requires `FlutterFragmentActivity` instead of `FlutterActivity`
- The `cancelText` parameter can be used to customize the cancel button text

### iOS

- Native support for Face ID and Touch ID
- Seamless integration with Apple's security framework
- Proper handling of authentication cancelation and errors
- For custom UI, select `BiometricType.face` or `BiometricType.fingerprint` as appropriate
- Custom UI with SwiftUI integration for iOS 13+

### macOS

- Native Touch ID support for compatible Mac hardware
- Beautiful SwiftUI-based custom authentication interface
- Automatic adaptation to system light/dark mode
- Floating window authentication UI with proper focus management
- Backward compatibility with macOS 10.15+ (with appropriate fallbacks for UI elements)
- Use `BiometricType.fingerprint` for the custom Touch ID prompt
- Hardware dependency: Requires Mac with Touch ID sensor

#### macOS Custom UI Features

- **Responsive Design**: Adapts to different window sizes and system themes
- **Animated Elements**: Smooth pulse animations and hover effects
- **Version Compatibility**: Uses SF Symbols on macOS 11+ and Unicode fallbacks on macOS 10.15
- **Native Feel**: Follows macOS design guidelines and interaction patterns

## Example

A full example app is available in the [example](example/) directory.

## Contributing

Contributions are welcome! If you find a bug or want a feature, please open an issue or submit a PR.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
