import 'package:code_assets/code_assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../hook/build.dart' as hook;

void main() {
  // Targets without prebuilt BrainFlow libraries must not fail the app build;
  // the hook bundles nothing (and downloads nothing).
  for (final (os, arch, sdk) in [
    (OS.iOS, Architecture.arm64, IOSSdk.iPhoneOS),
    (OS.iOS, Architecture.arm64, IOSSdk.iPhoneSimulator),
    (OS.macOS, Architecture.arm64, null),
    (OS.windows, Architecture.x64, null),
  ]) {
    test('hook bundles nothing for $os/$arch ${sdk ?? ''}', () async {
      await testCodeBuildHook(
        mainMethod: hook.main,
        targetOS: os,
        targetArchitecture: arch,
        targetIOSSdk: sdk ?? IOSSdk.iPhoneOS,
        check: (input, output) {
          expect(output.assets.code, isEmpty);
        },
      );
    });
  }
}
