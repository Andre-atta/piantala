# Piano refactor card "Mia pianta" (009)

**Stato:** completato.

## Approccio

Completare il fronte e aggiungere retro e girata nella card. Provider, repository e azioni di cura restano invariati. Usare componenti carta comuni e mostrare i dati mancanti come non disponibili. `species_curated.json` resta invariato.

## File

- Card: `plant_detail_metrics.dart`, `widgets/plant_card.dart`, `widgets/plant_card_front.dart`, `widgets/plant_card_back.dart`.
- Comune: `presentation/widgets/common/paper_post_it.dart`.
- Lingue: `app_it.arb`, `app_en.arb` e file l10n generati.
- Note: questo piano e `009-my-plant-card-refactor-tweaks.md`.

## Fasi

- [x] **0 — Ricognizione:** requisiti, tavole e regole dei dati disponibili.
- [x] **1 — Fronte:** componenti e azioni esistenti collegati.
- [x] **2 — Retro e girata:** otto voci, stati, attribuzione, nastrino, gesto, Semantics e contatore persistente.
- [x] **3 — Verifica:** `flutter gen-l10n` per gli ARB modificati e `flutter analyze` sui Dart toccati. Nessun test o golden.

## Nota sui dati

Il valore `medium` della cache non distingue il dato reale dal ripiego usato quando manca `minEnvHumid`; la card mostra quindi “non disponibile” per questo valore.
