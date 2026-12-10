import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/widgets/common/wall_backdrop.dart';

Widget _app({double textScale = 1}) {
  return MaterialApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: const Scaffold(
      body: WallBackdrop(
        wallColor: Color(0xFFE8DABB),
        lightColor: Color(0xFFF3E9D0),
        shadeColor: Color(0xFFB8A57E),
        child: Center(child: Text('Aggiungi pianta')),
      ),
    ),
  );
}

void main() {
  testWidgets('paints the shared wall behind its child', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Aggiungi pianta'), findsOneWidget);
    expect(find.byType(WallBackdrop), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fits enlarged child text without overflow', (tester) async {
    await tester.pumpWidget(_app(textScale: 1.5));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
