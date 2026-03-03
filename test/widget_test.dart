// Widget smoke test — verifies that the app launches without crashing.
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:axelcorbera_techtest/app.dart';

void main() {
  testWidgets('App launches without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: PokeDexApp()));
    // Flush the immediate (0ms) Dio timer so it doesn't remain pending.
    await tester.pump(Duration.zero);
    // Advance past the 3500ms splash delay so that timer also fires and is cleared.
    await tester.pump(const Duration(milliseconds: 3600));
    // Splash screen (and ProviderScope root) should still be present.
    expect(find.byType(ProviderScope), findsOneWidget);
  });
}
