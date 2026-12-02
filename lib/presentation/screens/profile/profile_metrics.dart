import 'dart:math' as math;
import 'dart:ui';

import 'package:piantala/presentation/widgets/common/paper_component_metrics.dart';

export 'package:piantala/presentation/widgets/common/paper_component_metrics.dart'
    show PaperShadowLayer;

/// Misure della Bacheca. Le coordinate sono quelle della scheda di design
/// (390 x 732 fino alla base della cornice); la schermata scala tutto con
/// `FittedBox`, quindi qui non ci sono fattori di scala.
abstract class ProfileMetrics {
  static const double degreesToRadians = math.pi / 180;

  static const double boardWidth = 390;
  /// Altezza del design: si adatta allo schermo tra questi due valori.
  static const double minBoardHeight = 700;
  static const double maxBoardHeight = 780;
  static const double boardBottomMargin = 8;
  static const double corkContentTopInset = 22;
  static const double accountOverhang = 6;
  static const double rowGapMin = 2;
  static const double postItTopOffset = 4;
  static const double versionTopOffset = 6;
  static const double maxTextScale = 1.15;

  /// Spazio in basso occupato dalla barra di navigazione (px logici).
  static const double navigationReserve = 12;
  static const int wallGrainCount = 1600;
  static const int wallBlotchCount = 36;
  static const int wallStrokeCount = 90;

  static const Offset wireLeft = Offset(52, 82);
  static const Offset wireLeftControlA = Offset(90, 60);
  static const Offset wireLeftControlB = Offset(150, 40);
  static const Offset wireApex = Offset(195, 30);
  static const Offset wireRightControlA = Offset(240, 40);
  static const Offset wireRightControlB = Offset(300, 60);
  static const Offset wireRight = Offset(338, 82);
  static const Offset nailCenter = Offset(195, 28);
  static const Offset ringLeft = Offset(52, 84);
  static const Offset ringRight = Offset(338, 84);
  static const double wireStrokeWidth = 2.4;
  static const double wireDotWidth = 1.2;
  static const double wireDotDash = 2.2;
  static const double wireDotGap = 3.2;
  static const double nailRadius = 5;
  static const double ringRadius = 5;

  static const double frameLeft = 4;
  static const double frameTop = 68;
  static const double frameWidth = 382;
  static const double frameRadius = 18;
  static const double frameBevel = 15;
  static const double frameOutlineWidth = 1.4;
  static const double frameVignetteOpacity = 0.30;
  static const int frameGrainSeed = 11;
  static const int frameGrainLines = 7;
  static const List<PaperShadowLayer> frameShadows = [
    PaperShadowLayer(3, 5, 0.16, 5),
    PaperShadowLayer(7, 11, 0.10, 12),
  ];

  static const double corkLeft = 19;
  static const double corkTop = 83;
  static const double corkWidth = 352;
  static const double corkRadius = 6;
  static const int corkSeed = 7;
  static const int corkSpeckCount = 520;
  static const int corkPatchCount = 16;

  static const List<PaperShadowLayer> paperShadowLayers =
      PaperComponentMetrics.paperShadowLayers;
  static const double paperEdgeJitter = PaperComponentMetrics.paperEdgeJitter;
  static const double paperEdgeStep = PaperComponentMetrics.paperEdgeStep;
  static const double paperOutlineWidth =
      PaperComponentMetrics.paperOutlineWidth;
  static const double cropMarkOverhang = PaperComponentMetrics.cropMarkOverhang;

  static const double pinRadius = PaperComponentMetrics.tactilePinRadius;
  static const double pinBoxFactor = PaperComponentMetrics.tactilePinBoxFactor;

  static const double polaroidLeft = 38;
  static const double polaroidWidth = 146;
  static const double polaroidHeight = 166;
  static const double polaroidRotation = -4;
  static const double polaroidPhotoLeft = 9;
  static const double polaroidPhotoTop = 14;
  static const double polaroidPhotoWidth = 128;
  static const double polaroidPhotoHeight = 108;
  static const double polaroidNameTop = 128;
  static const double polaroidNameHeight = 32;
  static const double polaroidNameFontSize = 20;
  static const double tapeWidth = 56;
  static const double tapeHeight = 20;
  static const double tapeTopOffset = 14;
  static const double tapeRotation = -6;
  static const int avatarMaxDimensionPx = 512;
  static const int avatarImageQuality = 85;

  static const double postItLeft = 204;
  static const double postItSize = 148;
  static const double postItRotation = 3;
  static const double postItFold = 34;
  static const double postItPadding = 14;
  static const double postItTitleFontSize = 15;
  static const double postItTimeFontSize = 40;
  static const double postItSubtitleFontSize = 12;
  static const double postItPinCenterY = 8;
  static const double postItGap = 6;

  static const double mapLeft = 32;
  static const double mapWidth = 326;
  static const double mapHeight = 180;
  static const double mapRotation = -1;
  static const double mapRulerStep = 9;
  static const double mapPillLeft = 196;
  static const double mapPillTop = 47;
  static const double mapPillHorizontalPadding = 10;
  static const double mapPillVerticalPadding = 5;
  static const double mapPillFontSize = 13;
  static const double mapPillDotSize = 14;
  static const double mapPillDotLeft = 171;
  static const double mapPillDotTop = 54;
  static const double mapPillGap = 5;
  static const double chevronSize = 16;

  static const double permissionsLeft = 36;
  static const double permissionsWidth = 208;
  static const double permissionsHeight = 178;
  static const double permissionsRotation = 1;
  static const double permissionsPaddingLeft = 14;
  static const double permissionsPaddingTop = 12;
  static const double permissionsPaddingRight = 12;
  static const double permissionsPaddingBottom = 10;
  static const double permissionsTitleFontSize = 20;
  static const double permissionsRowSpacing = 5;
  static const double permissionsTitleRowGap = 6;
  static const double permissionsDiscSize = 19;
  static const double permissionsDiscCheckSize = 12;
  static const double permissionsDashLength = 3;
  static const double permissionsDashGap = 2.4;
  static const double permissionsLabelFontSize = 12;
  static const double permissionsStatusFontSize = 11;

  static const double versionLeft = 274;
  static const double versionWidth = 82;
  static const double versionHeight = 98;
  static const double versionRotation = -3;
  static const double versionTagLeft = 4;
  static const double versionTagTop = 24;
  static const double versionTagWidth = 74;
  static const double versionTagHeight = 70;
  static const double versionTagCut = 9;
  static const Offset versionPinCenter = Offset(27, 4);
  static const Offset versionHoleCenter = Offset(25, 34);
  static const double versionHoleRadius = 2.6;
  static const double versionTitleFontSize = 11;
  static const double versionNumberFontSize = 16;

  static const double accountLeft = 45;
  static const double accountWidth = 300;
  static const double accountHeight = 44;
  static const double accountRotation = -0.6;
  static const double accountPaddingH = 12;
  static const double accountTitleFontSize = 11;
  static const double accountSubtitleFontSize = 13;

  static const double languageOptionFontSize = 30;
  static const double languageRowVerticalPadding = 10;
  static const double languageUnderlineWidth = 1.6;
  static const double dividerOpacity = 0.28;

  static const double wheelPickerHeight = 156;
  static const double wheelItemExtent = 42;
  static const double wheelColumnWidth = 74;
  static const double wheelSelectedFontSize = 32;
  static const double wheelUnselectedFontSize = 20;
  static const double wheelSeparatorFontSize = 28;
  static const double wheelUnselectedOpacity = 0.4;
  static const double wheelDividerWidth = 54;

  static const double permissionReasonFontSize = 13;
  static const double permissionDialogRowGap = 12;
  static const double permissionTitleDotGap = 6;

  static const double avatarGridSpacing = 12;
  static const double avatarItemSize = 64;
  static const double avatarItemRadius = 10;
  static const double avatarItemBorderWidth = 2;
  static const double avatarCheckSize = 18;
  static const double avatarPreviewImageSize = 44;
  static const double avatarPreviewHeight = 60;
  static const double avatarPreviewBorderWidth = 1;
  static const double avatarPreviewFontSize = 13;

  static const int hoursInDay = 24;
  static const int minutesInHour = 60;
}
