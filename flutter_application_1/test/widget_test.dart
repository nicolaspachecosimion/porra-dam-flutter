import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Arranca Porra DAM', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: PorraApp()));
  });
}