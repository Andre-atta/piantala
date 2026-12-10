// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Piantala';

  @override
  String get appTagline => 'Il tuo giardino tascabile';

  @override
  String get loginTagline => 'Le tue piante, una mensola alla volta.';

  @override
  String get loginPrivacyNotice => 'Continuando accetti';

  @override
  String get loginPrivacyLink => 'l\'Informativa sulla privacy';

  @override
  String get loginPrivacyOpenError =>
      'Impossibile aprire l\'informativa sulla privacy.';

  @override
  String get appTosNotice => 'Accedendo accetti i Termini di servizio';

  @override
  String get authSignInWithGoogle => 'Continua con Google';

  @override
  String get authSignInWithEmail => 'Accedi con email';

  @override
  String get authSheetTitleLogin => 'Accedi';

  @override
  String get authSheetTitleRegister => 'Crea account';

  @override
  String get authSheetTitleReset => 'Recupera password';

  @override
  String get authSheetSubtitleReset =>
      'Inserisci la tua email. Se è associata a un account, riceverai le istruzioni.';

  @override
  String get authSheetSubtitleLogin =>
      'Usa un indirizzo email valido e una password sicura.';

  @override
  String get authRegisterPrivacyNotice => 'Creando l\'account accetti';

  @override
  String get authFieldName => 'Nome';

  @override
  String get authFieldEmail => 'Email';

  @override
  String get authFieldPassword => 'Password';

  @override
  String get authFieldConfirmPassword => 'Conferma password';

  @override
  String get authButtonLogin => 'Accedi';

  @override
  String get authButtonRegister => 'Crea account';

  @override
  String get authButtonSendReset => 'Invia istruzioni';

  @override
  String get authButtonForgotPassword => 'Password dimenticata?';

  @override
  String get authButtonGoToRegister => 'Non hai un account? Registrati';

  @override
  String get authButtonGoToLogin => 'Hai già un account? Accedi';

  @override
  String get authButtonBackToLogin => 'Torna all\'accesso';

  @override
  String get authValidationNameEmpty => 'Inserisci il tuo nome';

  @override
  String get authValidationEmailInvalid =>
      'Inserisci un indirizzo email valido';

  @override
  String get authValidationPasswordTooShort => 'Usa almeno 6 caratteri';

  @override
  String get authValidationPasswordMismatch => 'Le password non coincidono';

  @override
  String get paperTextFieldShowPassword => 'Mostra password';

  @override
  String get paperTextFieldHidePassword => 'Nascondi password';

  @override
  String get authResetEmailSent =>
      'Se l\'indirizzo è associato a un account, riceverai le istruzioni.';

  @override
  String get authErrorInvalidCredential => 'Email o password non validi.';

  @override
  String get authErrorEmailAlreadyInUse => 'Email già in uso.';

  @override
  String get authErrorWeakPassword =>
      'Scegli una password di almeno 6 caratteri.';

  @override
  String get authErrorTooManyRequests => 'Troppi tentativi. Riprova più tardi.';

  @override
  String get authErrorNetwork => 'Connessione assente o instabile. Riprova.';

  @override
  String get authErrorInvalidEmail => 'Inserisci un indirizzo email valido.';

  @override
  String get authErrorGeneric =>
      'Non è stato possibile completare l\'operazione. Riprova.';

  @override
  String get homeEmptyShelfTitle => 'La tua mensola è vuota';

  @override
  String get homeEmptyShelfSubtitle =>
      'Aggiungi la tua prima pianta\ncon il bottone +';

  @override
  String homeEmptyRoomTitle(String roomName) {
    return '$roomName è vuota';
  }

  @override
  String get homeEmptyRoomSubtitle =>
      'Aggiungi una pianta e assegnala\na questa stanza';

  @override
  String get homeButtonAddPlant => 'Aggiungi pianta';

  @override
  String get homeLabelUnassigned => 'Senza stanza';

  @override
  String get homeLabelAllPlants => 'Tutte le piante';

  @override
  String get homeTooltipLogout => 'Logout';

  @override
  String homeRoomMeta(int count, String exposure) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count piante',
      one: '1 pianta',
    );
    return '$_temp0 · Esposizione $exposure';
  }

  @override
  String homeRoomPageSemantics(int current, int total) {
    return 'Stanza $current di $total';
  }

  @override
  String get homeWindowAccessibility => 'Indicatore del momento della giornata';

  @override
  String get homePlantNameFallback => 'Pianta';

  @override
  String get homeCareWateringSemantics => 'Da annaffiare';

  @override
  String get homeCareFertilizingSemantics => 'Da concimare';

  @override
  String homeErrorLoading(Object error) {
    return 'Errore: $error';
  }

  @override
  String get greetingNight => 'Buonanotte';

  @override
  String get greetingDawn => 'Buongiorno';

  @override
  String get greetingDay => 'Ciao';

  @override
  String get greetingDusk => 'Buon pomeriggio';

  @override
  String get greetingEvening => 'Buonasera';

  @override
  String get greetingSubtitleNight =>
      'Anche di notte le tue piante crescono 🌙';

  @override
  String get greetingSubtitleDawn => 'Buon inizio giornata con le tue piante';

  @override
  String get greetingSubtitleDay => 'Come stanno le tue piante oggi?';

  @override
  String get greetingSubtitleDusk =>
      'Ottimo momento per controllare le tue piante';

  @override
  String get greetingSubtitleEvening => 'Pianifica la cura di domani';

  @override
  String get roomsEmptyTitle => 'Nessuna stanza creata.';

  @override
  String get roomsEmptyHint => 'Tocca \"nuova stanza\" per cominciare.';

  @override
  String roomsOptionsSemantics(String roomName) {
    return 'Opzioni stanza $roomName';
  }

  @override
  String roomsExposure(String exposure) {
    return 'Esposizione: $exposure';
  }

  @override
  String roomsPlants(int count) {
    return 'Piante: $count';
  }

  @override
  String get roomsDeleteDialogTitle => 'Elimina Stanza';

  @override
  String roomsDeleteWarning(int count) {
    return 'Questa stanza contiene $count piante! Eliminandola, le piante diventeranno \"Senza Stanza\". Vuoi procedere?';
  }

  @override
  String roomsDeleteConfirm(String roomName) {
    return 'Sei sicuro di voler eliminare la stanza \"$roomName\"?';
  }

  @override
  String get roomDialogNewTitle => 'Nuova stanza';

  @override
  String get roomDialogEditTitle => 'Modifica stanza';

  @override
  String get roomDialogNameLabel => 'Nome della stanza';

  @override
  String get roomDialogNameValidation => 'Inserisci un nome';

  @override
  String get roomDialogNameHint => 'Scrivi il nome';

  @override
  String get roomDialogNotesLabel => 'Note (opzionali)';

  @override
  String get roomDialogNotesHint => 'Aggiungi una nota';

  @override
  String get roomDialogExposureLabel => 'Esposizione';

  @override
  String get roomDialogCompassSemantics =>
      'Rileva l\'esposizione con la bussola';

  @override
  String get compassTitle => 'Rilevamento esposizione';

  @override
  String get compassPointHint => 'Punta verso la finestra';

  @override
  String get compassLocked => 'Direzione rilevata';

  @override
  String compassHold(int seconds) {
    return 'Tieni fermo per: $seconds s';
  }

  @override
  String get compassDone => 'Esposizione rilevata';

  @override
  String get compassRetry => 'Riprova';

  @override
  String get compassUnavailable => 'Bussola non disponibile';

  @override
  String compassDialSemantics(String direction) {
    return 'Bussola, direzione $direction';
  }

  @override
  String get compassLetterNorth => 'N';

  @override
  String get compassLetterEast => 'E';

  @override
  String get compassLetterSouth => 'S';

  @override
  String get compassLetterWest => 'O';

  @override
  String get exposureNorthEast => 'Nord-Est';

  @override
  String get exposureSouthEast => 'Sud-Est';

  @override
  String get exposureSouthWest => 'Sud-Ovest';

  @override
  String get exposureNorthWest => 'Nord-Ovest';

  @override
  String get encyclopediaTitle => 'Enciclopedia';

  @override
  String get encyclopediaSearchHint => 'Cerca per nome comune o scientifico...';

  @override
  String get encyclopediaEmptyTitle => 'Esplora migliaia di piante';

  @override
  String get encyclopediaEmptySubtitle =>
      'Cerca una specie per visualizzarne i dettagli';

  @override
  String get encyclopediaNoResults => 'Nessuna specie trovata.';

  @override
  String encyclopediaError(Object error) {
    return 'Errore: $error';
  }

  @override
  String get addPlantStepSpecies => 'Specie';

  @override
  String get addPlantStepPlace => 'Posto';

  @override
  String get addPlantStepPhoto => 'Foto';

  @override
  String get addPlantStepStatusCurrent => 'corrente';

  @override
  String get addPlantStepStatusComplete => 'completato';

  @override
  String get addPlantStepStatusUpcoming => 'da fare';

  @override
  String addPlantStepperSemantics(String step, String status) {
    return '$step, $status';
  }

  @override
  String get addPlantSpeciesTitle => 'che pianta è?';

  @override
  String get addPlantSpeciesLabel => 'Specie';

  @override
  String get addPlantSpeciesSearchHint => 'Nome comune o scientifico';

  @override
  String get addPlantSpeciesSearchSemantics => 'Cerca una specie';

  @override
  String get addPlantSpeciesNoResults => 'Nessuna specie trovata.';

  @override
  String addPlantSpeciesSearchError(Object error) {
    return 'Non è stato possibile cercare le specie: $error';
  }

  @override
  String get addPlantSpeciesSelectValidation =>
      'Seleziona una specie o scegli l\'inserimento manuale.';

  @override
  String get addPlantSpeciesManualEntry => 'Non la trovi? Inserimento manuale';

  @override
  String get addPlantSpeciesManualToggle => 'Non la trovo: inserimento manuale';

  @override
  String get addPlantSpeciesManualNameLabel => 'Nome della pianta';

  @override
  String get addPlantSpeciesManualNameHint => 'Come la chiami?';

  @override
  String get addPlantSpeciesManualNameRequired =>
      'Inserisci un nome per la pianta.';

  @override
  String get addPlantSpeciesCustomNameLabel =>
      'Nome personalizzato (opzionale)';

  @override
  String get addPlantSpeciesCustomNameHint => 'Come la chiami?';

  @override
  String get addPlantPlaceTitle => 'Dove sta?';

  @override
  String get addPlantRoomEmptyTitle => 'Nessuna stanza';

  @override
  String get addPlantRoomEmptyBody =>
      'Crea una stanza per assegnare qui la tua pianta.';

  @override
  String get addPlantRoomCreateDefault => 'Crea stanza Soggiorno';

  @override
  String get addPlantRoomDefaultName => 'Soggiorno';

  @override
  String get addPlantRoomCreateDefaultSemantics =>
      'Crea la stanza Soggiorno e selezionala';

  @override
  String get addPlantRoomSelectionLabel => 'Scegli una stanza';

  @override
  String get addPlantRoomSelectionValidation =>
      'Seleziona una stanza per continuare.';

  @override
  String addPlantRoomLoadingError(Object error) {
    return 'Non è stato possibile caricare le stanze: $error';
  }

  @override
  String addPlantRoomCreateError(Object error) {
    return 'Non è stato possibile creare la stanza: $error';
  }

  @override
  String get addPlantCultivationTitle => 'Come la coltivi?';

  @override
  String get addPlantCultivationSoil => 'In terra';

  @override
  String get addPlantCultivationHydro => 'Idrocoltura';

  @override
  String addPlantPhotoTitle(String plantName) {
    return 'una foto di $plantName';
  }

  @override
  String get addPlantPhotoEmpty => 'nessuna foto (facoltativa)';

  @override
  String get addPlantPhotoGallery => 'Galleria';

  @override
  String get addPlantPhotoCamera => 'Scatta';

  @override
  String get addPlantPhotoGallerySemantics => 'Scegli una foto dalla galleria';

  @override
  String get addPlantPhotoCameraSemantics => 'Scatta una foto della pianta';

  @override
  String get addPlantPhotoGuidance =>
      'Scatta con vaso e pianta interi: diventerà la sua scheda.';

  @override
  String addPlantPhotoPickerError(Object error) {
    return 'Non è stato possibile scegliere la foto: $error';
  }

  @override
  String addPlantSaveError(Object error) {
    return 'Non è stato possibile salvare la pianta: $error';
  }

  @override
  String get addPlantBack => 'Indietro';

  @override
  String get addPlantNext => 'Avanti';

  @override
  String get addPlantSave => 'Salva pianta';

  @override
  String get settingsLogout => 'Esci dall\'account';

  @override
  String get settingsLanguageTitle => 'Lingua';

  @override
  String get settingsReminderTitle => 'Orario promemoria mattutino';

  @override
  String settingsReminderUpdated(String time) {
    return '⏰ Promemoria aggiornato: $time';
  }

  @override
  String get settingsAboutVersion => 'Versione';

  @override
  String get settingsAboutVersionNumber => '0.1.0';

  @override
  String get navHome => 'Mensola';

  @override
  String get navRooms => 'Stanze';

  @override
  String get navEncyclopedia => 'Enciclopedia';

  @override
  String get navProfile => 'Profilo';

  @override
  String get navNewPlant => 'nuova pianta';

  @override
  String get navNewRoom => 'nuova stanza';

  @override
  String get errPageNotFound => 'Pagina non trovata';

  @override
  String get errPageNotFoundBody => 'Oops, questa pagina non esiste';

  @override
  String get errNetworkUnavailable =>
      'Nessuna connessione disponibile. I dati saranno sincronizzati al ritorno online.';

  @override
  String get commonButtonConfirm => 'Conferma';

  @override
  String get commonButtonClose => 'Chiudi';

  @override
  String get commonButtonRetry => 'Riprova';

  @override
  String get commonButtonAdd => 'Aggiungi';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonUnknown => 'Sconosciuto';

  @override
  String get commonLoading => 'Caricamento...';

  @override
  String get exposureNorth => 'Nord';

  @override
  String get exposureSouth => 'Sud';

  @override
  String get exposureEast => 'Est';

  @override
  String get exposureWest => 'Ovest';

  @override
  String get exposureUnknown => 'Sconosciuta';

  @override
  String get settingsDeleteAccountButton => 'Elimina account';

  @override
  String get settingsDeleteAccountDialogTitle => 'Elimina account';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Stai per eliminare definitivamente il tuo account. Tutte le tue piante, stanze e immagini saranno cancellate in modo irreversibile.';

  @override
  String get settingsDeleteAccountConfirm => 'Elimina definitivamente';

  @override
  String get profilePolaroidDefaultName => 'Il tuo nome';

  @override
  String get profileEditNameTitle => 'Il tuo nome';

  @override
  String get profileEditNameLabel => 'NOME';

  @override
  String get profileAvatarDialogTitle => 'Il tuo avatar';

  @override
  String get profileAvatarPreviewLabel => 'Così ti vedono';

  @override
  String get profileReminderPostItTitle => 'Promemoria\nmattutino';

  @override
  String get profileReminderEveryMorning => 'Ogni mattina';

  @override
  String get profileLanguageDialogSubtitle =>
      'Cambia subito la lingua dell\'app.';

  @override
  String get profileLanguageNativeItalian => 'Italiano';

  @override
  String get profileLanguageNativeEnglish => 'English';

  @override
  String get profilePermissionsTitle => 'Permessi';

  @override
  String get profilePermissionsSubtitle =>
      'Cosa può fare Piantala sul telefono e perché.';

  @override
  String get profilePermissionNotificationsName => 'Notifiche';

  @override
  String get profilePermissionNotificationsActive => 'Attive';

  @override
  String get profilePermissionNotificationsInactive => 'Non attive';

  @override
  String get profilePermissionNotificationsReason =>
      'Ti avvisano quando una pianta ha bisogno di acqua o di concime.';

  @override
  String get profilePermissionCameraName => 'Fotocamera';

  @override
  String get profilePermissionCameraGranted => 'Attiva';

  @override
  String get profilePermissionCameraNotAsked => 'Non ancora chiesta';

  @override
  String get profilePermissionCameraReason =>
      'Solo quando scatti la foto di una pianta. Le foto sono tue e restano private.';

  @override
  String get profilePermissionLocationName => 'Posizione';

  @override
  String get profilePermissionLocationUnused => 'Non usata';

  @override
  String get profilePermissionLocationReason =>
      'Se un giorno la useremo per il meteo, basterà la città, mai la posizione precisa.';

  @override
  String get profilePermissionsOpenSettings => 'Apri\nimpostazioni';

  @override
  String get profileAccountSectionTitle => 'ACCOUNT';

  @override
  String get profileAccountStripSubtitle => 'Esci, esporta, elimina';

  @override
  String get profileAccountDialogTitle => 'Account';

  @override
  String get profileAccountAccessLabel => 'ACCESSO';

  @override
  String get profileAccountPrivacyLink => 'Informativa sulla privacy';

  @override
  String get profileAccountSignOutTag => 'Esci';

  @override
  String get profileDeleteConfirmWord => 'ELIMINA';

  @override
  String get profileDeleteConfirmPrompt =>
      'Per confermare scrivi ELIMINA qui sotto.';

  @override
  String get profileDeleteConfirmLabel => 'PAROLA DI CONFERMA';

  @override
  String get plantDetailWithYouSince => 'Con te da';

  @override
  String get plantDetailAdviceTitle => 'Consigli di oggi';

  @override
  String get plantDetailGenericAdvice =>
      'Controlla il terriccio con un dito prima di annaffiare.';

  @override
  String get plantDetailWatering => 'ANNAFFIA';

  @override
  String get plantDetailFertilizing => 'CONCIMA';

  @override
  String get plantDetailToDo => 'da fare';

  @override
  String get plantDetailDone => 'fatto';

  @override
  String get plantDetailBack => 'Indietro';

  @override
  String get plantDetailEdit => 'Modifica';

  @override
  String plantDetailWateredDaysAgo(int days) {
    return 'annaffiata $days giorni fa';
  }

  @override
  String get plantDetailNeverWatered => 'mai annaffiata';

  @override
  String plantDetailFertilizedDaysAgo(int days) {
    return 'concimata $days giorni fa';
  }

  @override
  String get plantDetailNeverFertilized => 'mai concimata';

  @override
  String get plantDetailPlantFallback => 'Pianta';

  @override
  String get plantCardFlipSemantics => 'Gira la scheda';

  @override
  String get plantCardFlipToBack => 'dati di cura';

  @override
  String get plantCardFlipToFront => 'la mia pianta';

  @override
  String plantDetailPageSemantics(int current, int total) {
    return 'Pianta $current di $total';
  }

  @override
  String get plantCardTurnError =>
      'Non è stato possibile girare la scheda. Riprova.';

  @override
  String get plantCardDataError => 'Impossibile caricare i dati della specie.';

  @override
  String get plantCardBackHeading => 'scheda di cura';

  @override
  String get plantCardHydroAdvice =>
      'Controlla l\'acqua: cambiala se è torbida.';

  @override
  String get plantCardLight => 'Luce';

  @override
  String get plantCardWater => 'Acqua';

  @override
  String get plantCardHumidity => 'Umidità';

  @override
  String get plantCardTemperature => 'Temperatura';

  @override
  String get plantCardSoil => 'Terreno';

  @override
  String get plantCardFertilizer => 'Concime';

  @override
  String get plantCardPruning => 'Potatura';

  @override
  String get plantCardToxicity => 'Tossicità';

  @override
  String get plantCardLightLow => 'Anche poca';

  @override
  String get plantCardLightMedium => 'Luce media';

  @override
  String get plantCardLightBright => 'Molta luce';

  @override
  String get plantCardLightDirect => 'Sole diretto';

  @override
  String get plantCardWaterLow => 'Poca';

  @override
  String get plantCardWaterModerate => 'Moderata';

  @override
  String get plantCardWaterAbundant => 'Abbondante';

  @override
  String get plantCardWaterLowAdvice =>
      'lascia asciugare bene il terriccio tra due annaffiature';

  @override
  String get plantCardWaterModerateAdvice =>
      'lascia asciugare la superficie tra due annaffiature';

  @override
  String get plantCardWaterAbundantAdvice =>
      'tieni il terriccio sempre leggermente umido';

  @override
  String get plantCardHydroWater =>
      'In acqua: cambiala quando si intorbidisce.';

  @override
  String get plantCardHumidityLow => 'Bassa';

  @override
  String get plantCardHumidityMedium => 'Media';

  @override
  String get plantCardHumidityHigh => 'Alta';

  @override
  String get plantCardHumidityLowAdvice => 'va bene anche in aria secca';

  @override
  String get plantCardHumidityMediumAdvice => 'in casa va bene';

  @override
  String get plantCardHumidityHighAdvice =>
      'ama aria umida: vaporizza o avvicina altre piante';

  @override
  String get plantCardTemperatureRange => 'minima e massima';

  @override
  String get plantCardUnavailable => 'Dato non disponibile per questa specie.';

  @override
  String get plantCardToxicPets => 'Tossica per cani e gatti se masticata.';

  @override
  String get plantCardToxicHumans => 'Anche per le persone se ingerita.';

  @override
  String get plantCardToxicNone =>
      'Non risulta tossica per animali domestici e persone.';

  @override
  String get plantCardVetCaution =>
      'Verifica con il veterinario in caso di dubbio.';

  @override
  String get plantCardSeeEncyclopedia => 'vedi in enciclopedia';

  @override
  String plantCardAttributionOpb(String plantName) {
    return 'Dati numerici: OpenPlantBook. Testi: Piantala. Non cambiano le scadenze di $plantName.';
  }

  @override
  String plantCardAttributionCurated(String plantName) {
    return 'Testi: Piantala. Non cambiano le scadenze di $plantName.';
  }
}
