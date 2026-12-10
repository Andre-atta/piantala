# 009 — Card "Mia pianta" (fronte e retro)

Obiettivo: rifare il dettaglio pianta (oggi `plant_detail_screen.dart`) come card a due facce, con girata animata. Solo UI: logica di annaffiatura/concimazione, provider e repository non cambiano. Riferimenti: `ai_specs/img/009-references/Pianta-3.png` (fronte) e `Pianta-retro-3.png` (retro). Dati e testi del retro: `dati-delle-card.md`, non inventare regole.

## Regole
- Struttura: `screens/plant_detail/` con `plant_detail_metrics.dart` e `widgets/`. Prima di disegnare nastro, spilla, foglio, post-it, ombre, riusa `widgets/common/` (`SketchPaperBorderPainter`, `paintPaperDepth`, `TactilePinDot`, `PaperTape`, `GridPhotoBackdrop`, `WallBackdrop`). Post-it: promuovi `ReminderPostIt` in `common` se lo riusi.
- Solo i file elencati; se ne serve un altro, fermati e chiedi. Spostamenti con `git mv`.
- Tema e token, nessun colore hardcoded; testi IT/EN in ARB; Semantics localizzate; area toccabile 48 px.
- File del Blocco C: `lib/presentation/screens/plant_detail/plant_detail_screen.dart`, `plant_detail_metrics.dart`, `widgets/plant_card.dart`, `widgets/plant_card_front.dart`, `widgets/plant_card_back.dart`, `lib/presentation/providers/plant_detail_providers.dart`, `lib/presentation/widgets/common/room_page_indicator.dart`, `paper_text_link.dart`, `lib/presentation/screens/home/widgets/home_header.dart`, `lib/l10n/app_it.arb`, `app_en.arb` e file localizzazione generati, `AGENT.md`, `docs/design/art-direction.md`, questo file, `ai_specs/dati-delle-card.md` e questo file tweaks.

## Blocco A — Fronte
Card 362 × 754, rotazione +0,5°, foglio irregolare con tre ombre dure.
1. **Frecce:** indietro (sinistra) e modifica (destra, apre l'`edit_plant_dialog` esistente) come icone semplici verdi `#344E41`, a 6 px dai bordi, ruotate −4° e +5°. Niente pallini.
2. **Titolo:** nome personalizzato centrato, Sue Ellen Francisco 64/70, `#344E41`.
3. **Post-it "Con te da":** 98 px, `#EFD27A`, ruotato +3°, a 224 px da sinistra e 64 dall'alto del contenuto; spilla terracotta in alto; data in Barriecito 15/16. Data: `acquisitionDate`, altrimenti `createdAt`.
4. **Griglia + immagine:** cornice 310 × 225 a 112 px dall'alto, ruotata −1°, con GridPhotoBackdrop. La foto dell'utente va dentro la cornice con cover. Senza foto, il PNG della specie da plant_asset_resolver esce di 17 px sopra la cornice (290 × 286, contain, allineato in basso). Il ritaglio dello sfondo delle foto è una feature futura: non implementarlo.
5. **Timbri Annaffia e Concima:** cerchi 100 × 100 (bordo `#344E41` 2,2 px + anello tratteggiato 1,2 px), a −7 px / 233 px da sinistra, 320 / 328 dall'alto, ruotati −10° e +9°, `mix-blend-mode: multiply`. Icona 22 px, etichetta 10 px maiuscola `.16em`, sotto "da fare" in Barriecito 13/14. Stato "fatto": spunta sul timbro. Toccando eseguono l'azione esistente.
6. **Riga di stato:** a 439 px, centrata, 12/17 `#3A3E34`: "annaffiata N giorni fa · concimata N giorni fa" dai dati reali.
7. **Consigli di oggi:** linea ondulata a 485 px, titolo Barriecito 22/28 −1°, fino a due consigli con icona 22 px e testo 14/20. ⚠ Il meteo non c'è ancora: in questo blocco mostra un solo consiglio generico (da `dati-delle-card.md` §12, caso "nessun dato/permesso"), senza richiesta di posizione.

## Blocco B — Retro e girata (dopo A approvato)
- Retro come `Pianta-retro-3`: card 362 × 700, titolo con `h1` del tema a 32/50; nome comune localizzato (ripiego sullo scientifico), sotto il solo `scientificName` in regular, senza varietà né famiglia; griglia a 8 voci (Luce, Acqua, Umidità, Temperatura, Terreno, Concime, Potatura, Tossicità) con le misure della tavola, nastrino segnalibro "vedi in enciclopedia" (apre la specie) e riga di attribuzione OPB. I valori numerici diventano parole secondo `dati-delle-card.md`.

## Blocco C — Comandi di girata e cambio pianta

Questo blocco sostituisce le modalità di girata del Blocco B; contenuti, retro e nastrino restano invariati.

1. **Girare con un comando:** su fronte e retro, link testuale in basso a destra, dentro la card, con area toccabile minima 48 dp. Riutilizzare `PaperTextLink` o un equivalente condiviso esistente; non creare un nuovo widget. Fronte: "dati di cura" con freccia a destra. Retro: "la mia pianta" con freccia a sinistra. Il tocco avvia la girata esistente, con perno a sinistra e durata 600 ms; con `MediaQuery.disableAnimations` è istantanea. Semantics: "Gira la scheda". "Vedi in enciclopedia", la sua freccia e il nastrino sul retro restano invariati.
2. **Rimozioni:** eliminare il trascinamento che segue il dito (soglie, velocità e margine dei bordi), l'indizio animato delle prime aperture e il contatore in `shared_preferences`, le scritte "scorri per girare/tornare" e le costanti che rimangono inutilizzate.
3. **Cambio pianta:** `PageView` orizzontale tra le piante dello stesso gruppo, nell'ordine della mensola; la pianta aperta dalla Home è la pagina iniziale. Le piante senza stanza (incluse quelle con stanza non più esistente) formano un gruppo. Ogni pagina parte dal fronte e vengono costruite solo la pagina corrente e le adiacenti. Agli estremi lo scorrimento non fa wrap-around. Con una sola pianta non mostrare indicatore né abilitare lo scorrimento. Con 2–8 piante, mostrare l'indicatore a puntini della Home, promosso in `widgets/common/` con un commit separato di solo spostamento e riusato senza cambiarne l'aspetto; oltre 8, sostituirlo nello stesso punto con "n / m". L'ordine e il raggruppamento vengono da un provider, non da logica nel widget. La freccia in alto a sinistra continua a uscire verso la Home.
4. **Token e verifica:** valori di colore, pixel e rotazione delle tavole vanno mappati sui token esistenti (`PiantalaTheme`, `AppSpacing`, `AppStroke`, `plant_detail_metrics.dart`); se manca un token per un valore richiesto, fermarsi e chiedere prima di implementarlo. Sostituire anche i due `0xFF344E41` e il `0xB33A3E34` della card con token del tema. Nessun test né golden; eseguire solo `flutter analyze` sui file toccati. Aggiornare `AGENT.md` §8.6, `docs/design/art-direction.md` §2.5 e questo file tweaks.

## Fuori ambito
Meteo e posizione, rimozione sfondo foto, enciclopedia, Modifica pianta.

## Test 
Per il Blocco C: nessun test né golden; solo `flutter analyze` sui file Dart toccati. I golden si aggiungono a design stabile.