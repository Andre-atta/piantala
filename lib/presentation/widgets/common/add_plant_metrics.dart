import 'package:material_ui/material_ui.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';

abstract class AddPlantMetrics {
  static const iconPillMinimumTarget = 48.0;
  static const iconPillHorizontalPadding = 14.0;
  static const iconPillVerticalPadding = 10.0;
  static const iconPillIconLabelSpacing = 8.0;
  static const iconPillIconSize = 20.0;
  static const iconPillOutlineWidth = 1.0;
  static const iconPillPressedOffset = 2.0;
  static const iconPillAnimationMilliseconds = 120;
  static const iconPillShadowOffsets = <Offset>[
    Offset(0, 6),
    Offset(0, 4),
    Offset(0, 2),
  ];
  static const iconPillShadowOpacity = <double>[0.14, 0.18, 0.24];
  static const iconPillShapePoints = <Offset>[
    Offset(0.03, 0.14),
    Offset(0.18, 0.08),
    Offset(0.39, 0.11),
    Offset(0.62, 0.07),
    Offset(0.83, 0.10),
    Offset(0.97, 0.06),
    Offset(0.99, 0.78),
    Offset(0.94, 0.94),
    Offset(0.68, 0.97),
    Offset(0.41, 0.92),
    Offset(0.15, 0.96),
    Offset(0.02, 0.82),
  ];

  static const footerTagWidth = 128.0;
  static const speciesResultNameFontSize = 19.0;
  static const speciesResultCardHeight = 64.0;
  static const speciesResultSpacingBeforeCards = 4.0;
  static const speciesResultDividerHeight = 12.0;
  static const speciesTitleFontSize = 24.0;
  static const speciesSheetRotationDegrees = -0.4;
  static const speciesSheetBorderWidth = 1.2;
  static const speciesSheetTapeWidth = 116.0;
  static const speciesSheetTapeHeight = 30.0;
  static const speciesSheetTapeLeft = 111.0;
  static const speciesSheetTapeRotationDegrees = -3.0;
  static const speciesTitleRotationDegrees = -1.0;
  static const double speciesTitleLineHeight = 30.0 / speciesTitleFontSize;
  static const speciesStepperUnderlineWidth = 1.5;
  static const speciesManualCheckboxSize = 32.0;
  static const speciesManualLabelFontSize = 15.0;
  static const speciesSearchToNameGap = 40.0;
  static const speciesNameToManualGap = 36.0;
  static const speciesTagOverlapBelowSheet = 62.0;
  static const speciesSheetFooterReserve = 124.0;
  static const speciesTapeFillOpacity = 0.65;
  static const speciesTapeBorderOpacity = 0.5;
  static const speciesBackTagRotationDegrees = -1.0;
  static const speciesNextTagRotationDegrees = 1.2;
  static const double speciesResultNameLineHeight =
      26.0 / speciesResultNameFontSize;
  static const speciesResultScientificFontSize = 13.0;
  static const double speciesResultScientificLineHeight =
      18.0 / speciesResultScientificFontSize;
  static const List<PaperShadowLayer> speciesPaperShadowLayers = [
    PaperShadowLayer(4, 5, 0.10, 0),
    PaperShadowLayer(3, 4, 0.14, 0),
    PaperShadowLayer(1.5, 2, 0.18, 0),
  ];

  static const stepperNodeDiameter = 22.0;
  static const stepperCurrentDotDiameter = 7.0;
  static const stepperMinimumHeight = 48.0;
  static const stepperLineWidth = 1.0;
  static const stepperLineDashLength = 4.0;
  static const stepperLineDashGap = 4.0;
  static const stepperLabelSpacing = 4.0;
  static const double stepperNodeShiftFraction = 1 / 15;

  static const photoGridCellWidth = 19.2;
  static const photoGridCellHeight = 19.3;
  static const photoGridLineOpacity = 0.45;
  static const photoGridBorderWidth = 1.0;
  static const photoGridRotationDegrees = -0.5;
}
