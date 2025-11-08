import 'package:flutter_test/flutter_test.dart';
import 'package:karmalist/main.dart';

void main() {
  testWidgets('KarmaApp builds', (tester) async {
    await tester.pumpWidget(const KarmaApp());
    // Bas smoke test: app render ho jaye
    expect(find.byType(KarmaApp), findsOneWidget);
  });
}
