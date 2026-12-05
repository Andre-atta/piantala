# 009 — Card "Mia pianta" (fronte e retro)

Obiettivo: rifare il dettaglio pianta (oggi `plant_detail_screen.dart`) come card a due facce, con girata animata. Solo UI: logica di annaffiatura/concimazione, provider e repository non cambiano. Riferimenti: `ai_specs/img/010-references/Pianta-3.png` (fronte) e `Pianta-retro-3.png` (retro). Dati e testi del retro: `dati-delle-card.md`, non inventare regole.

## Regole
- Struttura: `screens/plant_detail/` con `plant_detail_metrics.dart` e `widgets/`. Prima di disegnare nastro, spilla, foglio, post-it, ombre, riusa `widgets/common/` (`SketchPaperBorderPainter`, `paintPaperDepth`, `TactilePinDot`, `PaperTape`, `GridPhotoBackdrop`, `WallBackdrop`). Post-it: promuovi `ReminderPostIt` in `common` se lo riusi.
- Solo i file elencati; se ne serve un altro, fermati e chiedi. Spostamenti con `git mv`.
- Tema e token, nessun colore hardcoded; testi IT/EN in ARB; Semantics localizzate; area toccabile 48 px.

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
- Girata per tocco o scorrimento orizzontale, animata, senza pulsante "Gira"; indizio animato la prima volta.
- Retro come `Pianta-retro-3`: card 362 × 700, titolo 46 + nome scientifico in corsivo con la famiglia, griglia a 8 voci (Luce, Acqua, Umidità, Temperatura, Terreno, Concime, Potatura, Tossicità) con le misure della tavola, nastrino segnalibro "vedi in enciclopedia" (apre la specie) e riga di attribuzione OPB. I valori numerici diventano parole secondo `dati-delle-card.md`.

## Fuori ambito
Meteo e posizione, rimozione sfondo foto, enciclopedia, Modifica pianta.

## Test 
nessun golden e nessun widget test di aspetto durante l'iterazione. Solo un test di fumo sulla logica (annaffia e concima chiamano l'azione esistente) e analyze sui file toccati. I golden si aggiungono a design stabile.