# 008 — Refactor UI "Aggiungi pianta"

## Obiettivo
Portare il flusso di aggiunta pianta dal Material standard al linguaggio carta di Piantala, secondo le tavole del canvas di design (board `Aggiungi-*`). Solo interfaccia: la logica non cambia.

## Fuori ambito
- Provider, repository, schema Isar/Firestore, sync offline, Cloud Functions.
- Fotocamera guidata con sagoma, schermata di spiegazione del permesso, permesso negato/negato per sempre, ritaglio (follow-up, vedi sotto).

## Requisiti
1. Tre passi: Specie, Posto, Foto. Stepper a cerchi uniti da linea tratteggiata (fatto = spuntato, corrente = terracotta).
2. Specie: ricerca OPB con risultati, inserimento manuale, nome personalizzato opzionale. Stati di caricamento, vuoto ed errore.
3. Posto: scelta stanza (con creazione rapida se non ce ne sono) e metodo di coltivazione (in terra / idrocoltura). Il metodo si sposta qui dal passo Specie.
4. Foto: anteprima su griglia identica a quella dell'enciclopedia (celle 19,2 x 19,3 px, linee rgba(41,45,37,.45), bordo 1 px #292D25). Galleria e Scatta sono `IconPillButton` (icona 20 px + etichetta maiuscola), mai cartellini.
5. Il cartellino è riservato a Indietro e Avanti/Salva pianta. Nessun altro bottone in pagina.
6. Errori: dialog carta o nota inline, niente `SnackBar`.
7. Nessun overflow con la tastiera aperta; target minimo 48 px; `Semantics` con le etichette delle tavole.
8. Testi in IT e EN (`app_it.arb`, `app_en.arb`).

## Riferimenti
- Immagini di design da seguire: `ai_specs/img/008-references/` (vedi elenco in fondo).
- Design: canvas Piantala, board con prefisso `008-Aggiungi-pianta` (stessi nomi delle immagini), più `Componenti — Bottoni`.
- Codice attuale: `lib/presentation/screens/add_plant/add_plant_screen.dart`.
- Widget carta: `lib/presentation/widgets/common/` (`paper_action_button`, `paper_text_field`, `paper_text_link`, `torn_paper_sheet`, `hanging_tag`, `paper_dialog*`).
- Docs: `docs/ARCHITECTURE.md`, `docs/TEST.md`.

## Follow-up (feature separata)
Fotocamera guidata: pacchetto `camera`, sagoma vaso e pianta con linea di base, spiegazione del permesso, permesso negato e negato per sempre (apri impostazioni), ritaglio, compressione.

## Criteri di accettazione
- `fvm flutter analyze` senza avvisi.
- `fvm flutter test` verde; golden aggiornati solo per le schermate toccate.
- Casi manuali in `docs/TEST.md` eseguiti sul telefono.
- Nessuna modifica a provider, repository, schema, `pubspec.yaml`.

## Immagini di riferimento (`ai_specs/img/008-references/`)
I nomi delle immagini coincidono con i titoli delle board nel canvas di design Piantala.

| File | Cosa mostra |
|------|-------------|
| `008-Aggiungi-pianta.png` | passo Specie, ricerca vuota |
| `008-Aggiungi-pianta-ricerca-specie.png` | risultati della ricerca, come ritagli di carta |
| `008-Aggiungi-pianta-assegna-stanza.png` | passo Posto: scelta della stanza e metodo di coltivazione (in terra / idrocoltura) |
| `008-Aggiungi-pianta-foto.png` | passo Foto: anteprima su griglia, pill Galleria e Scatta |
| `008-Aggiungi-pianta-fotocamera-guidata.png` | fotocamera guidata: solo per il follow-up, NON implementare ora |

Le immagini sono la fonte di verità per proporzioni, spaziature, inclinazioni e ombre. Se un testo dei requisiti e un'immagine divergono, vale l'immagine; segnala la differenza nei tweaks.