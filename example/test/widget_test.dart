import 'package:biometric_authorization_example/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('displays Android biometric capabilities from the plugin', (
    tester,
  ) async {
    const channel = MethodChannel('biometric_authorization');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'getPlatformVersion':
          return 'Android 15';
        case 'isBiometricAvailable':
        case 'isBiometricEnrolled':
          return true;
        case 'getAvailableBiometricTypes':
          return ['fingerprint'];
        default:
          throw MissingPluginException(call.method);
      }
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Android 15'), findsOneWidget);
    expect(find.text('Yes'), findsNWidgets(2));
    expect(find.text('fingerprint'), findsOneWidget);
  });
}
