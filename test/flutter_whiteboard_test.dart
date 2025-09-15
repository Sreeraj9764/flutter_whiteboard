import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_whiteboard/flutter_whiteboard.dart';

void main() {
  testWidgets('FullScreenDrawingBoard builds', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: FullScreenDrawingBoard()));
    expect(find.byType(FullScreenDrawingBoard), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
