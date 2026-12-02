import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/presentation/screens/add_plant/add_plant_metrics.dart';
import 'package:piantala/presentation/widgets/common/grid_photo_backdrop.dart';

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
          width: 240,
          height: 220,
          child: GridPhotoBackdrop(
            child: Center(
              child: Text('Anteprima', style: PiantalaTheme.standard.body),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets(
    'renders within its photo area using the specified grid metrics',
    (tester) async {
      await tester.pumpWidget(_app());

      expect(AddPlantMetrics.photoGridCellWidth, 19.2);
      expect(AddPlantMetrics.photoGridCellHeight, 19.3);
      expect(AddPlantMetrics.photoGridLineOpacity, 0.45);
      expect(AddPlantMetrics.photoGridBorderWidth, 1);
      expect(
        tester.getSize(find.byType(GridPhotoBackdrop)),
        const Size(240, 220),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('fits enlarged child text without overflow', (tester) async {
    await tester.pumpWidget(_app(textScale: 1.5));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
