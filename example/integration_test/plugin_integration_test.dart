import 'dart:io';

import 'package:biometric_authorization/biometric_authorization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  const platforms = {'ios': 'iOS', 'macos': 'macOS', 'android': 'Android'};
  final platform = kIsWeb ? null : platforms[Platform.operatingSystem];
  final plugin = BiometricAuthorization();
  const channel = MethodChannel('biometric_authorization');
  const timeout = Duration(seconds: 10);

  group('Native biometric plugin', () {
    testWidgets('registers the expected host implementation', (tester) async {
      final version = await plugin.getPlatformVersion().timeout(timeout);
      expect(version, matches('^$platform .+'));
    });

    testWidgets('stopAuth is idempotent while idle', (tester) async {
      // Check the native response before the Dart wrapper can map null to false.
      final stopped = await channel
          .invokeMethod<bool>('stopAuth')
          .timeout(timeout);
      expect(stopped, isFalse);
      expect(await plugin.stopAuth().timeout(timeout), isFalse);
    });

    testWidgets('rejects an unknown method', (tester) async {
      await expectLater(
        channel.invokeMethod<void>('unknownMethod').timeout(timeout),
        throwsA(isA<MissingPluginException>()),
      );
    });
  }, skip: platform == null);
}
