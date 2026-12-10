// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Piantala';

  @override
  String get appTagline => 'Your pocket garden';

  @override
  String get loginTagline => 'Your plants, one shelf at a time.';

  @override
  String get loginPrivacyNotice => 'By continuing, you accept';

  @override
  String get loginPrivacyLink => 'the Privacy Policy';

  @override
  String get loginPrivacyOpenError => 'Unable to open the privacy policy.';

  @override
  String get appTosNotice => 'By signing in you accept the Terms of Service';

  @override
  String get authSignInWithGoogle => 'Continue with Google';

  @override
  String get authSignInWithEmail => 'Sign in with email';

  @override
  String get authSheetTitleLogin => 'Sign in';

  @override
  String get authSheetTitleRegister => 'Create account';

  @override
  String get authSheetTitleReset => 'Reset password';

  @override
  String get authSheetSubtitleReset =>
      'Enter your email. If it\'s linked to an account, you\'ll receive instructions.';

  @override
  String get authSheetSubtitleLogin =>
      'Use a valid email address and a secure password.';

  @override
  String get authRegisterPrivacyNotice => 'By creating an account, you accept';

  @override
  String get authFieldName => 'Name';

  @override
  String get authFieldEmail => 'Email';

  @override
  String get authFieldPassword => 'Password';

  @override
  String get authFieldConfirmPassword => 'Confirm password';

  @override
  String get authButtonLogin => 'Sign in';

  @override
  String get authButtonRegister => 'Create account';

  @override
  String get authButtonSendReset => 'Send instructions';

  @override
  String get authButtonForgotPassword => 'Forgot password?';

  @override
  String get authButtonGoToRegister => 'Don\'t have an account? Sign up';

  @override
  String get authButtonGoToLogin => 'Already have an account? Sign in';

  @override
  String get authButtonBackToLogin => 'Back to sign in';

  @override
  String get authValidationNameEmpty => 'Enter your name';

  @override
  String get authValidationEmailInvalid => 'Enter a valid email address';

  @override
  String get authValidationPasswordTooShort => 'Use at least 6 characters';

  @override
  String get authValidationPasswordMismatch => 'Passwords do not match';

  @override
  String get paperTextFieldShowPassword => 'Show password';

  @override
  String get paperTextFieldHidePassword => 'Hide password';

  @override
  String get authResetEmailSent =>
      'If the address is linked to an account, you\'ll receive instructions.';

  @override
  String get authErrorInvalidCredential => 'Email or password is incorrect.';

  @override
  String get authErrorEmailAlreadyInUse => 'This email is already in use.';

  @override
  String get authErrorWeakPassword =>
      'Choose a password with at least 6 characters.';

  @override
  String get authErrorTooManyRequests => 'Too many attempts. Try again later.';

  @override
  String get authErrorNetwork => 'No or unstable connection. Please try again.';

  @override
  String get authErrorInvalidEmail => 'Enter a valid email address.';

  @override
  String get authErrorGeneric =>
      'We couldn\'t complete the request. Please try again.';

  @override
  String get homeEmptyShelfTitle => 'Your shelf is empty';

  @override
  String get homeEmptyShelfSubtitle =>
      'Add your first plant\nusing the + button';

  @override
  String homeEmptyRoomTitle(String roomName) {
    return '$roomName is empty';
  }

  @override
  String get homeEmptyRoomSubtitle => 'Add a plant and assign it\nto this room';

  @override
  String get homeButtonAddPlant => 'Add plant';

  @override
  String get homeLabelUnassigned => 'Unassigned';

  @override
  String get homeLabelAllPlants => 'All plants';

  @override
  String get homeTooltipLogout => 'Logout';

  @override
  String homeRoomMeta(int count, String exposure) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plants',
      one: '1 plant',
    );
    return '$_temp0 · Exposure $exposure';
  }

  @override
  String homeRoomPageSemantics(int current, int total) {
    return 'Room $current of $total';
  }

  @override
  String get homeWindowAccessibility => 'Time of day indicator';

  @override
  String get homePlantNameFallback => 'Plant';

  @override
  String get homeCareWateringSemantics => 'Needs watering';

  @override
  String get homeCareFertilizingSemantics => 'Needs fertilizing';

  @override
  String homeErrorLoading(Object error) {
    return 'Error: $error';
  }

  @override
  String get greetingNight => 'Good night';

  @override
  String get greetingDawn => 'Good morning';

  @override
  String get greetingDay => 'Hello';

  @override
  String get greetingDusk => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get greetingSubtitleNight =>
      'Even at night your plants keep growing 🌙';

  @override
  String get greetingSubtitleDawn =>
      'A great start to the day with your plants';

  @override
  String get greetingSubtitleDay => 'How are your plants doing today?';

  @override
  String get greetingSubtitleDusk => 'Great time to check on your plants';

  @override
  String get greetingSubtitleEvening => 'Plan tomorrow\'s plant care';

  @override
  String get roomsEmptyTitle => 'No rooms created yet.';

  @override
  String get roomsEmptyHint => 'Tap \"new room\" to get started.';

  @override
  String roomsOptionsSemantics(String roomName) {
    return 'Room options for $roomName';
  }

  @override
  String roomsExposure(String exposure) {
    return 'Exposure: $exposure';
  }

  @override
  String roomsPlants(int count) {
    return 'Plants: $count';
  }

  @override
  String get roomsDeleteDialogTitle => 'Delete Room';

  @override
  String roomsDeleteWarning(int count) {
    return 'This room contains $count plants! Deleting it will make the plants \"Unassigned\". Do you want to proceed?';
  }

  @override
  String roomsDeleteConfirm(String roomName) {
    return 'Are you sure you want to delete the room \"$roomName\"?';
  }

  @override
  String get roomDialogNewTitle => 'New room';

  @override
  String get roomDialogEditTitle => 'Edit room';

  @override
  String get roomDialogNameLabel => 'Room name';

  @override
  String get roomDialogNameValidation => 'Please enter a name';

  @override
  String get roomDialogNameHint => 'Write the name';

  @override
  String get roomDialogNotesLabel => 'Notes (optional)';

  @override
  String get roomDialogNotesHint => 'Add a note';

  @override
  String get roomDialogExposureLabel => 'Exposure';

  @override
  String get roomDialogCompassSemantics => 'Detect exposure with the compass';

  @override
  String get compassTitle => 'Detect exposure';

  @override
  String get compassPointHint => 'Point toward the window';

  @override
  String get compassLocked => 'Direction detected';

  @override
  String compassHold(int seconds) {
    return 'Hold steady for: $seconds s';
  }

  @override
  String get compassDone => 'Exposure detected';

  @override
  String get compassRetry => 'Retry';

  @override
  String get compassUnavailable => 'Compass unavailable';

  @override
  String compassDialSemantics(String direction) {
    return 'Compass, direction $direction';
  }

  @override
  String get compassLetterNorth => 'N';

  @override
  String get compassLetterEast => 'E';

  @override
  String get compassLetterSouth => 'S';

  @override
  String get compassLetterWest => 'W';

  @override
  String get exposureNorthEast => 'Northeast';

  @override
  String get exposureSouthEast => 'Southeast';

  @override
  String get exposureSouthWest => 'Southwest';

  @override
  String get exposureNorthWest => 'Northwest';

  @override
  String get encyclopediaTitle => 'Encyclopedia';

  @override
  String get encyclopediaSearchHint => 'Search by common or scientific name...';

  @override
  String get encyclopediaEmptyTitle => 'Explore thousands of plants';

  @override
  String get encyclopediaEmptySubtitle =>
      'Search for a species to view its details';

  @override
  String get encyclopediaNoResults => 'No species found.';

  @override
  String encyclopediaError(Object error) {
    return 'Error: $error';
  }

  @override
  String get addPlantStepSpecies => 'Species';

  @override
  String get addPlantStepPlace => 'Place';

  @override
  String get addPlantStepPhoto => 'Photo';

  @override
  String get addPlantStepStatusCurrent => 'current';

  @override
  String get addPlantStepStatusComplete => 'complete';

  @override
  String get addPlantStepStatusUpcoming => 'up next';

  @override
  String addPlantStepperSemantics(String step, String status) {
    return '$step, $status';
  }

  @override
  String get addPlantSpeciesTitle => 'what plant is it?';

  @override
  String get addPlantSpeciesLabel => 'Species';

  @override
  String get addPlantSpeciesSearchHint => 'Common or scientific name';

  @override
  String get addPlantSpeciesSearchSemantics => 'Search for a species';

  @override
  String get addPlantSpeciesNoResults => 'No species found.';

  @override
  String addPlantSpeciesSearchError(Object error) {
    return 'Couldn\'t search for species: $error';
  }

  @override
  String get addPlantSpeciesSelectValidation =>
      'Select a species or choose manual entry.';

  @override
  String get addPlantSpeciesManualEntry => 'Can\'t find it? Add it manually';

  @override
  String get addPlantSpeciesManualToggle => 'Can\'t find it: enter manually';

  @override
  String get addPlantSpeciesManualNameLabel => 'Plant name';

  @override
  String get addPlantSpeciesManualNameHint => 'What do you call it?';

  @override
  String get addPlantSpeciesManualNameRequired => 'Enter a name for the plant.';

  @override
  String get addPlantSpeciesCustomNameLabel => 'Custom name (optional)';

  @override
  String get addPlantSpeciesCustomNameHint => 'What do you call it?';

  @override
  String get addPlantPlaceTitle => 'Where will it live?';

  @override
  String get addPlantRoomEmptyTitle => 'No rooms yet';

  @override
  String get addPlantRoomEmptyBody =>
      'Create a room to assign your plant to it.';

  @override
  String get addPlantRoomCreateDefault => 'Create Living room';

  @override
  String get addPlantRoomDefaultName => 'Living room';

  @override
  String get addPlantRoomCreateDefaultSemantics =>
      'Create and select the Living room';

  @override
  String get addPlantRoomSelectionLabel => 'Choose a room';

  @override
  String get addPlantRoomSelectionValidation => 'Select a room to continue.';

  @override
  String addPlantRoomLoadingError(Object error) {
    return 'Couldn\'t load rooms: $error';
  }

  @override
  String addPlantRoomCreateError(Object error) {
    return 'Couldn\'t create the room: $error';
  }

  @override
  String get addPlantCultivationTitle => 'How do you grow it?';

  @override
  String get addPlantCultivationSoil => 'In soil';

  @override
  String get addPlantCultivationHydro => 'Hydroponics';

  @override
  String addPlantPhotoTitle(String plantName) {
    return 'a photo of $plantName';
  }

  @override
  String get addPlantPhotoEmpty => 'no photo (optional)';

  @override
  String get addPlantPhotoGallery => 'Gallery';

  @override
  String get addPlantPhotoCamera => 'Take photo';

  @override
  String get addPlantPhotoGallerySemantics =>
      'Choose a photo from your gallery';

  @override
  String get addPlantPhotoCameraSemantics => 'Take a photo of the plant';

  @override
  String get addPlantPhotoGuidance =>
      'From the front, with the whole pot and plant in view: this will become its card.';

  @override
  String addPlantPhotoPickerError(Object error) {
    return 'Couldn\'t choose a photo: $error';
  }

  @override
  String addPlantSaveError(Object error) {
    return 'Couldn\'t save the plant: $error';
  }

  @override
  String get addPlantBack => 'Back';

  @override
  String get addPlantNext => 'Next';

  @override
  String get addPlantSave => 'Save plant';

  @override
  String get settingsLogout => 'Sign out';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsReminderTitle => 'Morning reminder time';

  @override
  String settingsReminderUpdated(String time) {
    return '⏰ Reminder updated: $time';
  }

  @override
  String get settingsAboutVersion => 'Version';

  @override
  String get settingsAboutVersionNumber => '0.1.0';

  @override
  String get navHome => 'Shelf';

  @override
  String get navRooms => 'Rooms';

  @override
  String get navEncyclopedia => 'Encyclopedia';

  @override
  String get navProfile => 'Profile';

  @override
  String get navNewPlant => 'new plant';

  @override
  String get navNewRoom => 'new room';

  @override
  String get errPageNotFound => 'Page not found';

  @override
  String get errPageNotFoundBody => 'Oops, this page doesn\'t exist';

  @override
  String get errNetworkUnavailable =>
      'No connection available. Data will sync when you\'re back online.';

  @override
  String get commonButtonConfirm => 'Confirm';

  @override
  String get commonButtonClose => 'Close';

  @override
  String get commonButtonRetry => 'Retry';

  @override
  String get commonButtonAdd => 'Add';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonUnknown => 'Unknown';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get exposureNorth => 'North';

  @override
  String get exposureSouth => 'South';

  @override
  String get exposureEast => 'East';

  @override
  String get exposureWest => 'West';

  @override
  String get exposureUnknown => 'Unknown';

  @override
  String get settingsDeleteAccountButton => 'Delete account';

  @override
  String get settingsDeleteAccountDialogTitle => 'Delete account';

  @override
  String get settingsDeleteAccountDialogBody =>
      'You are about to permanently delete your account. All your plants, rooms, and images will be erased. This action cannot be undone.';

  @override
  String get settingsDeleteAccountConfirm => 'Delete permanently';

  @override
  String get profilePolaroidDefaultName => 'Your name';

  @override
  String get profileEditNameTitle => 'Your name';

  @override
  String get profileEditNameLabel => 'NAME';

  @override
  String get profileAvatarDialogTitle => 'Your avatar';

  @override
  String get profileAvatarPreviewLabel => 'How you appear';

  @override
  String get profileReminderPostItTitle => 'Morning\nreminder';

  @override
  String get profileReminderEveryMorning => 'Every morning';

  @override
  String get profileLanguageDialogSubtitle =>
      'Change the app language right away.';

  @override
  String get profileLanguageNativeItalian => 'Italiano';

  @override
  String get profileLanguageNativeEnglish => 'English';

  @override
  String get profilePermissionsTitle => 'Permissions';

  @override
  String get profilePermissionsSubtitle =>
      'What Piantala can do on your phone and why.';

  @override
  String get profilePermissionNotificationsName => 'Notifications';

  @override
  String get profilePermissionNotificationsActive => 'Active';

  @override
  String get profilePermissionNotificationsInactive => 'Inactive';

  @override
  String get profilePermissionNotificationsReason =>
      'They let you know when a plant needs water or fertilizer.';

  @override
  String get profilePermissionCameraName => 'Camera';

  @override
  String get profilePermissionCameraGranted => 'Active';

  @override
  String get profilePermissionCameraNotAsked => 'Not asked yet';

  @override
  String get profilePermissionCameraReason =>
      'Only when you take a photo of a plant. Your photos belong to you and stay private.';

  @override
  String get profilePermissionLocationName => 'Location';

  @override
  String get profilePermissionLocationUnused => 'Not used';

  @override
  String get profilePermissionLocationReason =>
      'If we ever use it for weather, your city will be enough, never your exact location.';

  @override
  String get profilePermissionsOpenSettings => 'Open\nsettings';

  @override
  String get profileAccountSectionTitle => 'ACCOUNT';

  @override
  String get profileAccountStripSubtitle => 'Sign out, export, delete';

  @override
  String get profileAccountDialogTitle => 'Account';

  @override
  String get profileAccountAccessLabel => 'SIGNED IN AS';

  @override
  String get profileAccountPrivacyLink => 'Privacy policy';

  @override
  String get profileAccountSignOutTag => 'Sign out';

  @override
  String get profileDeleteConfirmWord => 'DELETE';

  @override
  String get profileDeleteConfirmPrompt => 'Type DELETE below to confirm.';

  @override
  String get profileDeleteConfirmLabel => 'CONFIRMATION WORD';

  @override
  String get plantDetailWithYouSince => 'With you since';

  @override
  String get plantDetailAdviceTitle => 'Today\'s advice';

  @override
  String get plantDetailGenericAdvice =>
      'Check the soil with a finger before watering.';

  @override
  String get plantDetailWatering => 'WATER';

  @override
  String get plantDetailFertilizing => 'FERTILIZE';

  @override
  String get plantDetailToDo => 'to do';

  @override
  String get plantDetailDone => 'done';

  @override
  String get plantDetailBack => 'Back';

  @override
  String get plantDetailEdit => 'Edit';

  @override
  String plantDetailWateredDaysAgo(int days) {
    return 'watered $days days ago';
  }

  @override
  String get plantDetailNeverWatered => 'never watered';

  @override
  String plantDetailFertilizedDaysAgo(int days) {
    return 'fertilized $days days ago';
  }

  @override
  String get plantDetailNeverFertilized => 'never fertilized';

  @override
  String get plantDetailPlantFallback => 'Plant';

  @override
  String get plantCardFlipSemantics => 'Flip the card';

  @override
  String get plantCardFlipToBack => 'care details';

  @override
  String get plantCardFlipToFront => 'my plant';

  @override
  String plantDetailPageSemantics(int current, int total) {
    return 'Plant $current of $total';
  }

  @override
  String get plantCardTurnError => 'Couldn\'t turn the card. Please try again.';

  @override
  String get plantCardDataError => 'Couldn\'t load the species data.';

  @override
  String get plantCardBackHeading => 'care card';

  @override
  String get plantCardHydroAdvice =>
      'Check the water: change it if it looks cloudy.';

  @override
  String get plantCardLight => 'Light';

  @override
  String get plantCardWater => 'Water';

  @override
  String get plantCardHumidity => 'Humidity';

  @override
  String get plantCardTemperature => 'Temperature';

  @override
  String get plantCardSoil => 'Soil';

  @override
  String get plantCardFertilizer => 'Fertilizer';

  @override
  String get plantCardPruning => 'Pruning';

  @override
  String get plantCardToxicity => 'Toxicity';

  @override
  String get plantCardLightLow => 'Low light';

  @override
  String get plantCardLightMedium => 'Medium light';

  @override
  String get plantCardLightBright => 'Bright light';

  @override
  String get plantCardLightDirect => 'Direct sun';

  @override
  String get plantCardWaterLow => 'Low';

  @override
  String get plantCardWaterModerate => 'Moderate';

  @override
  String get plantCardWaterAbundant => 'Abundant';

  @override
  String get plantCardWaterLowAdvice =>
      'let the soil dry out well between waterings';

  @override
  String get plantCardWaterModerateAdvice =>
      'let the surface dry between waterings';

  @override
  String get plantCardWaterAbundantAdvice =>
      'keep the soil slightly moist at all times';

  @override
  String get plantCardHydroWater => 'In water: change it when it turns cloudy.';

  @override
  String get plantCardHumidityLow => 'Low';

  @override
  String get plantCardHumidityMedium => 'Medium';

  @override
  String get plantCardHumidityHigh => 'High';

  @override
  String get plantCardHumidityLowAdvice => 'it is fine in dry air';

  @override
  String get plantCardHumidityMediumAdvice => 'it does well indoors';

  @override
  String get plantCardHumidityHighAdvice =>
      'it loves humid air: mist it or group it with other plants';

  @override
  String get plantCardTemperatureRange => 'minimum and maximum';

  @override
  String get plantCardUnavailable => 'Data not available for this species.';

  @override
  String get plantCardToxicPets => 'Toxic to dogs and cats if chewed.';

  @override
  String get plantCardToxicHumans => 'Also toxic to people if ingested.';

  @override
  String get plantCardToxicNone => 'Not known to be toxic to pets or people.';

  @override
  String get plantCardVetCaution => 'Ask a veterinarian if you are unsure.';

  @override
  String get plantCardSeeEncyclopedia => 'see in encyclopedia';

  @override
  String plantCardAttributionOpb(String plantName) {
    return 'Numerical data: OpenPlantBook. Texts: Piantala. They do not change the care schedule for $plantName.';
  }

  @override
  String plantCardAttributionCurated(String plantName) {
    return 'Texts: Piantala. They do not change the care schedule for $plantName.';
  }
}
