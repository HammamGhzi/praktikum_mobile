import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_flutter/counter_widget.dart';

void main() {
  testWidgets('Counter mulai dari 0 dan bertambah saat tombol ditekan',
      (WidgetTester tester) async {

    // 1. Render widget
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: CounterWidget())));

    // 2. Verifikasi tampilan awal
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // 3. Simulasi user tap tombol
    await tester.tap(find.byKey(const Key('plus')));
    await tester.pump(); // trigger rebuild

    // 4. Verifikasi state berubah
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);

    // 5. Tap lagi
    await tester.tap(find.byKey(const Key('plus')));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
  });
}