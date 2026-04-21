// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:integration_test/integration_test.dart';
// import 'package:mockmate/main.dart' as app;
// void main() {
//   // IMPORTANT: Integration test ke liye ye line must hai
//   IntegrationTestWidgetsFlutterBinding.ensureInitialized();
//
//   testWidgets("Counter increment test", (WidgetTester tester) async {
//     // App launch karein
//     app.main();
//     await tester.pumpAndSettle();
//
//     // + button ko tap karein
//     await tester.tap(find.byIcon(Icons.add));
//     await tester.pumpAndSettle();
//
//     // Verify karein ki counter 1 ho gaya
//     expect(find.text('1'), findsOneWidget);
//   });
// }