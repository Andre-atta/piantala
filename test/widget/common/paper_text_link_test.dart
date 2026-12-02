import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/presentation/widgets/common/paper_text_link.dart';

void main() {
  testWidgets('supports uppercase labels with wavy underlines', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          extensions: const <ThemeExtension<dynamic>>[PiantalaTheme.standard],
        ),
        home: Scaffold(
          body: PaperTextLink(
            label: 'Manual entry',
            uppercaseLabel: true,
            wavyUnderline: true,
            onPressed: () {},
          ),
        ),
      ),
    );

    final link = tester.widget<Text>(find.text('MANUAL ENTRY'));
    expect(link.style?.decoration, TextDecoration.underline);
    expect(link.style?.decorationStyle, TextDecorationStyle.wavy);
    expect(tester.takeException(), isNull);
  });
}
