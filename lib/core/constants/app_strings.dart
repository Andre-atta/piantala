/// Stringhe di errore/messaggio auth usate da `AuthRepositoryImpl`.
abstract final class AppAuthStrings {
  // Messaggi post-azione
  static const resetEmailSent =
      "Se l'indirizzo è associato a un account, riceverai le istruzioni.";

  // Errori repository (da AuthException)
  static const errInvalidCredential = 'Email o password non validi.';
  static const errInvalidEmail = 'Inserisci un indirizzo email valido.';
  static const errWeakPassword =
      'Scegli una password più sicura, di almeno 6 caratteri.';
  static const errEmailInUse =
      'Non è possibile completare la registrazione con questi dati.';
  static const errUserDisabled =
      'Non è possibile accedere con questo account.';
  static const errTooManyRequests = 'Troppi tentativi. Riprova più tardi.';
  static const errNetworkFailed =
      'Connessione assente o instabile. Riprova.';
  static const errEmailProviderDisabledReg =
      'La registrazione con email non è attualmente disponibile.';
  static const errEmailProviderDisabledLogin =
      "L'accesso con email non è attualmente disponibile.";
  static const errRegistrationFallback =
      'Registrazione non disponibile. Riprova più tardi.';
  static const errLoginFallback =
      'Accesso non disponibile. Riprova più tardi.';
  static const errGoogleSignIn =
      'Accesso con Google non disponibile. Riprova più tardi.';
  static const errGoogleSignInNetwork =
      'Connessione assente o instabile. Riprova.';
  static const errAuthFallback =
      'Autenticazione non disponibile. Riprova più tardi.';
  static const errLogout = 'Logout non disponibile. Riprova più tardi.';
  static const errEmailRequired = 'Inserisci email e password.';
  static const errAllFieldsRequired = 'Inserisci nome, email e password.';
  static const errEmailRequiredForReset =
      'Inserisci un indirizzo email valido.';
}
