# 009 — Piano refactor card "Mia pianta"

**Stato:** piano in attesa di approvazione; implementazione non avviata.

## Approccio

Rifare `plant_detail_screen.dart` come scheda fronte/retro mantenendo invariati provider, repository e comportamento delle azioni di cura. Usare il requisito 009 come fonte per misure e dettagli visivi, questo piano per ordine e confini del lavoro. Niente meteo, geolocalizzazione, rimozione sfondo o modifiche all'enciclopedia.

**Prerequisiti:** non risultano nel repository i riferimenti `ai_specs/img/010-references/Pianta-3.png`, `Pianta-retro-3.png` né `dati-delle-card.md`. Servono prima dell'implementazione: le immagini determinano il layout e i testi del retro non vanno inventati. Se hanno un percorso diverso, individuarle prima di procedere.

## File previsti

**Modificare**
- `lib/presentation/screens/plant_detail/plant_detail_screen.dart`
- `lib/presentation/screens/plant_detail/widgets/watering_action_card.dart`
- `lib/presentation/screens/plant_detail/widgets/fertilizing_action_card.dart`
- `lib/l10n/app_it.arb` e `lib/l10n/app_en.arb`

**Creare**
- `lib/presentation/screens/plant_detail/plant_detail_metrics.dart`
- `lib/presentation/screens/plant_detail/widgets/plant_card.dart` — stato e girata
- `lib/presentation/screens/plant_detail/widgets/plant_card_front.dart`
- `lib/presentation/screens/plant_detail/widgets/plant_card_back.dart`
- `test/widget/plant_detail/plant_detail_screen_test.dart` — fumo delle azioni esistenti

La generazione l10n aggiorna i file generati, senza modificarli a mano. Riutilizzare i painter e gli sfondi comuni già presenti. `ReminderPostIt` dipende dalle metriche e dalla palette Profilo: non riusarlo né spostarlo senza prima verificarne una promozione neutra a `common`; se richiede file ulteriori, fermarsi e chiedere.

## Fasi

- [ ] **0 — Prerequisiti e ricognizione:** ottenere i due riferimenti e `dati-delle-card.md`; verificare token tema, resolver immagini, azioni/provider e regole per i valori mancanti. Nessuna modifica al codice prima dell'approvazione del piano.
- [ ] **1 — Fondamenta e fronte:** aggiungere stringhe IT/EN, metriche e card frontale. Implementare nome, frecce (indietro/modifica), data di acquisizione con fallback `createdAt`, foto o PNG specie, timbri di cura, stato e un solo consiglio generico. Mantenere i callback di annaffiatura/concimazione esistenti; non aggiungere meteo o richiesta di posizione.
- [ ] **2 — Retro e girata (solo dopo approvazione del fronte):** card con gli otto dati e l'attribuzione OPB secondo tavola e `dati-delle-card.md`; tap/swipe, animazione rispettosa di `disableAnimations` e indizio iniziale. Nessun pulsante Gira; azione Semantics localizzata.
- [ ] **3 — Verifica:** test di fumo che le due azioni chiamino la logica esistente; `gen-l10n` se cambiano gli ARB; `flutter analyze` sui file toccati. Niente golden né test widget d'aspetto durante l'iterazione; aggiungerli solo a design stabile.

## Vincoli e criteri di completamento

- Seguire misure, rotazioni, palette e contenuti puntuali del requisito 009 senza duplicarli qui; usare tema/token e `plant_detail_metrics.dart`, testi UI e Semantics in IT/EN, bersagli di almeno 48 dp.
- Non cambiare provider, repository, schema o logica di cura. Usare i dati reali di `PlantEntity`; non derivare né inventare valori botanici o di stato.
- Rispettare la separazione A/B: completare e mostrare il fronte per approvazione prima di iniziare il retro.
- Se un file necessario non è elencato sopra o i riferimenti restano indisponibili, fermarsi e chiedere prima di estendere il perimetro.
