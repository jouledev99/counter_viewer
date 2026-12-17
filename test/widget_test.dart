import 'package:flutter_test/flutter_test.dart';
import 'package:counter_viewer/main.dart';

void main() {
  testWidgets('Local simulation counts, pauses and resets', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.text('Simulate event'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Event 1'), findsOneWidget);
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Simulation paused'), findsOneWidget);
    await tester.tap(find.text('Simulate event'), warnIfMissed: false);
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
    await tester.tap(find.text('Resume'));
    await tester.pump();
    await tester.tap(find.text('Simulate event'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect(find.text('No simulated events yet'), findsOneWidget);
  });
}
