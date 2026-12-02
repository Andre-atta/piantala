import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_stepper.dart';

Widget _app({double textScale = 1}) {
  return MaterialApp(
    theme: ThemeData(
      extensions: const <ThemeExtension<dynamic>>[PiantalaTheme.standard],
    ),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 360,
          child: AddPlantStepper(
            currentStep: 1,
            labels: const ['Specie', 'Posto', 'Foto'],
            semanticsLabels: const [
              'Specie, completato',
              'Posto, corrente',
              'Foto, da fare',
            ],
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('shows current and completed steps with accessible labels', (
    tester,
  ) async {
    await tester.pumpWidget(_app());

    final semantics = tester.ensureSemantics();
    expect(find.text('SPECIE'), findsOneWidget);
    expect(find.text('POSTO'), findsOneWidget);
    expect(find.text('FOTO'), findsOneWidget);
    expect(find.bySemanticsLabel('Specie, completato'), findsOneWidget);
    expect(find.bySemanticsLabel('Posto, corrente'), findsOneWidget);
    expect(find.bySemanticsLabel('Foto, da fare'), findsOneWidget);
    expect(
      tester.getSize(find.byType(AddPlantStepper)).height,
      greaterThanOrEqualTo(48),
    );
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });

  testWidgets('fits enlarged step labels without overflow', (tester) async {
    await tester.pumpWidget(_app(textScale: 1.5));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
