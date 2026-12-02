# Piantala — Test manuali sul telefono

Registro dei test che si fanno a mano sul telefono. Per ogni test: esegui i passi, scrivi data, esito e note. I test automatici (`fvm flutter test`) sono un'altra cosa e non stanno qui.

Come si compila: nella colonna **Esito** metti ✅ (ok), ❌ (non va) o ⚠️ (funziona ma con un difetto); in **Note** scrivi cosa hai visto (se ❌ o ⚠️, anche i passi per riprodurre). Se rifai un test, aggiungi una riga nuova sotto la stessa sigla, non cancellare la vecchia.

Prima di cominciare: build di debug o release installata sul telefono, versione e commit scritti qui sotto.

| Data       | Build (debug/release) | Commit   | Telefono / Android |
|------------|-----------------------|----------|--------------------|
| 28/11/2026 | 0.1.0 | 4bae6713 | Samsung s25plus    |

---

## A — Account

| ID | Cosa provare | Atteso | Data        | Esito | Note                                                                      |
|---|---|---|-------------|-------|---------------------------------------------------------------------------|
| A-01 | Registrati con email e password (account nuovo) | Entri nell'app; nome = quello scritto | 28/11/2026  | ✅     |                                                                           |
| A-02 | Esci e rientra con email e password | Rientri; piante e stanze ci sono ancora | 28/11/2026  | ✅     |                                                                           |
| A-03 | Entra con Google (account mai usato) | Entri; nome e foto di Google | 28/11/2026  | ✅     |                                                                           |
| A-04 | Dopo A-01, esci ed entra con Google usando LA STESSA email | Annota cosa succede (unione degli account? errore? due utenti?) | 28/11/2026  | ✅     | viene detto che la mail è già in uso e non lascia creare un nuovo account |
| A-05 | Controlla su Firebase Console → Authentication gli utenti creati in A-01 e A-03 | Stessa forma: un utente ciascuno | 28/11/2026  | ✅     |                                                                           |
| A-06 | Controlla Firestore: dopo la sola registrazione NON c'è `users/{uid}` scritto dalla registrazione (può comparire dopo, con il token FCM) | Nessun campo `email`/`displayName` in `users/{uid}` | 28/11/2026  | ✅     |                                                                           |
| A-07 | «Ho dimenticato la password» con un'email esistente e con una inesistente | Stesso messaggio neutro in entrambi i casi | 28/11/2026  | ✅     |                                                                           |
| A-08 | Password sbagliata, poi email inesistente | Stesso messaggio neutro | 28/11/2026  | ✅     |                                                                           |
| A-09 | Esci con l'app offline (modalità aereo) | Esci comunque entro pochi secondi | 28/11/2026  | ✅     |                                                                           |

## P — Piante

| ID | Cosa provare | Atteso | Data       | Esito | Note                                           |
|---|---|---|------------|---|------------------------------------------------|
| P-01 | Aggiungi una pianta da ricerca specie (con foto) | Compare sullo scaffale della stanza scelta | 28/11/2026 |✅ |                                                |
| P-02 | Aggiungi una pianta senza foto | Compare con la grafica di default | 28/11/2026 |✅ |                                                |
| P-03 | Modifica nome e frequenza di innaffiatura | Cambi visibili in Home e nel dettaglio | 28/22/2026 |✅ | non puoi cambiare la frequenza di innaffiatura |
| P-04 | Segna «innaffiata» | Il segnale di sete sparisce; prossima data corretta | 28/11/2026 |✅ |                                                |
| P-05 | Segna «concimata» | Segnale e prossima data corretti | 28/11/2026 |✅ |                                                |
| P-06 | Elimina una pianta | Sparisce da Home; su Firestore sparisce dopo qualche secondo | 28/11/2026 |✅ |                                                |
| P-07 | Sposta una pianta su un'altra stanza | Compare nella nuova stanza, non nella vecchia |            | |                                                |

## AP — Aggiungi pianta (008)

| ID | Cosa provare | Atteso | Data | Esito | Note |
|---|---|---|---|---|---|
| AP-01 | Apri il passo Foto senza selezionare un'immagine | La griglia mostra al centro «nessuna foto (facoltativa)»; non compaiono sagoma, steli, linea o etichetta | | | |
| AP-02 | Scegli un'immagine dalla Galleria | L'immagine riempie la cornice con ritaglio cover; il nome e le scelte precedenti restano invariati | | | |
| AP-03 | Annulla il picker di Galleria o Fotocamera | La selezione corrente resta invariata e non appare un errore | | | |
| AP-04 | Se il picker restituisce un errore, prova a scegliere una foto | Appare una nota inline su carta; nessuno SnackBar e nessuna perdita della selezione precedente | | | |
| AP-05 | Controlla la frase sotto le pill e ingrandisci il testo a 1,5× | La frase completa è leggibile, anche su due righe, senza tagli né overflow | | | |
| AP-06 | Confronta il bordo del foglio nei passi Specie, Posto e Foto | Rotazione e profilo del foglio coincidono; le spille dei cartellini restano allineate al bordo | | | |
| AP-07 | Apri il flusso Aggiungi pianta | Lo sfondo WallBackdrop è visibile e continuo in tutti e tre i passi | | | |
| AP-08 | Tocca Scatta e completa o annulla il picker di sistema | Il picker si apre direttamente, senza nota introduttiva per il permesso | | | |

## R — Stanze

| ID | Cosa provare | Atteso | Data | Esito | Note |
|---|---|---|---|---|---|
| R-01 | Crea una stanza con esposizione (bussola) | Compare nelle pagine della Home | | | |
| R-02 | Elimina una stanza con piante dentro | Comportamento come da use case (le piante seguono le regole stabilite) — annota cosa succede | | | |
| R-03 | Rinomina una stanza | Nome nuovo ovunque | | | |

## O — Offline e sincronizzazione

| ID | Cosa provare | Atteso | Data | Esito | Note |
|---|---|---|---|---|---|
| O-01 | Modalità aereo → aggiungi una pianta → riaccendi la rete | Compare su Firestore entro un minuto | | | |
| O-02 | Modalità aereo → modifica una pianta → riaccendi la rete | La modifica arriva su Firestore | | | |
| O-03 | Modalità aereo → elimina una pianta → riaccendi la rete | Sparisce anche da Firestore e non ritorna | | | |
| O-04 | Modalità aereo → fai 3 modifiche → chiudi l'app dai recenti → riaccendi la rete → riapri | Tutte le modifiche arrivano | | | |
| O-05 | Modifica la stessa pianta da Firebase Console mentre l'app è aperta | La modifica compare nell'app | | | |
| O-06 | (se hai un secondo dispositivo) stessa pianta modificata offline sui due | Annota quale modifica vince | | | |

## N — Notifiche

| ID | Cosa provare | Atteso | Data | Esito | Note |
|---|---|---|---|---|---|
| N-01 | Promemoria tra 2 minuti con una pianta in scadenza OGGI, app chiusa | Arriva «Momento di innaffiare!» entro qualche minuto | | | |
| N-02 | Promemoria tra 2 minuti con una pianta GIÀ SCADUTA da giorni e nessuna in scadenza oggi | (Difetto noto del 28 nov) oggi NON arriva; dopo la correzione deve arrivare | | | |
| N-03 | Pianta scaduta da 2 giorni | Notifica «ha sete» alle 10:00 | | | |
| N-04 | Tocca la notifica di una pianta | Si apre il dettaglio di QUELLA pianta | | | |
| N-05 | Tocca la notifica con l'app chiusa del tutto | Si apre l'app e poi la pianta | | | |
| N-06 | Riavvia il telefono | Le notifiche programmate arrivano comunque | | | |
| N-07 | Cambia l'orario del promemoria dalla Bacheca | Il nuovo orario vale dal giorno stesso | | | |
| N-08 | Nega il permesso notifiche (Impostazioni di sistema) | L'app non si rompe; la nota Permessi dice «Disattivate» | | | |
| N-09 | Innaffia la pianta dopo che la notifica è già arrivata | Le notifiche di quella pianta sparisce/non si ripete | | | |
| N-10 | Annota ritardo medio tra orario impostato e arrivo (3 prove) | Qualche minuto di scarto è normale (programmazione inesatta) | | | |

## B — Profilo (Bacheca)

| ID | Cosa provare | Atteso | Data       | Esito | Note                                             |
|---|---|---|------------|---|--------------------------------------------------|
| B-01 | Cambia la foto dalla polaroid (galleria) | Foto nuova subito; resta dopo riavvio | 28/11/2026 |✅ |                                                  |
| B-02 | Cambia foto con una molto grande | Si carica senza bloccare l'app |            | |                                                  |
| B-03 | Cambia foto offline | Messaggio chiaro, foto precedente resta | 28/11/2026 |✅ | nome e foto cambiati offline, rimane persistente |
| B-04 | Cambia il nome | Nome nuovo sulla polaroid e al riavvio | 28/11/2026 |✅ |                                                  |
| B-05 | Cambia lingua IT ↔ EN | Cambia subito in tutta l'app | 28/11/2026 |✅ |                                                  |
| B-06 | Cambia l'orario del promemoria (foglio a ruote) e premi Annulla | Non cambia nulla | 28/11/2026 |✅ |                                                  |
| B-07 | Cambia l'orario e premi Salva | Il post-it mostra il nuovo orario | 28/11/2026 |✅ |                                                  |
| B-08 | Apri «Permessi» → «Apri impostazioni» | Si aprono le impostazioni dell'app del telefono | 28/11/2026 |✅ |                                                  |
| B-09 | Esci dal foglio Account | Torni al login | 28/11/2026 |✅ |                                                  |
| B-10 | Ruota il telefono / testo grande nelle impostazioni di sistema | Nessun testo tagliato o sovrapposto | 28/11/2026 |⚠️ | l'app funziona ma la ux diventa terribile        |

## S — Sicurezza e regole (da PC)

| ID | Cosa provare | Atteso | Data | Esito | Note |
|---|---|---|---|---|---|
| S-01 | `npm test` in `tool/rules-test` (emulatore Firebase) | Tutti i test delle rules passano | | | |
| S-02 | Da un account di prova: provare a scrivere `tier` su `users/{uid}` dal client | Rifiutato dalle rules | | | |
| S-03 | Leggere i dati di un altro utente | Rifiutato | | | |

## Z — Prima beta (smoke test prima di ogni build ai tester)

| ID | Cosa provare | Atteso | Data | Esito | Note |
|---|---|---|---|---|---|
| Z-01 | Installazione pulita (disinstalla e reinstalla) | Parte il login, nessun crash | | | |
| Z-02 | Percorso intero: registrati → crea stanza → aggiungi pianta → innaffia → esci → rientra | Tutto presente | | | |
| Z-03 | Rete lenta o assente al primo avvio | Nessun crash | | | |
| Z-04 | Uso di 10 minuti senza chiudere l'app | Nessun rallentamento evidente, batteria normale | | | |
| Z-05 | Versione mostrata in Bacheca = versione della build | Coincide | | | |
