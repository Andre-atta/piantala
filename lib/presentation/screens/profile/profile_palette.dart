import 'dart:ui';

import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';

/// Colori della Bacheca che non hanno ancora un token nel tema.
/// Quando il design si stabilizza, spostarli in `piantala_theme.dart`.
abstract class ProfilePalette {
  static const Color clear = Color(0x00000000);

  static const Color wall = Color(0xFFE8DABB);
  static const Color wallLight = Color(0xFFF3E9D0);
  static const Color wallShade = Color(0xFFB8A57E);

  static const Color wireBase = Color(0xFF5A4126);
  static const Color wireDots = Color(0xFFA98B5E);
  static const Color metalGrey = Color(0xFF8C8C86);
  static const Color metalDark = Color(0xFF5E5E58);
  static const Color metalLight = Color(0xFFC9C9C2);

  static const Color woodTopLight = Color(0xFFCDA06C);
  static const Color woodTopDark = Color(0xFFB58655);
  static const Color woodLeftLight = Color(0xFFC39765);
  static const Color woodLeftDark = Color(0xFFA97B4D);
  static const Color woodRightLight = Color(0xFF94673F);
  static const Color woodRightDark = Color(0xFF7E5632);
  static const Color woodBottomLight = Color(0xFF8F643C);
  static const Color woodBottomDark = Color(0xFF76502D);
  static const Color woodGrain = Color(0xFF5A3A20);
  static const Color woodHighlight = Color(0xFFF0D2A4);
  static const Color frameShadow = Color(0xFF4A3A28);

  static const Color cork = Color(0xFFC9A678);
  static const Color corkLight = Color(0xFFE2C79B);
  static const Color corkDark = Color(0xFF7A5A34);
  static const Color corkShade = Color(0xFF5A3A20);

  static const Color shadowInk = PaperComponentMetrics.paperShadowInk;

  static const Color tape = Color(0xFFE6DAC0);
  static const Color tapeEdge = Color(0xFFA89268);
  static const Color tapeShine = Color(0x59FFFFFF);
  static const Color photoTop = Color(0xFFD8EEC0);
  static const Color photoBottom = Color(0xFFBFDDA2);
  static const Color postItFold = Color(0xFFD9B95C);

  static const Color mapPaper = Color(0xFFE9D9A8);
  static const Color mapEdge = Color(0xFFA9843F);
  static const Color mapInk = Color(0xFF6E5A32);
  static const Color mapPath = Color(0xFFA8925F);
  static const Color landFill = Color(0xFFA3B18A);
  static const Color landHalo = Color(0xFF8FA27A);
}
