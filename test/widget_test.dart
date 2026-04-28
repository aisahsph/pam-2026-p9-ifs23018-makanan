import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pam_p9_2026_ifs23018/main.dart';

void main() {
  testWidgets('App shows Info Makanan screen', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('Info Makanan'), findsOneWidget);
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
