# 008 — Piano refactor UI "Aggiungi pianta"

**Stato:** Fasi 1, 2 e 3a completate; in attesa del via per la Fase 3b.

## Approccio

Rifare solo l'interfaccia del flusso di aggiunta pianta in tre passi — Specie, Posto, Foto — mantenendo la logica dati esistente, `image_picker`, provider, repository e schema. Seguire le tavole per composizione e aspetto; usare il tema e metriche centralizzate per colori, tipografia e misure; usare le stringhe ARB italiane e inglesi anche per tutte le etichette Semantics.

`GridPhotoBackdrop` segue tavola e misure richieste: la schermata Enciclopedia attuale non contiene una griglia fotografica riusabile. Con zero stanze, la creazione rapida mantiene la logica corrente: crea "Soggiorno" e la seleziona automaticamente; cambia solo la presentazione in stile carta. Una spiegazione cartacea minima precede l'apertura della camera da Scatta e chiarisce che la foto è facoltativa.

### Stato delle fasi

- [x] Fase 1 — Localizzazione e metriche
- [x] Fase 2 — Componenti comuni
- [x] Fase 3a — Specie
- [ ] Fase 3b — Posto
- [ ] Fase 3c — Foto
- [ ] Fase 4 — Spiegazione facoltativa della fotocamera
- [ ] Fase 5 — Verifica e documentazione test

## Fasi

### 1. Localizzazione e metriche

**File da modificare**
- `lib/l10n/app_it.arb`
- `lib/l10n/app_en.arb`

**File da creare**
- `lib/presentation/widgets/common/add_plant_metrics.dart`

**Lavoro**
- Aggiungere stringhe IT/EN per titoli, passi, campi, ricerca, risultati e stati vuoti/loading/errore, inserimento manuale, posto, stanze, metodo di coltivazione, foto, validazione, dialog camera e navigazione.
- Includere etichette, hint e descrizioni Semantics in entrambe le lingue.
- Centralizzare le metriche della feature e dei nuovi componenti, comprese misure, rotazioni e ombre. La griglia fotografica usa celle 19,2 × 19,3 px, linee `rgba(41,45,37,.45)`, bordo 1 px `#292D25` e rotazione lieve; i valori cromatici sono ricavati dal tema/tokens, non hardcodati nei widget.

**Test**
- Nessun test autonomo per le stringhe; eseguire `fvm flutter gen-l10n` quando gli ARB sono modificati.
- Test dei componenti e schermata nelle fasi successive copriranno uso delle stringhe e Semantics.

### 2. Componenti comuni

**File da creare**
- `lib/presentation/widgets/common/icon_pill_button.dart`
- `test/widget/common/icon_pill_button_test.dart`
- `lib/presentation/widgets/common/add_plant_stepper.dart`
- `test/widget/common/add_plant_stepper_test.dart`
- `lib/presentation/widgets/common/grid_photo_backdrop.dart`
- `test/widget/common/grid_photo_backdrop_test.dart`

**Lavoro**
- `IconPillButton`: icona da 20 px, etichetta maiuscola, bordo irregolare e ombra dura a tre copie. Galleria e Scatta usano questo widget e mai cartellini.
- Stepper circolare: tre cerchi uniti da linea tratteggiata, spunta sui passi completati e terracotta sul passo attivo.
- `GridPhotoBackdrop`: dipinge la griglia dietro l'anteprima secondo le metriche definite nella Fase 1.
- I soli cartellini nel flusso saranno Indietro e Avanti/Salva pianta.

**Riferimenti visivi**
- `ai_specs/img/008-references/008-Aggiungi-pianta.png`
- `ai_specs/img/008-references/008-Aggiungi-pianta-foto.png`

**Test**
- Test widget per ogni componente: dimensioni dell'area tattile almeno 48 dp, Semantics/label, testo a scala 1,5 senza overflow.
- Golden da generare dopo l'approvazione dell'aspetto finale; non sono prerequisito per questa fase.

### 3a. Passo Specie

**File da modificare**
- `lib/presentation/screens/add_plant/add_plant_screen.dart`
- `lib/l10n/app_it.arb`
- `lib/l10n/app_en.arb`

**File da creare**
- `test/widget/add_plant/add_plant_screen_test.dart` (può essere completato progressivamente nelle fasi 3a–3c).

**Lavoro**
- Ricerca OPB con risultati mostrati come ritagli di carta; mantenere la selezione del risultato e presentare caricamento, nessun risultato ed errore.
- Spostare fuori da questo passo il metodo di coltivazione: verrà scelto in Posto.
- Mantenere nome personalizzato opzionale e inserimento manuale. In manuale, il nome pianta è obbligatorio.
- Sostituire lo SnackBar di validazione specie con una nota inline localizzata vicino alla ricerca/selezione; se è attivo inserimento manuale, mostrare la validazione del nome sotto il campo. La nota si aggiorna/scompare quando l'input diventa valido. Il nome personalizzato resta facoltativo e vuoto non produce errore.

**Riferimenti visivi**
- `ai_specs/img/008-references/008-Aggiungi-pianta.png`
- `ai_specs/img/008-references/008-Aggiungi-pianta-ricerca-specie.png`

**Test**
- Estendere `test/widget/add_plant/add_plant_screen_test.dart`: stato iniziale/ricerca, risultati e selezione, loading/vuoto/errore, inserimento manuale, nome manuale mancante e nome personalizzato opzionale.
- Verificare che gli errori non mostrino SnackBar e siano accessibili con Semantics localizzate.

### 3b. Passo Posto

**File da modificare**
- `lib/presentation/screens/add_plant/add_plant_screen.dart`
- `lib/l10n/app_it.arb`
- `lib/l10n/app_en.arb`

**Lavoro**
- Presentare selezione stanza e metodo di coltivazione (in terra/idrocoltura), spostato qui dal passo Specie.
- Con zero stanze mostrare lo stato vuoto localizzato “nessuna stanza” e il bottone in stile carta “Crea stanza Soggiorno”. Al tocco creare direttamente la stanza predefinita “Soggiorno” usando la stessa logica attuale e selezionarla automaticamente; cambia solo la presentazione.
- Esporre loading e errore del caricamento stanze.
- Sostituire lo SnackBar di validazione stanza con una nota inline localizzata nel passo Posto, rimossa quando l'utente seleziona una stanza.
- **Non usare né modificare** `lib/presentation/screens/rooms/widgets/room_dialog.dart` o i relativi test in questo flusso. Se un errore della creazione rapida non è visibile all'utente, annotare il limite in `ai_specs/008-add-plant-refactor-tweaks.md`.

**Riferimenti visivi**
- `ai_specs/img/008-references/008-Aggiungi-pianta-assegna-stanza.png`

**Test**
- Estendere `test/widget/add_plant/add_plant_screen_test.dart`: lista stanze, stato senza stanze/azione rapida, selezione stanza, loading/errore e metodi di coltivazione; confermare nota inline al tentativo di avanzare senza stanza e sua rimozione dopo selezione.
- Verificare che il bottone crei una stanza "Soggiorno" e che venga selezionata automaticamente.

### 3c. Passo Foto

**File da modificare**
- `lib/presentation/screens/add_plant/add_plant_screen.dart`
- `lib/l10n/app_it.arb`
- `lib/l10n/app_en.arb`

**Lavoro**
- Mostrare anteprima foto sul `GridPhotoBackdrop`, o la griglia vuota illustrata dalla tavola.
- Mantenere `image_picker` per galleria e camera. Galleria e Scatta sono `IconPillButton` con label localizzate.
- Gestire annullamento del picker senza errore o perdita delle scelte precedenti; mostrare errori effettivi del picker/salvataggio con dialog carta o nota inline, mai SnackBar.
- La foto resta facoltativa; solo il cartellino Salva pianta conclude il flusso.

**Riferimenti visivi**
- `ai_specs/img/008-references/008-Aggiungi-pianta-foto.png`

**Test**
- Estendere `test/widget/add_plant/add_plant_screen_test.dart`: rendering anteprima/griglia, azioni Galleria e Scatta, annullamento del picker, mantenimento stato e errori senza SnackBar.
- Verificare target minimo 48 dp e Semantics localizzate delle due azioni.

### 4. Spiegazione minima prima della fotocamera

**File da creare**
- `lib/presentation/widgets/common/optional_camera_note.dart`
- `test/widget/common/optional_camera_note_test.dart`

**File da modificare**
- `lib/presentation/screens/add_plant/add_plant_screen.dart`
- `lib/l10n/app_it.arb`
- `lib/l10n/app_en.arb`

**Lavoro**
- Creare un widget dedicato che presenta una breve spiegazione su carta: usare la fotocamera è facoltativo e la pianta può essere salvata anche senza foto.
- Punto d'ingresso: al tocco di Scatta, prima di chiamare `image_picker` con `ImageSource.camera`, mostrare la nota; proseguire con il picker solo dopo conferma esplicita, chiudere senza aprire la camera in caso di annullamento.
- Aggiungere testo e Semantics equivalenti in italiano e inglese. Non introdurre gestione del permesso negato/negato per sempre o accesso alle impostazioni in questa feature.
- Verifica del manifest Android: `android/app/src/main/AndroidManifest.xml` non dichiara `android.permission.CAMERA`. Annotare lo stato; mantenere il flusso tramite `image_picker` senza modificare il manifest nell'ambito UI, salvo diversa decisione esplicita.

**Riferimenti visivi**
- `ai_specs/img/008-references/008-Aggiungi-pianta-foto.png` per l'azione Scatta e il flusso corrente.
- `ai_specs/img/008-references/008-Aggiungi-pianta-fotocamera-guidata.png` è solo riferimento del follow-up, non va implementata la camera guidata.

**Test**
- `test/widget/common/optional_camera_note_test.dart`: rendering, Semantics, testo a scala 1,5 e assenza overflow.
- `test/widget/add_plant/add_plant_screen_test.dart`: Scatta apre prima la nota; conferma prosegue col picker camera; annullamento della nota non lo apre.

### 5. Verifica e documentazione

**File da modificare**
- `docs/TEST.md`

**File di test interessati**
- `test/widget/common/icon_pill_button_test.dart`
- `test/widget/common/add_plant_stepper_test.dart`
- `test/widget/common/grid_photo_backdrop_test.dart`
- `test/widget/common/optional_camera_note_test.dart`
- `test/widget/add_plant/add_plant_screen_test.dart`

**Lavoro e test automatici**
- Completare test schermata: render senza crash, navigazione dei tre passi, selezione specie/manuale, conservazione dello stato tornando indietro, posto, foto, error handling e accessibilità.
- Testare tastiera aperta senza overflow; testo ingrandito 1,5 per tutti i componenti condivisi.
- Comandi da eseguire, se pertinenti:
  - `fvm flutter gen-l10n` (se cambiano gli ARB)
  - `fvm flutter test test/widget/common/icon_pill_button_test.dart test/widget/common/add_plant_stepper_test.dart test/widget/common/grid_photo_backdrop_test.dart test/widget/common/optional_camera_note_test.dart test/widget/add_plant/add_plant_screen_test.dart`
  - `fvm flutter analyze`
- Aggiornare `docs/TEST.md` con casi manuali per: camera annullata dall'utente, scelta dalla galleria, nessuna stanza e creazione rapida, tastiera aperta e testo ingrandito. Annotare esito e dispositivo seguendo il formato esistente.
- Generare/aggiornare i golden solo dopo la revisione visuale. Eseguire i casi manuali sul telefono; registrare ciò che resta da fare senza dichiararlo verificato.

## Stato mantenuto andando Indietro

- Da Posto a Specie: conservare specie selezionata o modalità manuale, query e testo manuale/nome personalizzato.
- Da Foto a Posto: conservare stanza selezionata e metodo di coltivazione.
- Da Posto a Foto e tra le schermate: conservare l'eventuale immagine già selezionata; annullare il picker non deve cancellare o sostituire la selezione.
- Andare avanti o indietro non salva la pianta né azzera i dati. Indietro da Specie chiude il flusso secondo la navigazione esistente; chiusura/uscita prima di Salva pianta abbandona le modifiche non salvate.

## Rischi e follow-up esclusi

- La griglia fotografica descritta come “identica a quella dell'enciclopedia” non è presente nel codice della `EncyclopediaScreen`: implementarla secondo la tavola e le misure richieste, senza modificare l'enciclopedia.
- Ricerca OPB e stanze hanno stati asincroni: mostrarne loading/error/vuoto senza cambiare provider.
- La creazione rapida usa la logica esistente per creare "Soggiorno" e preselezionarla; `RoomDialog` non viene usato in questo flusso.
- Il manifest Android principale non dichiara CAMERA; il piano conserva `image_picker` e non propone una modifica al manifest in questa feature.
- Follow-up esclusi: fotocamera guidata con sagoma/linea di base; spiegazione dettagliata della fotocamera nel Profilo e gestione di permesso negato/negato per sempre/apertura impostazioni; ritaglio; rimozione EXIF.

## Vincoli

- Non modificare `ai_specs/008-add-plant-refactor.md`.
- Non modificare `lib/presentation/screens/rooms/widgets/room_dialog.dart` né il relativo test.
- Non modificare `edit_plant_dialog.dart`, provider, repository, schema o `pubspec.yaml`; mantenere `image_picker`.
- Nessuna operazione Git.
