import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/icon_pill_button.dart';

Widget _app({required VoidCallback onPressed, double textScale = 1}) {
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
          width: 220,
          child: IconPillButton(
            label: 'Galleria',
            icon: Icons.photo_library_outlined,
            onPressed: onPressed,
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('has at least a 48 dp target, semantics, and invokes callback', (
    tester,
  ) async {
    var pressed = 0;
    await tester.pumpWidget(_app(onPressed: () => pressed++));

    final semantics = tester.ensureSemantics();
    final button = find.byType(IconPillButton);
    final size = tester.getSize(button);
    expect(
      size.width,
      greaterThanOrEqualTo(AddPlantMetrics.iconPillMinimumTarget),
    );
    expect(
      size.height,
      greaterThanOrEqualTo(AddPlantMetrics.iconPillMinimumTarget),
    );
    expect(
      tester.getSemantics(button),
      matchesSemantics(
        label: 'Galleria',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );

    await tester.tap(button);
    expect(pressed, 1);
    semantics.dispose();
  });

  testWidgets('fits enlarged text without overflow', (tester) async {
    await tester.pumpWidget(_app(onPressed: () {}, textScale: 1.5));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
