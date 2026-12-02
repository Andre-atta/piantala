# 008 — Ritocchi e note di allineamento

Registro delle modifiche fatte durante o dopo l'implementazione che si discostano dal piano o dai requisiti. Una riga per ritocco: cosa, perché, file toccati.

Formato:
- `AAAA-MM-GG` — cosa è cambiato rispetto al piano. Motivo. File: `percorso`.

## Note concordate in pianificazione — 2026-12-01

- **Spiegazione minima della camera:** prima di aprire la camera da Scatta, mostrare una breve nota su carta che chiarisce che la foto è facoltativa. È prevista per rispettare `AGENT.md` §11.1 pur mantenendo fuori ambito la schermata completa di spiegazione del permesso. In un altro momento va aggiunto nel Profilo un dettaglio più completo su come viene gestita la camera e sui relativi permessi. File previsti: schermata Aggiungi pianta, nuovo widget comune e ARB IT/EN; la parte Profilo è follow-up escluso.
- **Griglia:** usare tavola e misure richieste per `GridPhotoBackdrop`; la `EncyclopediaScreen` attuale non contiene nel codice una griglia fotografica da riusare o allineare. Nessuna modifica all'enciclopedia prevista.
- **Manifest:** `android/app/src/main/AndroidManifest.xml` non dichiara `android.permission.CAMERA`. La feature mantiene `image_picker` e non prevede modifiche al manifest, salvo decisione esplicita successiva.
- **Creazione rapida:** invariata (Soggiorno di default, preselezionato). RoomDialog non viene usato in questo flusso. Decisione di Andrea dopo prova sul telefono 2026-12-01.

## Ritocchi di implementazione

- `2026-12-02` — Allineata la sola presentazione del passo Specie: foglio irregolare su tutti i lati, rotazione `-0,4°` e tre ombre con `paintPaperDepth` esistente; nastro seghettato `116 × 30` ruotato `-3°`; titolo minuscolo Barriecito `24/30` ruotato `-1°`; sottolineatura terracotta del passo attivo; checkbox disegnata a mano `32 px` e testo `15 px`; risultati `19/26` e `13/18` con nome scientifico verde scuro; link manuale maiuscolo con sottolineatura ondulata. I nomi comuni OPB sono capitalizzati in visualizzazione e omessi quando coincidono con il nome scientifico senza distinzione di maiuscole. Rigenerato il golden della schermata Specie. I file nominati nella richiesta (`Aggiungi-specie.png` e `Aggiungi-specie-risultati.png`) non sono presenti nel repository: per il confronto sono state usate le reference disponibili `008-Aggiungi-pianta.png` e `008-Aggiungi-pianta-ricerca-specie.png`. File: `lib/presentation/screens/add_plant/add_plant_screen.dart`, `lib/presentation/widgets/common/add_plant_metrics.dart`, `lib/presentation/widgets/common/add_plant_stepper.dart`, `lib/presentation/widgets/common/paper_text_link.dart`, `lib/presentation/screens/profile/widgets/paper_depth.dart`, `lib/l10n/app_it.arb`, `lib/l10n/app_en.arb`, `test/widget/add_plant/add_plant_screen_test.dart`, `test/widget/common/paper_text_link_test.dart`.
- `2026-12-02` — Nel solo passo Specie, i cartellini Indietro/Avanti sono ora ancorati al bordo del foglio con spilla e filo esistenti, rotazioni `-1°`/`+1,2°` e target touch invariato; la X è nascosta solo qui e Indietro continua a chiudere il flusso. Nei passi successivi la X chiude l'intero flusso mentre Indietro torna al passo precedente. Ricerca e campi carta del passo usano una sottolineatura ondulata condivisa scalata alla larghezza disponibile; etichette a `13 px`, distanze ricerca/nome e nome/casella portate rispettivamente a `100 px` e `112 px` (scelta intenzionale superiore alla tavola). Il nastro conserva forma e dimensioni, con riempimento al `65%` e bordo al `50%`. File: `lib/presentation/screens/add_plant/add_plant_screen.dart`, `lib/presentation/widgets/common/add_plant_metrics.dart`, `lib/presentation/widgets/common/hanging_tag.dart`, `lib/presentation/widgets/common/paper_component_metrics.dart`, `lib/presentation/widgets/common/paper_field_underline.dart`, `lib/presentation/widgets/common/paper_text_field.dart`, `test/widget/add_plant/add_plant_screen_test.dart`, `test/widget/common/paper_text_field_test.dart`.
- `2026-12-02` — Rifatto il solo passo Posto secondo `008-Aggiungi-pianta-assegna-stanza.png`: titoli Barriecito minuscoli, cartellini stanza in carta selezionabili con semantica radio esclusiva, indicatore selezione e nastrino alternati; esposizioni localizzate tramite `localizedExposure` e stringhe già usate da Stanze. Aggiunto link ondulato `+ NUOVA STANZA` che apre il `RoomDialog` esistente; lo stato senza stanze mantiene la creazione rapida del Soggiorno predefinito e lo seleziona, senza usare il dialog. Aggiunti i due cartellini In terra/Idrocoltura con cambio di stile e icone disegnate, contenuto scorrevole e messaggi inline per mancata selezione/caricamento/creazione, senza SnackBar. Aggiornate le traduzioni IT/EN per il nome della stanza predefinita e l'errore di creazione; rigenerato solo il golden Posto. File: `lib/presentation/screens/add_plant/add_plant_screen.dart`, `lib/presentation/widgets/add_plant/add_plant_room_card.dart`, `lib/presentation/widgets/add_plant/cultivation_method_card.dart`, `lib/presentation/widgets/common/add_plant_metrics.dart`, `lib/presentation/widgets/common/paper_text_link.dart`, `lib/l10n/app_it.arb`, `lib/l10n/app_en.arb`, `lib/l10n/app_localizations.dart`, `lib/l10n/app_localizations_it.dart`, `lib/l10n/app_localizations_en.dart`, `test/widget/add_plant/add_plant_screen_test.dart`.

## Elenco riuso e promozione componenti comuni (pre-3c)

### Da spostare in `lib/presentation/widgets/common/` (commit A, golden invariati)
- `paper_depth.dart` (`paintPaperDepth`, `irregularRectPath`, `drawDashedPath`, `paintTactilePin`): da `screens/profile/widgets/` a `widgets/common/` (usato da Profilo e Aggiungi pianta). Costanti condivise di ombra/bordo spostate in `paper_component_metrics.dart` e riferite da `ProfileMetrics` per non introdurre dipendenze da `screens/profile/`.
- `tactile_pin_dot.dart` (`TactilePinDot`): da `screens/profile/widgets/` a `widgets/common/` (usato da Profilo e dal cartellino stanza in Posto).
- `sketch_paper_painter.dart` (`SketchPaperBorderPainter`): da `screens/profile/widgets/` a `widgets/common/` (usato da Profilo, cartellino stanza in Posto, risultati ricerca e casella manuale in Specie).
- `paper_tape.dart` (`PaperTape` e `paintPaperTape`): estratto dal `_paintTape` di Specie (`add_plant_screen.dart`) e da quello di `TornPaperSheet` (`torn_paper_sheet.dart` usato in Stanze), con `width`, `height`, `rotationDegrees`, `fillColor`, `borderColor`, `fillOpacity`, `borderOpacity`, `strokeWidth` e bordo seghettato (`serrated`) configurabili (verificando che i golden di Stanze restino identici).

### Da NON spostare (restano nei rispettivi screen/widgets)
- `reminder_post_it.dart` (`ReminderPostIt`): usato solo da `profile_board.dart` (Profilo).
- `profile_polaroid.dart` (`ProfilePolaroid`): usato solo da `profile_board.dart` (Profilo).
- `room_paper_card.dart` (`RoomPaperCard`): non toccato, resta in `screens/rooms/widgets/`.

### Riorganizzazione cartelle Aggiungi pianta (commit intermedio)
- Spostamento widget di `add_plant` da `widgets/add_plant/` (e metriche da `widgets/common/add_plant_metrics.dart`) in `screens/add_plant/` / `screens/add_plant/widgets/` e spezzettamento di `add_plant_screen.dart` in `screens/add_plant/widgets/`.

### Da riusare nelle correzioni Posto e Specie (passo B)
- `AddPlantRoomCard` (`screens/add_plant/widgets/`): riusa `SketchPaperBorderPainter` + `paintPaperDepth` (tre ombre), `TactilePinDot` per la spilla selezionata e `PaperTape` per il nastrino non selezionato.
- `_SpeciesPaperPainter` (Specie): riusa `paintPaperTape` (`PaperTape`) al posto di `_paintTape` locale.
- `_SpeciesResultCard` (Specie): riusa `SketchPaperBorderPainter` + `paintPaperDepth` quando selezionato.
- `_ManualEntryToggle` (Specie): riusa `SketchPaperBorderPainter` + `paintPaperDepth` per la casella manuale.
