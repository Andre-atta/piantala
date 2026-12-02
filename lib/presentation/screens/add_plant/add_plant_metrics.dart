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
  static const addPlantSheetRotationDegrees = -0.4;
  static const addPlantSheetSeed = 8;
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
  static const placeTitleFontSize = 24.0;
  static const double placeTitleLineHeight = 30.0 / placeTitleFontSize;
  static const placeTitleRotationDegrees = -1.0;
  static const placeRoomCardWidth = 318.0;
  static const placeRoomCardHeight = 84.0;
  static const placeRoomCardBorderWidth = 1.0;
  static const placeRoomCardSpacing = 8.0;
  static const placeRoomCardFirstRotationDegrees = -0.6;
  static const placeRoomCardSecondRotationDegrees = 0.7;
  static const placeRoomNameLeft = 22.0;
  static const placeRoomNameTop = 8.0;
  static const placeRoomNameFontSize = 36.0;
  static const double placeRoomNameLineHeight = 44.0 / placeRoomNameFontSize;
  static const placeRoomExposureTop = 52.0;
  static const placeRoomExposureFontSize = 13.0;
  static const double placeRoomExposureLineHeight =
      18.0 / placeRoomExposureFontSize;
  static const placeRoomPinCenter = Offset(14, -5);
  static const placeRoomPinRadius = 6.0;
  static const placeRoomPinBorderWidth = 1.2;
  static const placeRoomSelectionBadgeSize = 26.0;
  static const placeRoomSelectionBadgeRight = 14.0;
  static const placeRoomSelectionBadgeTop = 29.0;
  static const placeRoomSelectionBadgeBorderWidth = 1.3;
  static const placeRoomSelectionCheckWidth = 2.2;
  static const placeRoomRibbonWidth = 70.0;
  static const placeRoomRibbonHeight = 18.0;
  static const placeRoomRibbonLeft = 24.0;
  static const placeRoomRibbonTop = -9.0;
  static const placeRoomRibbonRotationDegrees = -2.0;
  static const placeRoomRibbonBorderOpacity = 0.6;
  static const placeRoomRibbonBorderWidth = 1.0;
  static const placeRoomNameTextRightInset = 52.0;
  static const placeNewRoomLinkDistance = 2.0;
  static const placeNewRoomLinkHeight = 48.0;
  static const placeNewRoomLinkLetterSpacing = 1.56;
  static const placeCultivationTitleGap = 10.0;
  static const placeCultivationCardTopGap = 44.0;
  static const placeCultivationCardWidth = 150.0;
  static const placeCultivationCardHeight = 100.0;
  static const placeCultivationCardSecondLeft = 168.0;
  static const placeCultivationCardRotationDegrees = <double>[-1, 1];
  static const placeCultivationCardBorderWidth = 1.4;
  static const placeCultivationCardDashLength = 5.0;
  static const placeCultivationCardDashGap = 4.0;
  static const placeCultivationCardBadgeSize = 26.0;
  static const placeCultivationCardBadgeInset = 8.0;
  static const placeCultivationLabelFontSize = 13.0;
  static const placeCultivationLabelLetterSpacing = 1.3;
  static const placeCultivationIconWidth = 34.0;
  static const placeCultivationIconHeight = 46.0;
  static const placeCultivationCardContentTop = 12.0;
  static const placeCultivationIconLabelGap = 2.0;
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
  static const photoGridRotationDegrees = -0.8;
  static const photoContentWidth = 318.0;
  static const photoTitleFontSize = 22.0;
  static const double photoTitleLineHeight = 30.0 / photoTitleFontSize;
  static const photoTitleRotationDegrees = -1.0;
  static const photoFrameWidth = 318.0;
  static const photoFrameHeight = 276.0;
  static const photoTitleToFrameGap = 46.0;
  static const photoEmptyLabelColor = Color(0xFFFAF7EF);
  static const photoEmptyLabelPadding = EdgeInsets.symmetric(
    horizontal: 8,
    vertical: 4,
  );
  static const photoActionsLeft = 16.0;
  static const photoActionWidth = 132.0;
  static const photoActionGap = 22.0;
  static const photoActionsTopGap = 24.0;
  static const photoCameraVerticalOffset = 2.0;
  static const photoGuidanceTopGap = 20.0;
  static const photoGuidanceFontSize = 13.0;
  static const double photoGuidanceLineHeight = 19.0 / photoGuidanceFontSize;
}
