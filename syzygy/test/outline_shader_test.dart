import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('outline.frag loads as FragmentProgram', (tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    final program = await FragmentProgram.fromAsset(
      'assets/shaders/outline.frag',
    );
    expect(program, isNotNull);
  });
}
