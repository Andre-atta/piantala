# 009 — Piano refactor card "Mia pianta"

**Stato:** Fase 0 completata; Fase 1 approvata e in corso.

## Approccio

Rifare `plant_detail_screen.dart` come scheda fronte/retro mantenendo invariati provider, repository e comportamento delle azioni di cura. Usare il requisito 009 come fonte per misure e dettagli visivi, questo piano per ordine e confini del lavoro. Niente meteo, geolocalizzazione, rimozione sfondo o modifiche all'enciclopedia.

**Prerequisiti:** riferimenti verificati in `ai_specs/img/009-references/`: `Pianta-3.png`, `Pianta-retro-3.png`. La card è **009**; la fotocamera guidata è **010**. `dati-delle-card.md` non serve al fronte. Il retro resta bloccato fino al relativo dato e approvazione.

## File previsti

**Modificare**
- `lib/presentation/screens/plant_detail/plant_detail_screen.dart`
- `lib/presentation/screens/plant_detail/widgets/watering_action_card.dart`
- `lib/presentation/screens/plant_detail/widgets/fertilizing_action_card.dart`
- `lib/l10n/app_it.arb` e `lib/l10n/app_en.arb`
- `lib/presentation/widgets/common/paper_post_it.dart`

**Creare**
- `lib/presentation/screens/plant_detail/plant_detail_metrics.dart`
- `lib/presentation/screens/plant_detail/widgets/plant_card.dart` — stato e girata
- `lib/presentation/screens/plant_detail/widgets/plant_card_front.dart`
- `lib/presentation/screens/plant_detail/widgets/plant_card_back.dart`
- `test/widget/plant_detail/plant_detail_screen_test.dart` — fumo delle azioni esistenti

La generazione l10n aggiorna i file generati, senza modificarli a mano. Riutilizzare i painter e gli sfondi comuni già presenti. Creare `PaperPostIt` neutro in `widgets/common/`; non riusare `ReminderPostIt`.

## Fasi

- [x] **0 — Prerequisiti e ricognizione:** riferimenti 009 verificati; dati retro non necessari per il fronte.
- [x] **1 — Fondamenta e fronte:** aggiunte stringhe IT/EN, metriche, `PaperPostIt`, card frontale e callback esistenti. Il consiglio generico usa provvisoriamente l'ARB `Controlla il terriccio con un dito prima di annaffiare.`
- [ ] **2 — Retro e girata (solo dopo approvazione del fronte):** card con gli otto dati e l'attribuzione OPB secondo tavola e `dati-delle-card.md`; tap/swipe, animazione rispettosa di `disableAnimations` e indizio iniziale. Nessun pulsante Gira; azione Semantics localizzata.
- [ ] **3 — Verifica:** test di fumo che le due azioni chiamino la logica esistente; `gen-l10n` se cambiano gli ARB; `flutter analyze` sui file toccati. Niente golden né test widget d'aspetto durante l'iterazione; aggiungerli solo a design stabile.

## Vincoli e criteri di completamento

- Seguire misure, rotazioni, palette e contenuti puntuali del requisito 009 senza duplicarli qui; usare tema/token e `plant_detail_metrics.dart`, testi UI e Semantics in IT/EN, bersagli di almeno 48 dp.
- Non cambiare provider, repository, schema o logica di cura. Usare i dati reali di `PlantEntity`; non derivare né inventare valori botanici o di stato.
- Rispettare la separazione A/B: completare e mostrare il fronte per approvazione prima di iniziare il retro.
- Se un file necessario non è elencato sopra o i riferimenti restano indisponibili, fermarsi e chiedere prima di estendere il perimetro.
