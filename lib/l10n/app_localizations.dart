import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('it'),
  ];

  /// Nome dell'applicazione
  ///
  /// In it, this message translates to:
  /// **'Piantala'**
  String get appName;

  /// Sottotitolo nella schermata di login
  ///
  /// In it, this message translates to:
  /// **'Il tuo giardino tascabile'**
  String get appTagline;

  /// No description provided for @loginTagline.
  ///
  /// In it, this message translates to:
  /// **'Le tue piante, una mensola alla volta.'**
  String get loginTagline;

  /// No description provided for @loginPrivacyNotice.
  ///
  /// In it, this message translates to:
  /// **'Continuando accetti'**
  String get loginPrivacyNotice;

  /// No description provided for @loginPrivacyLink.
  ///
  /// In it, this message translates to:
  /// **'l\'Informativa sulla privacy'**
  String get loginPrivacyLink;

  /// No description provided for @loginPrivacyOpenError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire l\'informativa sulla privacy.'**
  String get loginPrivacyOpenError;

  /// Avviso ToS nella login
  ///
  /// In it, this message translates to:
  /// **'Accedendo accetti i Termini di servizio'**
  String get appTosNotice;

  /// No description provided for @authSignInWithGoogle.
  ///
  /// In it, this message translates to:
  /// **'Continua con Google'**
  String get authSignInWithGoogle;

  /// No description provided for @authSignInWithEmail.
  ///
  /// In it, this message translates to:
  /// **'Accedi con email'**
  String get authSignInWithEmail;

  /// No description provided for @authSheetTitleLogin.
  ///
  /// In it, this message translates to:
  /// **'Accedi'**
  String get authSheetTitleLogin;

  /// No description provided for @authSheetTitleRegister.
  ///
  /// In it, this message translates to:
  /// **'Crea account'**
  String get authSheetTitleRegister;

  /// No description provided for @authSheetTitleReset.
  ///
  /// In it, this message translates to:
  /// **'Recupera password'**
  String get authSheetTitleReset;

  /// No description provided for @authSheetSubtitleReset.
  ///
  /// In it, this message translates to:
  /// **'Inserisci la tua email. Se è associata a un account, riceverai le istruzioni.'**
  String get authSheetSubtitleReset;

  /// No description provided for @authSheetSubtitleLogin.
  ///
  /// In it, this message translates to:
  /// **'Usa un indirizzo email valido e una password sicura.'**
  String get authSheetSubtitleLogin;

  /// No description provided for @authRegisterPrivacyNotice.
  ///
  /// In it, this message translates to:
  /// **'Creando l\'account accetti'**
  String get authRegisterPrivacyNotice;

  /// No description provided for @authFieldName.
  ///
  /// In it, this message translates to:
  /// **'Nome'**
  String get authFieldName;

  /// No description provided for @authFieldEmail.
  ///
  /// In it, this message translates to:
  /// **'Email'**
  String get authFieldEmail;

  /// No description provided for @authFieldPassword.
  ///
  /// In it, this message translates to:
  /// **'Password'**
  String get authFieldPassword;

  /// No description provided for @authFieldConfirmPassword.
  ///
  /// In it, this message translates to:
  /// **'Conferma password'**
  String get authFieldConfirmPassword;

  /// No description provided for @authButtonLogin.
  ///
  /// In it, this message translates to:
  /// **'Accedi'**
  String get authButtonLogin;

  /// No description provided for @authButtonRegister.
  ///
  /// In it, this message translates to:
  /// **'Crea account'**
  String get authButtonRegister;

  /// No description provided for @authButtonSendReset.
  ///
  /// In it, this message translates to:
  /// **'Invia istruzioni'**
  String get authButtonSendReset;

  /// No description provided for @authButtonForgotPassword.
  ///
  /// In it, this message translates to:
  /// **'Password dimenticata?'**
  String get authButtonForgotPassword;

  /// No description provided for @authButtonGoToRegister.
  ///
  /// In it, this message translates to:
  /// **'Non hai un account? Registrati'**
  String get authButtonGoToRegister;

  /// No description provided for @authButtonGoToLogin.
  ///
  /// In it, this message translates to:
  /// **'Hai già un account? Accedi'**
  String get authButtonGoToLogin;

  /// No description provided for @authButtonBackToLogin.
  ///
  /// In it, this message translates to:
  /// **'Torna all\'accesso'**
  String get authButtonBackToLogin;

  /// No description provided for @authValidationNameEmpty.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il tuo nome'**
  String get authValidationNameEmpty;

  /// No description provided for @authValidationEmailInvalid.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un indirizzo email valido'**
  String get authValidationEmailInvalid;

  /// No description provided for @authValidationPasswordTooShort.
  ///
  /// In it, this message translates to:
  /// **'Usa almeno 6 caratteri'**
  String get authValidationPasswordTooShort;

  /// No description provided for @authValidationPasswordMismatch.
  ///
  /// In it, this message translates to:
  /// **'Le password non coincidono'**
  String get authValidationPasswordMismatch;

  /// No description provided for @paperTextFieldShowPassword.
  ///
  /// In it, this message translates to:
  /// **'Mostra password'**
  String get paperTextFieldShowPassword;

  /// No description provided for @paperTextFieldHidePassword.
  ///
  /// In it, this message translates to:
  /// **'Nascondi password'**
  String get paperTextFieldHidePassword;

  /// No description provided for @authResetEmailSent.
  ///
  /// In it, this message translates to:
  /// **'Se l\'indirizzo è associato a un account, riceverai le istruzioni.'**
  String get authResetEmailSent;

  /// No description provided for @authErrorInvalidCredential.
  ///
  /// In it, this message translates to:
  /// **'Email o password non validi.'**
  String get authErrorInvalidCredential;

  /// No description provided for @authErrorEmailAlreadyInUse.
  ///
  /// In it, this message translates to:
  /// **'Email già in uso.'**
  String get authErrorEmailAlreadyInUse;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In it, this message translates to:
  /// **'Scegli una password di almeno 6 caratteri.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In it, this message translates to:
  /// **'Troppi tentativi. Riprova più tardi.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorNetwork.
  ///
  /// In it, this message translates to:
  /// **'Connessione assente o instabile. Riprova.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un indirizzo email valido.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorGeneric.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile completare l\'operazione. Riprova.'**
  String get authErrorGeneric;

  /// No description provided for @homeEmptyShelfTitle.
  ///
  /// In it, this message translates to:
  /// **'La tua mensola è vuota'**
  String get homeEmptyShelfTitle;

  /// No description provided for @homeEmptyShelfSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi la tua prima pianta\ncon il bottone +'**
  String get homeEmptyShelfSubtitle;

  /// No description provided for @homeEmptyRoomTitle.
  ///
  /// In it, this message translates to:
  /// **'{roomName} è vuota'**
  String homeEmptyRoomTitle(String roomName);

  /// No description provided for @homeEmptyRoomSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi una pianta e assegnala\na questa stanza'**
  String get homeEmptyRoomSubtitle;

  /// No description provided for @homeButtonAddPlant.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi pianta'**
  String get homeButtonAddPlant;

  /// No description provided for @homeLabelUnassigned.
  ///
  /// In it, this message translates to:
  /// **'Senza stanza'**
  String get homeLabelUnassigned;

  /// No description provided for @homeLabelAllPlants.
  ///
  /// In it, this message translates to:
  /// **'Tutte le piante'**
  String get homeLabelAllPlants;

  /// No description provided for @homeTooltipLogout.
  ///
  /// In it, this message translates to:
  /// **'Logout'**
  String get homeTooltipLogout;

  /// No description provided for @homeRoomMeta.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, one{1 pianta} other{{count} piante}} · Esposizione {exposure}'**
  String homeRoomMeta(int count, String exposure);

  /// No description provided for @homeRoomPageSemantics.
  ///
  /// In it, this message translates to:
  /// **'Stanza {current} di {total}'**
  String homeRoomPageSemantics(int current, int total);

  /// No description provided for @homeWindowAccessibility.
  ///
  /// In it, this message translates to:
  /// **'Indicatore del momento della giornata'**
  String get homeWindowAccessibility;

  /// No description provided for @homePlantNameFallback.
  ///
  /// In it, this message translates to:
  /// **'Pianta'**
  String get homePlantNameFallback;

  /// No description provided for @homeCareWateringSemantics.
  ///
  /// In it, this message translates to:
  /// **'Da annaffiare'**
  String get homeCareWateringSemantics;

  /// No description provided for @homeCareFertilizingSemantics.
  ///
  /// In it, this message translates to:
  /// **'Da concimare'**
  String get homeCareFertilizingSemantics;

  /// No description provided for @homeErrorLoading.
  ///
  /// In it, this message translates to:
  /// **'Errore: {error}'**
  String homeErrorLoading(Object error);

  /// No description provided for @greetingNight.
  ///
  /// In it, this message translates to:
  /// **'Buonanotte'**
  String get greetingNight;

  /// No description provided for @greetingDawn.
  ///
  /// In it, this message translates to:
  /// **'Buongiorno'**
  String get greetingDawn;

  /// No description provided for @greetingDay.
  ///
  /// In it, this message translates to:
  /// **'Ciao'**
  String get greetingDay;

  /// No description provided for @greetingDusk.
  ///
  /// In it, this message translates to:
  /// **'Buon pomeriggio'**
  String get greetingDusk;

  /// No description provided for @greetingEvening.
  ///
  /// In it, this message translates to:
  /// **'Buonasera'**
  String get greetingEvening;

  /// No description provided for @greetingSubtitleNight.
  ///
  /// In it, this message translates to:
  /// **'Anche di notte le tue piante crescono 🌙'**
  String get greetingSubtitleNight;

  /// No description provided for @greetingSubtitleDawn.
  ///
  /// In it, this message translates to:
  /// **'Buon inizio giornata con le tue piante'**
  String get greetingSubtitleDawn;

  /// No description provided for @greetingSubtitleDay.
  ///
  /// In it, this message translates to:
  /// **'Come stanno le tue piante oggi?'**
  String get greetingSubtitleDay;

  /// No description provided for @greetingSubtitleDusk.
  ///
  /// In it, this message translates to:
  /// **'Ottimo momento per controllare le tue piante'**
  String get greetingSubtitleDusk;

  /// No description provided for @greetingSubtitleEvening.
  ///
  /// In it, this message translates to:
  /// **'Pianifica la cura di domani'**
  String get greetingSubtitleEvening;

  /// No description provided for @roomsEmptyTitle.
  ///
  /// In it, this message translates to:
  /// **'Nessuna stanza creata.'**
  String get roomsEmptyTitle;

  /// No description provided for @roomsEmptyHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca \"nuova stanza\" per cominciare.'**
  String get roomsEmptyHint;

  /// No description provided for @roomsOptionsSemantics.
  ///
  /// In it, this message translates to:
  /// **'Opzioni stanza {roomName}'**
  String roomsOptionsSemantics(String roomName);

  /// No description provided for @roomsExposure.
  ///
  /// In it, this message translates to:
  /// **'Esposizione: {exposure}'**
  String roomsExposure(String exposure);

  /// No description provided for @roomsPlants.
  ///
  /// In it, this message translates to:
  /// **'Piante: {count}'**
  String roomsPlants(int count);

  /// No description provided for @roomsDeleteDialogTitle.
  ///
  /// In it, this message translates to:
  /// **'Elimina Stanza'**
  String get roomsDeleteDialogTitle;

  /// No description provided for @roomsDeleteWarning.
  ///
  /// In it, this message translates to:
  /// **'Questa stanza contiene {count} piante! Eliminandola, le piante diventeranno \"Senza Stanza\". Vuoi procedere?'**
  String roomsDeleteWarning(int count);

  /// No description provided for @roomsDeleteConfirm.
  ///
  /// In it, this message translates to:
  /// **'Sei sicuro di voler eliminare la stanza \"{roomName}\"?'**
  String roomsDeleteConfirm(String roomName);

  /// No description provided for @roomDialogNewTitle.
  ///
  /// In it, this message translates to:
  /// **'Nuova stanza'**
  String get roomDialogNewTitle;

  /// No description provided for @roomDialogEditTitle.
  ///
  /// In it, this message translates to:
  /// **'Modifica stanza'**
  String get roomDialogEditTitle;

  /// No description provided for @roomDialogNameLabel.
  ///
  /// In it, this message translates to:
  /// **'Nome della stanza'**
  String get roomDialogNameLabel;

  /// No description provided for @roomDialogNameValidation.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un nome'**
  String get roomDialogNameValidation;

  /// No description provided for @roomDialogNameHint.
  ///
  /// In it, this message translates to:
  /// **'Scrivi il nome'**
  String get roomDialogNameHint;

  /// No description provided for @roomDialogNotesLabel.
  ///
  /// In it, this message translates to:
  /// **'Note (opzionali)'**
  String get roomDialogNotesLabel;

  /// No description provided for @roomDialogNotesHint.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi una nota'**
  String get roomDialogNotesHint;

  /// No description provided for @roomDialogExposureLabel.
  ///
  /// In it, this message translates to:
  /// **'Esposizione'**
  String get roomDialogExposureLabel;

  /// No description provided for @roomDialogCompassSemantics.
  ///
  /// In it, this message translates to:
  /// **'Rileva l\'esposizione con la bussola'**
  String get roomDialogCompassSemantics;

  /// No description provided for @compassTitle.
  ///
  /// In it, this message translates to:
  /// **'Rilevamento esposizione'**
  String get compassTitle;

  /// No description provided for @compassPointHint.
  ///
  /// In it, this message translates to:
  /// **'Punta verso la finestra'**
  String get compassPointHint;

  /// No description provided for @compassLocked.
  ///
  /// In it, this message translates to:
  /// **'Direzione rilevata'**
  String get compassLocked;

  /// No description provided for @compassHold.
  ///
  /// In it, this message translates to:
  /// **'Tieni fermo per: {seconds} s'**
  String compassHold(int seconds);

  /// No description provided for @compassDone.
  ///
  /// In it, this message translates to:
  /// **'Esposizione rilevata'**
  String get compassDone;

  /// No description provided for @compassRetry.
  ///
  /// In it, this message translates to:
  /// **'Riprova'**
  String get compassRetry;

  /// No description provided for @compassUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Bussola non disponibile'**
  String get compassUnavailable;

  /// No description provided for @compassDialSemantics.
  ///
  /// In it, this message translates to:
  /// **'Bussola, direzione {direction}'**
  String compassDialSemantics(String direction);

  /// No description provided for @compassLetterNorth.
  ///
  /// In it, this message translates to:
  /// **'N'**
  String get compassLetterNorth;

  /// No description provided for @compassLetterEast.
  ///
  /// In it, this message translates to:
  /// **'E'**
  String get compassLetterEast;

  /// No description provided for @compassLetterSouth.
  ///
  /// In it, this message translates to:
  /// **'S'**
  String get compassLetterSouth;

  /// No description provided for @compassLetterWest.
  ///
  /// In it, this message translates to:
  /// **'O'**
  String get compassLetterWest;

  /// No description provided for @exposureNorthEast.
  ///
  /// In it, this message translates to:
  /// **'Nord-Est'**
  String get exposureNorthEast;

  /// No description provided for @exposureSouthEast.
  ///
  /// In it, this message translates to:
  /// **'Sud-Est'**
  String get exposureSouthEast;

  /// No description provided for @exposureSouthWest.
  ///
  /// In it, this message translates to:
  /// **'Sud-Ovest'**
  String get exposureSouthWest;

  /// No description provided for @exposureNorthWest.
  ///
  /// In it, this message translates to:
  /// **'Nord-Ovest'**
  String get exposureNorthWest;

  /// No description provided for @encyclopediaTitle.
  ///
  /// In it, this message translates to:
  /// **'Enciclopedia'**
  String get encyclopediaTitle;

  /// No description provided for @encyclopediaSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca per nome comune o scientifico...'**
  String get encyclopediaSearchHint;

  /// No description provided for @encyclopediaEmptyTitle.
  ///
  /// In it, this message translates to:
  /// **'Esplora migliaia di piante'**
  String get encyclopediaEmptyTitle;

  /// No description provided for @encyclopediaEmptySubtitle.
  ///
  /// In it, this message translates to:
  /// **'Cerca una specie per visualizzarne i dettagli'**
  String get encyclopediaEmptySubtitle;

  /// No description provided for @encyclopediaNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessuna specie trovata.'**
  String get encyclopediaNoResults;

  /// No description provided for @encyclopediaError.
  ///
  /// In it, this message translates to:
  /// **'Errore: {error}'**
  String encyclopediaError(Object error);

  /// No description provided for @addPlantStepSpecies.
  ///
  /// In it, this message translates to:
  /// **'Specie'**
  String get addPlantStepSpecies;

  /// No description provided for @addPlantStepPlace.
  ///
  /// In it, this message translates to:
  /// **'Posto'**
  String get addPlantStepPlace;

  /// No description provided for @addPlantStepPhoto.
  ///
  /// In it, this message translates to:
  /// **'Foto'**
  String get addPlantStepPhoto;

  /// No description provided for @addPlantStepStatusCurrent.
  ///
  /// In it, this message translates to:
  /// **'corrente'**
  String get addPlantStepStatusCurrent;

  /// No description provided for @addPlantStepStatusComplete.
  ///
  /// In it, this message translates to:
  /// **'completato'**
  String get addPlantStepStatusComplete;

  /// No description provided for @addPlantStepStatusUpcoming.
  ///
  /// In it, this message translates to:
  /// **'da fare'**
  String get addPlantStepStatusUpcoming;

  /// No description provided for @addPlantStepperSemantics.
  ///
  /// In it, this message translates to:
  /// **'{step}, {status}'**
  String addPlantStepperSemantics(String step, String status);

  /// No description provided for @addPlantSpeciesTitle.
  ///
  /// In it, this message translates to:
  /// **'che pianta è?'**
  String get addPlantSpeciesTitle;

  /// No description provided for @addPlantSpeciesLabel.
  ///
  /// In it, this message translates to:
  /// **'Specie'**
  String get addPlantSpeciesLabel;

  /// No description provided for @addPlantSpeciesSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Nome comune o scientifico'**
  String get addPlantSpeciesSearchHint;

  /// No description provided for @addPlantSpeciesSearchSemantics.
  ///
  /// In it, this message translates to:
  /// **'Cerca una specie'**
  String get addPlantSpeciesSearchSemantics;

  /// No description provided for @addPlantSpeciesNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessuna specie trovata.'**
  String get addPlantSpeciesNoResults;

  /// No description provided for @addPlantSpeciesSearchError.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile cercare le specie: {error}'**
  String addPlantSpeciesSearchError(Object error);

  /// No description provided for @addPlantSpeciesSelectValidation.
  ///
  /// In it, this message translates to:
  /// **'Seleziona una specie o scegli l\'inserimento manuale.'**
  String get addPlantSpeciesSelectValidation;

  /// No description provided for @addPlantSpeciesManualEntry.
  ///
  /// In it, this message translates to:
  /// **'Non la trovi? Inserimento manuale'**
  String get addPlantSpeciesManualEntry;

  /// No description provided for @addPlantSpeciesManualToggle.
  ///
  /// In it, this message translates to:
  /// **'Non la trovo: inserimento manuale'**
  String get addPlantSpeciesManualToggle;

  /// No description provided for @addPlantSpeciesManualNameLabel.
  ///
  /// In it, this message translates to:
  /// **'Nome della pianta'**
  String get addPlantSpeciesManualNameLabel;

  /// No description provided for @addPlantSpeciesManualNameHint.
  ///
  /// In it, this message translates to:
  /// **'Come la chiami?'**
  String get addPlantSpeciesManualNameHint;

  /// No description provided for @addPlantSpeciesManualNameRequired.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un nome per la pianta.'**
  String get addPlantSpeciesManualNameRequired;

  /// No description provided for @addPlantSpeciesCustomNameLabel.
  ///
  /// In it, this message translates to:
  /// **'Nome personalizzato (opzionale)'**
  String get addPlantSpeciesCustomNameLabel;

  /// No description provided for @addPlantSpeciesCustomNameHint.
  ///
  /// In it, this message translates to:
  /// **'Come la chiami?'**
  String get addPlantSpeciesCustomNameHint;

  /// No description provided for @addPlantPlaceTitle.
  ///
  /// In it, this message translates to:
  /// **'Dove sta?'**
  String get addPlantPlaceTitle;

  /// No description provided for @addPlantRoomEmptyTitle.
  ///
  /// In it, this message translates to:
  /// **'Nessuna stanza'**
  String get addPlantRoomEmptyTitle;

  /// No description provided for @addPlantRoomEmptyBody.
  ///
  /// In it, this message translates to:
  /// **'Crea una stanza per assegnare qui la tua pianta.'**
  String get addPlantRoomEmptyBody;

  /// No description provided for @addPlantRoomCreateDefault.
  ///
  /// In it, this message translates to:
  /// **'Crea stanza Soggiorno'**
  String get addPlantRoomCreateDefault;

  /// No description provided for @addPlantRoomDefaultName.
  ///
  /// In it, this message translates to:
  /// **'Soggiorno'**
  String get addPlantRoomDefaultName;

  /// No description provided for @addPlantRoomCreateDefaultSemantics.
  ///
  /// In it, this message translates to:
  /// **'Crea la stanza Soggiorno e selezionala'**
  String get addPlantRoomCreateDefaultSemantics;

  /// No description provided for @addPlantRoomSelectionLabel.
  ///
  /// In it, this message translates to:
  /// **'Scegli una stanza'**
  String get addPlantRoomSelectionLabel;

  /// No description provided for @addPlantRoomSelectionValidation.
  ///
  /// In it, this message translates to:
  /// **'Seleziona una stanza per continuare.'**
  String get addPlantRoomSelectionValidation;

  /// No description provided for @addPlantRoomLoadingError.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile caricare le stanze: {error}'**
  String addPlantRoomLoadingError(Object error);

  /// No description provided for @addPlantRoomCreateError.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile creare la stanza: {error}'**
  String addPlantRoomCreateError(Object error);

  /// No description provided for @addPlantCultivationTitle.
  ///
  /// In it, this message translates to:
  /// **'Come la coltivi?'**
  String get addPlantCultivationTitle;

  /// No description provided for @addPlantCultivationSoil.
  ///
  /// In it, this message translates to:
  /// **'In terra'**
  String get addPlantCultivationSoil;

  /// No description provided for @addPlantCultivationHydro.
  ///
  /// In it, this message translates to:
  /// **'Idrocoltura'**
  String get addPlantCultivationHydro;

  /// No description provided for @addPlantPhotoTitle.
  ///
  /// In it, this message translates to:
  /// **'una foto di {plantName}'**
  String addPlantPhotoTitle(String plantName);

  /// No description provided for @addPlantPhotoEmpty.
  ///
  /// In it, this message translates to:
  /// **'nessuna foto (facoltativa)'**
  String get addPlantPhotoEmpty;

  /// No description provided for @addPlantPhotoGallery.
  ///
  /// In it, this message translates to:
  /// **'Galleria'**
  String get addPlantPhotoGallery;

  /// No description provided for @addPlantPhotoCamera.
  ///
  /// In it, this message translates to:
  /// **'Scatta'**
  String get addPlantPhotoCamera;

  /// No description provided for @addPlantPhotoGallerySemantics.
  ///
  /// In it, this message translates to:
  /// **'Scegli una foto dalla galleria'**
  String get addPlantPhotoGallerySemantics;

  /// No description provided for @addPlantPhotoCameraSemantics.
  ///
  /// In it, this message translates to:
  /// **'Scatta una foto della pianta'**
  String get addPlantPhotoCameraSemantics;

  /// No description provided for @addPlantPhotoGuidance.
  ///
  /// In it, this message translates to:
  /// **'Scatta con vaso e pianta interi: diventerà la sua scheda.'**
  String get addPlantPhotoGuidance;

  /// No description provided for @addPlantPhotoPickerError.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile scegliere la foto: {error}'**
  String addPlantPhotoPickerError(Object error);

  /// No description provided for @addPlantSaveError.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile salvare la pianta: {error}'**
  String addPlantSaveError(Object error);

  /// No description provided for @addPlantBack.
  ///
  /// In it, this message translates to:
  /// **'Indietro'**
  String get addPlantBack;

  /// No description provided for @addPlantNext.
  ///
  /// In it, this message translates to:
  /// **'Avanti'**
  String get addPlantNext;

  /// No description provided for @addPlantSave.
  ///
  /// In it, this message translates to:
  /// **'Salva pianta'**
  String get addPlantSave;

  /// No description provided for @settingsLogout.
  ///
  /// In it, this message translates to:
  /// **'Esci dall\'account'**
  String get settingsLogout;

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In it, this message translates to:
  /// **'Lingua'**
  String get settingsLanguageTitle;

  /// No description provided for @settingsReminderTitle.
  ///
  /// In it, this message translates to:
  /// **'Orario promemoria mattutino'**
  String get settingsReminderTitle;

  /// No description provided for @settingsReminderUpdated.
  ///
  /// In it, this message translates to:
  /// **'⏰ Promemoria aggiornato: {time}'**
  String settingsReminderUpdated(String time);

  /// No description provided for @settingsAboutVersion.
  ///
  /// In it, this message translates to:
  /// **'Versione'**
  String get settingsAboutVersion;

  /// No description provided for @settingsAboutVersionNumber.
  ///
  /// In it, this message translates to:
  /// **'0.1.0'**
  String get settingsAboutVersionNumber;

  /// No description provided for @navHome.
  ///
  /// In it, this message translates to:
  /// **'Mensola'**
  String get navHome;

  /// No description provided for @navRooms.
  ///
  /// In it, this message translates to:
  /// **'Stanze'**
  String get navRooms;

  /// No description provided for @navEncyclopedia.
  ///
  /// In it, this message translates to:
  /// **'Enciclopedia'**
  String get navEncyclopedia;

  /// No description provided for @navProfile.
  ///
  /// In it, this message translates to:
  /// **'Profilo'**
  String get navProfile;

  /// No description provided for @navNewPlant.
  ///
  /// In it, this message translates to:
  /// **'nuova pianta'**
  String get navNewPlant;

  /// No description provided for @navNewRoom.
  ///
  /// In it, this message translates to:
  /// **'nuova stanza'**
  String get navNewRoom;

  /// No description provided for @errPageNotFound.
  ///
  /// In it, this message translates to:
  /// **'Pagina non trovata'**
  String get errPageNotFound;

  /// No description provided for @errPageNotFoundBody.
  ///
  /// In it, this message translates to:
  /// **'Oops, questa pagina non esiste'**
  String get errPageNotFoundBody;

  /// No description provided for @errNetworkUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Nessuna connessione disponibile. I dati saranno sincronizzati al ritorno online.'**
  String get errNetworkUnavailable;

  /// No description provided for @commonButtonConfirm.
  ///
  /// In it, this message translates to:
  /// **'Conferma'**
  String get commonButtonConfirm;

  /// No description provided for @commonButtonClose.
  ///
  /// In it, this message translates to:
  /// **'Chiudi'**
  String get commonButtonClose;

  /// No description provided for @commonButtonRetry.
  ///
  /// In it, this message translates to:
  /// **'Riprova'**
  String get commonButtonRetry;

  /// No description provided for @commonButtonAdd.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi'**
  String get commonButtonAdd;

  /// No description provided for @commonEdit.
  ///
  /// In it, this message translates to:
  /// **'Modifica'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get commonDelete;

  /// No description provided for @commonCancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get commonSave;

  /// No description provided for @commonUnknown.
  ///
  /// In it, this message translates to:
  /// **'Sconosciuto'**
  String get commonUnknown;

  /// No description provided for @commonLoading.
  ///
  /// In it, this message translates to:
  /// **'Caricamento...'**
  String get commonLoading;

  /// No description provided for @exposureNorth.
  ///
  /// In it, this message translates to:
  /// **'Nord'**
  String get exposureNorth;

  /// No description provided for @exposureSouth.
  ///
  /// In it, this message translates to:
  /// **'Sud'**
  String get exposureSouth;

  /// No description provided for @exposureEast.
  ///
  /// In it, this message translates to:
  /// **'Est'**
  String get exposureEast;

  /// No description provided for @exposureWest.
  ///
  /// In it, this message translates to:
  /// **'Ovest'**
  String get exposureWest;

  /// No description provided for @exposureUnknown.
  ///
  /// In it, this message translates to:
  /// **'Sconosciuta'**
  String get exposureUnknown;

  /// Etichetta pulsante eliminazione account nelle impostazioni
  ///
  /// In it, this message translates to:
  /// **'Elimina account'**
  String get settingsDeleteAccountButton;

  /// Titolo dialog conferma eliminazione account
  ///
  /// In it, this message translates to:
  /// **'Elimina account'**
  String get settingsDeleteAccountDialogTitle;

  /// Corpo dialog conferma eliminazione account
  ///
  /// In it, this message translates to:
  /// **'Stai per eliminare definitivamente il tuo account. Tutte le tue piante, stanze e immagini saranno cancellate in modo irreversibile.'**
  String get settingsDeleteAccountDialogBody;

  /// Etichetta cartellino conferma eliminazione account
  ///
  /// In it, this message translates to:
  /// **'Elimina definitivamente'**
  String get settingsDeleteAccountConfirm;

  /// No description provided for @profilePolaroidDefaultName.
  ///
  /// In it, this message translates to:
  /// **'Il tuo nome'**
  String get profilePolaroidDefaultName;

  /// No description provided for @profileEditNameTitle.
  ///
  /// In it, this message translates to:
  /// **'Il tuo nome'**
  String get profileEditNameTitle;

  /// No description provided for @profileEditNameLabel.
  ///
  /// In it, this message translates to:
  /// **'NOME'**
  String get profileEditNameLabel;

  /// No description provided for @profileAvatarDialogTitle.
  ///
  /// In it, this message translates to:
  /// **'Il tuo avatar'**
  String get profileAvatarDialogTitle;

  /// No description provided for @profileAvatarPreviewLabel.
  ///
  /// In it, this message translates to:
  /// **'Così ti vedono'**
  String get profileAvatarPreviewLabel;

  /// No description provided for @profileReminderPostItTitle.
  ///
  /// In it, this message translates to:
  /// **'Promemoria\nmattutino'**
  String get profileReminderPostItTitle;

  /// No description provided for @profileReminderEveryMorning.
  ///
  /// In it, this message translates to:
  /// **'Ogni mattina'**
  String get profileReminderEveryMorning;

  /// No description provided for @profileLanguageDialogSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Cambia subito la lingua dell\'app.'**
  String get profileLanguageDialogSubtitle;

  /// No description provided for @profileLanguageNativeItalian.
  ///
  /// In it, this message translates to:
  /// **'Italiano'**
  String get profileLanguageNativeItalian;

  /// No description provided for @profileLanguageNativeEnglish.
  ///
  /// In it, this message translates to:
  /// **'English'**
  String get profileLanguageNativeEnglish;

  /// No description provided for @profilePermissionsTitle.
  ///
  /// In it, this message translates to:
  /// **'Permessi'**
  String get profilePermissionsTitle;

  /// No description provided for @profilePermissionsSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Cosa può fare Piantala sul telefono e perché.'**
  String get profilePermissionsSubtitle;

  /// No description provided for @profilePermissionNotificationsName.
  ///
  /// In it, this message translates to:
  /// **'Notifiche'**
  String get profilePermissionNotificationsName;

  /// No description provided for @profilePermissionNotificationsActive.
  ///
  /// In it, this message translates to:
  /// **'Attive'**
  String get profilePermissionNotificationsActive;

  /// No description provided for @profilePermissionNotificationsInactive.
  ///
  /// In it, this message translates to:
  /// **'Non attive'**
  String get profilePermissionNotificationsInactive;

  /// No description provided for @profilePermissionNotificationsReason.
  ///
  /// In it, this message translates to:
  /// **'Ti avvisano quando una pianta ha bisogno di acqua o di concime.'**
  String get profilePermissionNotificationsReason;

  /// No description provided for @profilePermissionCameraName.
  ///
  /// In it, this message translates to:
  /// **'Fotocamera'**
  String get profilePermissionCameraName;

  /// No description provided for @profilePermissionCameraGranted.
  ///
  /// In it, this message translates to:
  /// **'Attiva'**
  String get profilePermissionCameraGranted;

  /// No description provided for @profilePermissionCameraNotAsked.
  ///
  /// In it, this message translates to:
  /// **'Non ancora chiesta'**
  String get profilePermissionCameraNotAsked;

  /// No description provided for @profilePermissionCameraReason.
  ///
  /// In it, this message translates to:
  /// **'Solo quando scatti la foto di una pianta. Le foto sono tue e restano private.'**
  String get profilePermissionCameraReason;

  /// No description provided for @profilePermissionLocationName.
  ///
  /// In it, this message translates to:
  /// **'Posizione'**
  String get profilePermissionLocationName;

  /// No description provided for @profilePermissionLocationUnused.
  ///
  /// In it, this message translates to:
  /// **'Non usata'**
  String get profilePermissionLocationUnused;

  /// No description provided for @profilePermissionLocationReason.
  ///
  /// In it, this message translates to:
  /// **'Se un giorno la useremo per il meteo, basterà la città, mai la posizione precisa.'**
  String get profilePermissionLocationReason;

  /// No description provided for @profilePermissionsOpenSettings.
  ///
  /// In it, this message translates to:
  /// **'Apri\nimpostazioni'**
  String get profilePermissionsOpenSettings;

  /// No description provided for @profileAccountSectionTitle.
  ///
  /// In it, this message translates to:
  /// **'ACCOUNT'**
  String get profileAccountSectionTitle;

  /// No description provided for @profileAccountStripSubtitle.
  ///
  /// In it, this message translates to:
  /// **'Esci, esporta, elimina'**
  String get profileAccountStripSubtitle;

  /// No description provided for @profileAccountDialogTitle.
  ///
  /// In it, this message translates to:
  /// **'Account'**
  String get profileAccountDialogTitle;

  /// No description provided for @profileAccountAccessLabel.
  ///
  /// In it, this message translates to:
  /// **'ACCESSO'**
  String get profileAccountAccessLabel;

  /// No description provided for @profileAccountPrivacyLink.
  ///
  /// In it, this message translates to:
  /// **'Informativa sulla privacy'**
  String get profileAccountPrivacyLink;

  /// No description provided for @profileAccountSignOutTag.
  ///
  /// In it, this message translates to:
  /// **'Esci'**
  String get profileAccountSignOutTag;

  /// No description provided for @profileDeleteConfirmWord.
  ///
  /// In it, this message translates to:
  /// **'ELIMINA'**
  String get profileDeleteConfirmWord;

  /// No description provided for @profileDeleteConfirmPrompt.
  ///
  /// In it, this message translates to:
  /// **'Per confermare scrivi ELIMINA qui sotto.'**
  String get profileDeleteConfirmPrompt;

  /// No description provided for @profileDeleteConfirmLabel.
  ///
  /// In it, this message translates to:
  /// **'PAROLA DI CONFERMA'**
  String get profileDeleteConfirmLabel;

  /// No description provided for @plantDetailWithYouSince.
  ///
  /// In it, this message translates to:
  /// **'Con te da'**
  String get plantDetailWithYouSince;

  /// No description provided for @plantDetailAdviceTitle.
  ///
  /// In it, this message translates to:
  /// **'Consigli di oggi'**
  String get plantDetailAdviceTitle;

  /// No description provided for @plantDetailGenericAdvice.
  ///
  /// In it, this message translates to:
  /// **'Controlla il terriccio con un dito prima di annaffiare.'**
  String get plantDetailGenericAdvice;

  /// No description provided for @plantDetailWatering.
  ///
  /// In it, this message translates to:
  /// **'ANNAFFIA'**
  String get plantDetailWatering;

  /// No description provided for @plantDetailFertilizing.
  ///
  /// In it, this message translates to:
  /// **'CONCIMA'**
  String get plantDetailFertilizing;

  /// No description provided for @plantDetailToDo.
  ///
  /// In it, this message translates to:
  /// **'da fare'**
  String get plantDetailToDo;

  /// No description provided for @plantDetailDone.
  ///
  /// In it, this message translates to:
  /// **'fatto'**
  String get plantDetailDone;

  /// No description provided for @plantDetailBack.
  ///
  /// In it, this message translates to:
  /// **'Indietro'**
  String get plantDetailBack;

  /// No description provided for @plantDetailEdit.
  ///
  /// In it, this message translates to:
  /// **'Modifica'**
  String get plantDetailEdit;

  /// No description provided for @plantDetailWateredDaysAgo.
  ///
  /// In it, this message translates to:
  /// **'annaffiata {days} giorni fa'**
  String plantDetailWateredDaysAgo(int days);

  /// No description provided for @plantDetailNeverWatered.
  ///
  /// In it, this message translates to:
  /// **'mai annaffiata'**
  String get plantDetailNeverWatered;

  /// No description provided for @plantDetailFertilizedDaysAgo.
  ///
  /// In it, this message translates to:
  /// **'concimata {days} giorni fa'**
  String plantDetailFertilizedDaysAgo(int days);

  /// No description provided for @plantDetailNeverFertilized.
  ///
  /// In it, this message translates to:
  /// **'mai concimata'**
  String get plantDetailNeverFertilized;

  /// No description provided for @plantDetailPlantFallback.
  ///
  /// In it, this message translates to:
  /// **'Pianta'**
  String get plantDetailPlantFallback;

  /// No description provided for @plantCardFlipSemantics.
  ///
  /// In it, this message translates to:
  /// **'Gira la scheda'**
  String get plantCardFlipSemantics;

  /// No description provided for @plantCardFlipToBack.
  ///
  /// In it, this message translates to:
  /// **'dati di cura'**
  String get plantCardFlipToBack;

  /// No description provided for @plantCardFlipToFront.
  ///
  /// In it, this message translates to:
  /// **'la mia pianta'**
  String get plantCardFlipToFront;

  /// No description provided for @plantDetailPageSemantics.
  ///
  /// In it, this message translates to:
  /// **'Pianta {current} di {total}'**
  String plantDetailPageSemantics(int current, int total);

  /// No description provided for @plantCardTurnError.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile girare la scheda. Riprova.'**
  String get plantCardTurnError;

  /// No description provided for @plantCardDataError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile caricare i dati della specie.'**
  String get plantCardDataError;

  /// No description provided for @plantCardBackHeading.
  ///
  /// In it, this message translates to:
  /// **'scheda di cura'**
  String get plantCardBackHeading;

  /// No description provided for @plantCardHydroAdvice.
  ///
  /// In it, this message translates to:
  /// **'Controlla l\'acqua: cambiala se è torbida.'**
  String get plantCardHydroAdvice;

  /// No description provided for @plantCardLight.
  ///
  /// In it, this message translates to:
  /// **'Luce'**
  String get plantCardLight;

  /// No description provided for @plantCardWater.
  ///
  /// In it, this message translates to:
  /// **'Acqua'**
  String get plantCardWater;

  /// No description provided for @plantCardHumidity.
  ///
  /// In it, this message translates to:
  /// **'Umidità'**
  String get plantCardHumidity;

  /// No description provided for @plantCardTemperature.
  ///
  /// In it, this message translates to:
  /// **'Temperatura'**
  String get plantCardTemperature;

  /// No description provided for @plantCardSoil.
  ///
  /// In it, this message translates to:
  /// **'Terreno'**
  String get plantCardSoil;

  /// No description provided for @plantCardFertilizer.
  ///
  /// In it, this message translates to:
  /// **'Concime'**
  String get plantCardFertilizer;

  /// No description provided for @plantCardPruning.
  ///
  /// In it, this message translates to:
  /// **'Potatura'**
  String get plantCardPruning;

  /// No description provided for @plantCardToxicity.
  ///
  /// In it, this message translates to:
  /// **'Tossicità'**
  String get plantCardToxicity;

  /// No description provided for @plantCardLightLow.
  ///
  /// In it, this message translates to:
  /// **'Anche poca'**
  String get plantCardLightLow;

  /// No description provided for @plantCardLightMedium.
  ///
  /// In it, this message translates to:
  /// **'Luce media'**
  String get plantCardLightMedium;

  /// No description provided for @plantCardLightBright.
  ///
  /// In it, this message translates to:
  /// **'Molta luce'**
  String get plantCardLightBright;

  /// No description provided for @plantCardLightDirect.
  ///
  /// In it, this message translates to:
  /// **'Sole diretto'**
  String get plantCardLightDirect;

  /// No description provided for @plantCardWaterLow.
  ///
  /// In it, this message translates to:
  /// **'Poca'**
  String get plantCardWaterLow;

  /// No description provided for @plantCardWaterModerate.
  ///
  /// In it, this message translates to:
  /// **'Moderata'**
  String get plantCardWaterModerate;

  /// No description provided for @plantCardWaterAbundant.
  ///
  /// In it, this message translates to:
  /// **'Abbondante'**
  String get plantCardWaterAbundant;

  /// No description provided for @plantCardWaterLowAdvice.
  ///
  /// In it, this message translates to:
  /// **'lascia asciugare bene il terriccio tra due annaffiature'**
  String get plantCardWaterLowAdvice;

  /// No description provided for @plantCardWaterModerateAdvice.
  ///
  /// In it, this message translates to:
  /// **'lascia asciugare la superficie tra due annaffiature'**
  String get plantCardWaterModerateAdvice;

  /// No description provided for @plantCardWaterAbundantAdvice.
  ///
  /// In it, this message translates to:
  /// **'tieni il terriccio sempre leggermente umido'**
  String get plantCardWaterAbundantAdvice;

  /// No description provided for @plantCardHydroWater.
  ///
  /// In it, this message translates to:
  /// **'In acqua: cambiala quando si intorbidisce.'**
  String get plantCardHydroWater;

  /// No description provided for @plantCardHumidityLow.
  ///
  /// In it, this message translates to:
  /// **'Bassa'**
  String get plantCardHumidityLow;

  /// No description provided for @plantCardHumidityMedium.
  ///
  /// In it, this message translates to:
  /// **'Media'**
  String get plantCardHumidityMedium;

  /// No description provided for @plantCardHumidityHigh.
  ///
  /// In it, this message translates to:
  /// **'Alta'**
  String get plantCardHumidityHigh;

  /// No description provided for @plantCardHumidityLowAdvice.
  ///
  /// In it, this message translates to:
  /// **'va bene anche in aria secca'**
  String get plantCardHumidityLowAdvice;

  /// No description provided for @plantCardHumidityMediumAdvice.
  ///
  /// In it, this message translates to:
  /// **'in casa va bene'**
  String get plantCardHumidityMediumAdvice;

  /// No description provided for @plantCardHumidityHighAdvice.
  ///
  /// In it, this message translates to:
  /// **'ama aria umida: vaporizza o avvicina altre piante'**
  String get plantCardHumidityHighAdvice;

  /// No description provided for @plantCardTemperatureRange.
  ///
  /// In it, this message translates to:
  /// **'minima e massima'**
  String get plantCardTemperatureRange;

  /// No description provided for @plantCardUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Dato non disponibile per questa specie.'**
  String get plantCardUnavailable;

  /// No description provided for @plantCardToxicPets.
  ///
  /// In it, this message translates to:
  /// **'Tossica per cani e gatti se masticata.'**
  String get plantCardToxicPets;

  /// No description provided for @plantCardToxicHumans.
  ///
  /// In it, this message translates to:
  /// **'Anche per le persone se ingerita.'**
  String get plantCardToxicHumans;

  /// No description provided for @plantCardToxicNone.
  ///
  /// In it, this message translates to:
  /// **'Non risulta tossica per animali domestici e persone.'**
  String get plantCardToxicNone;

  /// No description provided for @plantCardVetCaution.
  ///
  /// In it, this message translates to:
  /// **'Verifica con il veterinario in caso di dubbio.'**
  String get plantCardVetCaution;

  /// No description provided for @plantCardSeeEncyclopedia.
  ///
  /// In it, this message translates to:
  /// **'vedi in enciclopedia'**
  String get plantCardSeeEncyclopedia;

  /// No description provided for @plantCardAttributionOpb.
  ///
  /// In it, this message translates to:
  /// **'Dati numerici: OpenPlantBook. Testi: Piantala. Non cambiano le scadenze di {plantName}.'**
  String plantCardAttributionOpb(String plantName);

  /// No description provided for @plantCardAttributionCurated.
  ///
  /// In it, this message translates to:
  /// **'Testi: Piantala. Non cambiano le scadenze di {plantName}.'**
  String plantCardAttributionCurated(String plantName);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
