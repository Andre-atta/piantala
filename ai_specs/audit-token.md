# Audit Token, Stringhe e Font — `lib/presentation`

**Scope:** `lib/presentation/**`  
**Esclusioni:** `lib/presentation/screens/plant_detail/**`, `*.g.dart`, `*.freezed.dart` (87 file analizzati).  
**Riferimenti verificati:** `AGENT.md` (§7, §8, §8.7), `docs/design/art-direction.md`, `lib/core/theme/piantala_theme.dart`, `lib/core/theme/app_colors.dart`.

---

## 1. Colori (`Color(0x...)`, `Colors.*`)

Totale occorrenze rilevate: **48** (7 con token identico in `PiantalaTheme`/`AppColors`, 41 senza token raggruppate in 34 valori distinti).

### Con token esistente identico

| file:riga | valore | occorrenze | token esistente identico |
|---|---|---:|---|
| `lib/presentation/screens/add_plant/add_plant_metrics.dart:145` | `Color(0xFFFAF7EF)` | 1 | `PiantalaTheme.cream` |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:51`, `lib/presentation/screens/encyclopedia/species_detail_screen.dart:93` | `Colors.white` (`0xFFFFFFFF`) | 2 | `AppColors.surface`, `AppColors.daySurface` |
| `lib/presentation/screens/profile/profile_palette.dart:8` | `Color(0xFFE8DABB)` | 1 | `PiantalaTheme.paperTan`, `PiantalaTheme.cabinetBack`, `PiantalaTheme.stickWoodAndReserveWall` |
| `lib/presentation/screens/profile/profile_palette.dart:30` | `Color(0xFFC9A678)` | 1 | `PiantalaTheme.floor` |
| `lib/presentation/screens/profile/profile_palette.dart:37` | `Color(0xFFE6DAC0)` | 1 | `PiantalaTheme.meterTrack` |
| `lib/presentation/screens/profile/profile_palette.dart:48` | `Color(0xFFA3B18A)` | 1 | `PiantalaTheme.sage` |

### Senza token (raggruppati per valore)

| file:riga | valore | occorrenze | token esistente identico |
|---|---|---:|---|
| `lib/presentation/screens/add_plant/add_plant_screen.dart:361`, `lib/presentation/screens/encyclopedia/species_detail_screen.dart:72`, `lib/presentation/screens/login/login_screen.dart:48`, `lib/presentation/widgets/opb_contribution_sheet.dart:53`, `lib/presentation/screens/profile/profile_palette.dart:6` | `0x00000000` (`Colors.transparent` ×4, `Color(0x00000000)` ×1) | 5 | nessuno |
| `lib/presentation/widgets/common/paper_component_metrics.dart:135`, `lib/presentation/screens/profile/profile_palette.dart:35` | `Color(0xFF2F1E10)` | 2 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:26`, `lib/presentation/screens/profile/profile_palette.dart:33` | `Color(0xFF5A3A20)` | 2 | nessuno |
| `lib/presentation/widgets/common/paper_component_metrics.dart:136`, `lib/presentation/screens/profile/profile_palette.dart:14` | `Color(0xFF8C8C86)` | 2 | nessuno |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:54` | `Colors.black54` (`0x8A000000`) | 1 | nessuno |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:73` | `Colors.black87` (`0xDD000000`) | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:39` | `Color(0x59FFFFFF)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:28` | `Color(0xFF4A3A28)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:12` | `Color(0xFF5A4126)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:15` | `Color(0xFF5E5E58)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:46` | `Color(0xFF6E5A32)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:25` | `Color(0xFF76502D)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:32` | `Color(0xFF7A5A34)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:23` | `Color(0xFF7E5632)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:24` | `Color(0xFF8F643C)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:49` | `Color(0xFF8FA27A)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:22` | `Color(0xFF94673F)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:47` | `Color(0xFFA8925F)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:38` | `Color(0xFFA89268)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:21` | `Color(0xFFA97B4D)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:45` | `Color(0xFFA9843F)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:13` | `Color(0xFFA98B5E)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:19` | `Color(0xFFB58655)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:10` | `Color(0xFFB8A57E)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:41` | `Color(0xFFBFDDA2)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:20` | `Color(0xFFC39765)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:16` | `Color(0xFFC9C9C2)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:18` | `Color(0xFFCDA06C)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:40` | `Color(0xFFD8EEC0)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:42` | `Color(0xFFD9B95C)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:31` | `Color(0xFFE2C79B)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:44` | `Color(0xFFE9D9A8)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:27` | `Color(0xFFF0D2A4)` | 1 | nessuno |
| `lib/presentation/screens/profile/profile_palette.dart:9` | `Color(0xFFF3E9D0)` | 1 | nessuno |

---

## 2. Stringhe visibili all'utente scritte nei widget (`Text('...')`, `tooltip:`, `semanticsLabel:` e testi UI fissi)

Nessuna occorrenza di `tooltip:` o `semanticsLabel:` con testo fisso trovata nello scope.  
Le seguenti occorrenze riguardano `Text(...)`, `TextSpan(...)`, `hintText:` / `labelText:` e stringhe UI fisse mostrate nei widget (escluse chiavi tecniche `ValueKey`, route, chiavi JSON/mappa e `assert`/`debugPrint`):

| file:riga | valore | occorrenze |
|---|---|---:|
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:41` | `'Enciclopedia'` (fallback `l10n?.encyclopediaTitle`) | 1 |
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:59` | `'Cerca per nome comune o scientifico...'` (fallback `hintText`) | 1 |
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:86` | `'Errore: $err'` (fallback `l10n?.encyclopediaError`) | 1 |
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:95` | `'Nessuna specie trovata.'` (fallback `l10n?.encyclopediaNoResults`) | 1 |
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:115` | `'Esplora migliaia di piante'` (fallback `l10n?.encyclopediaEmptyTitle`) | 1 |
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:121` | `'Cerca una specie per visualizzarne i dettagli'` (fallback `l10n?.encyclopediaEmptySubtitle`) | 1 |
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:139` | `'Sconosciuto'` (fallback `l10n?.commonUnknown`) | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:20` | `'Errore: $err'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:24` | `'Sconosciuto'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:27` | `'7'` (default `wateringFrequencyDays`) | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:103` | `'Informazioni Scientifiche'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:105` | `'Nome Comune'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:106` | `'Nome Scientifico'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:108` | `'Famiglia'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:110` | `'Origine'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:113` | `'Cura e Mantenimento'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:115` | `'💧 Innaffiatura'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:116` | `'$wateringFreq giorni\n$wateringDesc'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:117` | `'☀️ Luce'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:118` | `'💦 Umidità'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:122` | `'🌡️ Temperatura'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:123-124` | `'${details['temperatureMin']}°C – ${details['temperatureMax']}°C'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:127` | `'🌱 Terriccio'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:129` | `'🧪 Concimazione'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:133` | `'✂️ Potatura'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:137` | `'Descrizione'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:143` | `'Curiosità'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:150` | `'💡 '` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:227` | `'Luce diretta ($luxMin–$luxMax lux)'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:228` | `'Luce indiretta intensa ($luxMin–$luxMax lux)'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:229` | `"Mezz'ombra ($luxMin–$luxMax lux)"` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:230` | `'Luce indiretta ($luxMin–$luxMax lux)'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:233` | `'Luce diretta'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:234` | `'Luce indiretta intensa'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:235` | `"Poca luce / mezz'ombra"` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:236` | `'Luce indiretta'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:241` | `'Alta (>60%) – nebulizzare regolarmente'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:242` | `'Bassa (<40%) – tollera aria secca'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:243` | `'Media (40–60%)'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:247` | `'Innaffia quando il terriccio è asciutto.'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:249` | `'Preferisce terriccio sempre umido; evitare ristagni.'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:252` | `"Lascia asciugare bene il terriccio tra un'innaffiatura e l'altra."` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:254-255` | `'Innaffia quando il terriccio è parzialmente asciutto (umidità ideale $moistMin–$moistMax%).'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:205` | `'Proponi una correzione'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:206` | `'Condividi con la community'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:221-222` | `"I dati verranno aggiunti al profilo OpenPlantBook condiviso dell'app e saranno visibili agli altri utenti nelle ricerche. "` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:225` | `'Termini di utilizzo OpenPlantBook ↗'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:247` | `'Nome scientifico *'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:248` | `'Es. Monstera deliciosa'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:261` | `'Nome comune'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:269` | `'Categoria'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:270` | `'Es. Aroid'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:281` | `'Origine geografica'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:282` | `'Es. Central America'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:289` | `'Dati ambientali'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:294` | `"Compila almeno 3 campi numerici per abilitare l'invio."` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:302` | `'Temperatura (°C)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:303` | `'Umidità ambiente (%)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:305` | `'Umidità substrato (%)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:307` | `'Luce (lux)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:309` | `'Luce (mmol/m²/gg)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:312` | `'EC (µS/cm)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:317-318` | `'${validation.filledNumericFieldCount} campo/i numerici valorizzati${validation.filledNumericFieldCount >= 3 ? ' ✓' : ' (minimo 3)'}'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:329` | `'Istruzioni di cura (opzionale)'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:335` | `'Esposizione solare'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:337` | `'Irrigazione'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:341` | `'Concimazione'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:344` | `'Potatura'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:348` | `'Substrato'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:359` | `'Salta'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:376` | `'Invia correzione'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:377` | `'Condividi dati'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:413` | `'Dati accodati per la condivisione. Verranno inviati in background.'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:423` | `'Errore: $e'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:478` | `'Min'` | 1 |
| `lib/presentation/widgets/opb_contribution_sheet.dart:492` | `'Max'` | 1 |
| `lib/presentation/screens/profile/widgets/profile_dialogs.dart:147` | `':'` | 1 |
| `lib/presentation/screens/profile/widgets/profile_dialogs.dart:480` | `'· $status'` | 1 |
| `lib/presentation/screens/profile/widgets/version_hanging_tag.dart:66` | `'$version 🌿'` | 1 |
| `lib/presentation/screens/profile/widgets/world_map_painter.dart:274` | `'N'` (`TextSpan`) | 1 |
| `lib/presentation/screens/rooms/widgets/compass_scanner_dialog.dart:176` | `'--'` | 1 |
| `lib/presentation/screens/add_plant/widgets/place_step.dart:97` | `'+ ${l10n.roomDialogNewTitle}'` (prefisso `'+ '`) | 1 |

*(Nota fattuale fuori tabella widget: in `lib/presentation/providers/opb_contribution_providers.dart:99-149` sono presenti 9 messaggi di validazione in italiano mostrati da `OpbContributionSheet`, e in `lib/presentation/providers/notification_providers.dart:95` `'La tua pianta'` e `lib/presentation/providers/scheduling_providers.dart:67` `'Pianta'` come fallback dei nomi pianta.)*

---

## 3. `fontFamily` diretti

Totale occorrenze rilevate: **2**.

| file:riga | valore | occorrenze |
|---|---|---:|
| `lib/presentation/screens/encyclopedia/encyclopedia_screen.dart:43` | `fontFamily: 'DMSerifDisplay'` | 1 |
| `lib/presentation/screens/encyclopedia/species_detail_screen.dart:49` | `fontFamily: 'DMSerifDisplay'` | 1 |

---

## 4. Audit esteso — `lib/data` e `lib/core` (stringhe visibili all'utente)

**Scope:** `lib/data/**`, `lib/core/**` (esclusi `*.g.dart` e `*.freezed.dart`; 31 file analizzati).  
**Riferimento ARB verificato:** `lib/l10n/app_it.arb`, `lib/l10n/app_en.arb`.

### 4.1 `lib/data`

| file:riga | testo | dove arriva all'utente | chiave ARB equivalente |
|---|---|---|---|
| `lib/data/services/notification_service.dart:58`, `:183` | `'Piante urgenti'` | Nome canale notifiche Android (`NotifChannel.urgent`, impostazioni notifiche di sistema) | nessuna |
| `lib/data/services/notification_service.dart:59`, `:184` | `'Notifiche per piante da innaffiare'` | Descrizione canale notifiche Android (`NotifChannel.urgent`, impostazioni notifiche di sistema) | nessuna |
| `lib/data/services/notification_service.dart:66`, `:148` | `'Promemoria giornaliero'` | Nome canale notifiche Android (`NotifChannel.dailyReminder`, impostazioni notifiche di sistema) | nessuna |
| `lib/data/services/notification_service.dart:67`, `:149` | `'Promemoria per le piante da innaffiare'` | Descrizione canale notifiche Android (`NotifChannel.dailyReminder`, impostazioni notifiche di sistema) | nessuna |
| `lib/data/services/notification_service.dart:171` | `'È ora di controllare l’acqua di ${info.plantName}.'` | Corpo notifica locale urgente (idrocoltura) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:172` | `'${info.plantName} ha bisogno di acqua.'` | Corpo notifica locale urgente (in terra) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:176` | `'Controlla l’acqua'` | Titolo notifica locale urgente (idrocoltura) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:177` | `'🌵 ${info.plantName} ha sete!'` | Titolo notifica locale urgente (in terra) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:216` | `'🌿 Momento di innaffiare!'` | Titolo promemoria giornaliero (solo acqua) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:218` | `'1 pianta ha bisogno di acqua oggi.'` | Corpo promemoria giornaliero (1 pianta da annaffiare) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:219` | `'$water piante hanno bisogno di acqua oggi.'` | Corpo promemoria giornaliero (più piante da annaffiare) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:224` | `'🌱 Momento di concimare!'` | Titolo promemoria giornaliero (solo concime) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:226` | `'1 pianta ha bisogno di concime.'` | Corpo promemoria giornaliero (1 pianta da concimare) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:227` | `'$fertilize piante hanno bisogno di concime.'` | Corpo promemoria giornaliero (più piante da concimare) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:231` | `'1 pianta da innaffiare'` / `'$water piante da innaffiare'` | Frammento corpo promemoria giornaliero misto (acqua + concime) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:233` | `'🌿 Momento di curare le piante'` | Titolo promemoria giornaliero misto (acqua + concime) nella tendina notifiche OS | nessuna |
| `lib/data/services/notification_service.dart:234` | `'$waterText e $fertilize da concimare.'` | Corpo promemoria giornaliero misto (acqua + concime) nella tendina notifiche OS | nessuna |
| `lib/data/repositories/auth_repository_impl.dart:293` | `'Per motivi di sicurezza, accedi nuovamente prima di eliminare il profilo.'` | `DeleteAccountException` → `SnackBar` in `profile_screen.dart:143-147` | nessuna |
| `lib/data/repositories/auth_repository_impl.dart:298`, `:304` | `"Impossibile eliminare l'account. Riprova più tardi."` | `DeleteAccountException` → `SnackBar` in `profile_screen.dart:143-147` (fallback su `e.message` o `catch (_)`) | nessuna |
| `lib/data/repositories/opb_contribution_repository.dart:167` | `'Dati non validi.'` | `OpbContributionResult.validationError` (usato da `SyncService._processOpbOperation`; oggi loggato con `debugPrint` in `sync_service.dart:520`) | nessuna |
| `lib/data/repositories/opb_contribution_repository.dart:172` | `'Risposta inattesa dal server.'` | `OpbContributionResult.error` (usato da `SyncService._processOpbOperation`; oggi loggato con `debugPrint` in `sync_service.dart:527`) | nessuna |
| `lib/data/repositories/plant_repository_impl.dart:73` | `"Errore durante l'aggiunta della pianta: $error"` | `LocalDatabaseException` → catturata in `add_plant_screen.dart:287` e mostrata in `photo_step.dart:143` dentro `addPlantSaveError` | nessuna chiave dedicata (l'UI wrappa con `addPlantSaveError`) |
| `lib/data/repositories/plant_repository_impl.dart:113` | `"Errore durante l'aggiornamento della pianta: $error"` | `LocalDatabaseException` propagata da `updatePlant` (`edit_plant_dialog`, `watering_action_card`, `fertilizing_action_card`, `delete_room_usecase`) | nessuna |
| `lib/data/repositories/plant_repository_impl.dart:162` | `'Operazione non autorizzata per l’utente corrente.'` | `LocalDatabaseException` da `_assertOwner` in `addPlant` / `updatePlant` (include `add_plant_screen.dart:287`) | nessuna |
| `lib/data/repositories/room_repository_impl.dart:49` | `'Errore durante la lettura delle stanze: $e'` | `LocalDatabaseException` sullo stream `watchRooms` → `roomsProvider` → `place_step.dart:82` (`addPlantRoomLoadingError`) / `rooms_screen.dart` | nessuna chiave dedicata (l'UI wrappa con `addPlantRoomLoadingError`) |
| `lib/data/repositories/room_repository_impl.dart:78` | `"Errore durante l'aggiunta della stanza: $e"` | `LocalDatabaseException` in `addRoom` → `add_plant_screen.dart:520` / `place_step.dart:90` (`addPlantRoomCreateError`) e `room_dialog.dart:71` | nessuna chiave dedicata (l'UI wrappa con `addPlantRoomCreateError`) |
| `lib/data/repositories/room_repository_impl.dart:122` | `"Errore durante l'aggiornamento della stanza: $e"` | `LocalDatabaseException` in `updateRoom` → `room_dialog.dart:73` | nessuna |
| `lib/data/repositories/room_repository_impl.dart:161` | `"Errore durante l'eliminazione della stanza: $e"` | `LocalDatabaseException` in `deleteRoom` → `rooms_screen.dart:182` (`deleteRoomUseCaseProvider`) | nessuna |
| `lib/data/repositories/room_repository_impl.dart:169` | `'Operazione non autorizzata per l’utente corrente.'` | `LocalDatabaseException` da `_assertOwner` in `addRoom` / `updateRoom` | nessuna |
| `lib/data/repositories/species_repository_impl.dart:76` | `'Sconosciuto'` | Confronto di invalidità cache su `commonName` in `getSpeciesDetails` (consumato da `species_detail_screen.dart` e `species_search_providers.dart`) | `commonUnknown` |

### 4.2 `lib/core`

| file:riga | testo | dove arriva all'utente | chiave ARB equivalente |
|---|---|---|---|
| `lib/core/errors/app_exception.dart:16-17` | `'Nessuna connessione disponibile. I dati saranno sincronizzati al ritorno online.'` | `NetworkUnavailableException.message` (attualmente non istanziata nei repository/UI) | `errNetworkUnavailable` |
| `lib/core/errors/app_exception.dart:46` | `'Utente non trovato. Prova a effettuare nuovamente il login.'` | `UserNotFoundException.message` (attualmente non istanziata nei repository/UI) | nessuna |
| `lib/core/errors/app_exception.dart:58-59` | `'Permesso $permission negato. Abilitalo nelle impostazioni del dispositivo.'` | `PermissionDeniedException.message` (attualmente non istanziata nei repository/UI) | nessuna |
| `lib/core/theme/temporal_theme.dart:18` | `'Buonanotte'` | `TemporalPeriodX.greeting` (oggi non letta nei widget; `home_header.dart` usa `AppLocalizations`) | `greetingNight` |
| `lib/core/theme/temporal_theme.dart:19` | `'Buongiorno'` | `TemporalPeriodX.greeting` (oggi non letta nei widget) | `greetingDawn` |
| `lib/core/theme/temporal_theme.dart:20` | `'Ciao'` | `TemporalPeriodX.greeting` (oggi non letta nei widget) | `greetingDay` |
| `lib/core/theme/temporal_theme.dart:21` | `'Buon pomeriggio'` | `TemporalPeriodX.greeting` (oggi non letta nei widget) | `greetingDusk` |
| `lib/core/theme/temporal_theme.dart:22` | `'Buonasera'` | `TemporalPeriodX.greeting` (oggi non letta nei widget) | `greetingEvening` |
| `lib/core/theme/temporal_theme.dart:26-30` | `'🌙'`, `'🌅'`, `'☀️'`, `'🌇'`, `'🌆'` | `TemporalPeriodX.icon` (oggi non letta nei widget) | nessuna |
| `lib/core/constants/app_strings.dart:75` (def. `AppAuthStrings.errInvalidCredential` → usata in `auth_repository_impl.dart:75`) | `'Email o password non validi.'` | `AuthException.message` (`login_screen.dart` legge `error.failure` e mappa su ARB) | `authErrorInvalidCredential` |
| `lib/core/constants/app_strings.dart:85` (`AppAuthStrings.errInvalidEmail` → `auth_repository_impl.dart:80`) | `'Inserisci un indirizzo email valido.'` | `AuthException.message` (`login_screen.dart` legge `error.failure`) | `authErrorInvalidEmail` |
| `lib/core/constants/app_strings.dart:86-87` (`AppAuthStrings.errWeakPassword` → `auth_repository_impl.dart:85`) | `'Scegli una password più sicura, di almeno 6 caratteri.'` | `AuthException.message` (`login_screen.dart` legge `error.failure`) | `authErrorWeakPassword` (testo simile: `"Scegli una password di almeno 6 caratteri."`) |
| `lib/core/constants/app_strings.dart:88-89` (`AppAuthStrings.errEmailInUse` → `auth_repository_impl.dart:90`) | `'Non è possibile completare la registrazione con questi dati.'` | `AuthException.message` (`login_screen.dart` legge `error.failure`) | `authErrorEmailAlreadyInUse` (testo diverso: `"Email già in uso."`) |
| `lib/core/constants/app_strings.dart:90-91` (`AppAuthStrings.errUserDisabled` → `auth_repository_impl.dart:94`, `:244`) | `'Non è possibile accedere con questo account.'` | `AuthException.message` (senza `AuthFailure` dedicato → `login_screen.dart` mostra `authErrorGeneric`) | nessuna (l'UI usa `authErrorGeneric`) |
| `lib/core/constants/app_strings.dart:92` (`AppAuthStrings.errTooManyRequests` → `auth_repository_impl.dart:97`, `:246`) | `'Troppi tentativi. Riprova più tardi.'` | `AuthException.message` (`login_screen.dart` legge `error.failure`) | `authErrorTooManyRequests` |
| `lib/core/constants/app_strings.dart:93-94`, `:105-106` (`AppAuthStrings.errNetworkFailed`, `errGoogleSignInNetwork` → `auth_repository_impl.dart:102`, `:242`) | `'Connessione assente o instabile. Riprova.'` | `AuthException.message` (`login_screen.dart` legge `error.failure`) | `authErrorNetwork` |
| `lib/core/constants/app_strings.dart:95-98` (`AppAuthStrings.errEmailProviderDisabledReg`, `errEmailProviderDisabledLogin` → `auth_repository_impl.dart:108-109`) | `'La registrazione con email non è attualmente disponibile.'` / `"L'accesso con email non è attualmente disponibile."` | `AuthException.message` (senza `AuthFailure` dedicato → `login_screen.dart` mostra `authErrorGeneric`) | nessuna (l'UI usa `authErrorGeneric`) |
| `lib/core/constants/app_strings.dart:99-104`, `:107-108` (`errRegistrationFallback`, `errLoginFallback`, `errGoogleSignIn`, `errAuthFallback` → `auth_repository_impl.dart:114-115`, `:128`, `:141`, `:143`, `:248`) | `'Registrazione non disponibile...'` / `'Accesso non disponibile...'` / `'Accesso con Google non disponibile...'` / `'Autenticazione non disponibile...'` | `AuthException.message` (`login_screen.dart` mappa `AuthFailure.generic` o `null` su `authErrorGeneric`) | `authErrorGeneric` (fallback equivalente) |
| `lib/core/constants/app_strings.dart:109` (`AppAuthStrings.errLogout` → `auth_repository_impl.dart:232`, `:235`) | `'Logout non disponibile. Riprova più tardi.'` | `AuthException.message` in `signOut()` | nessuna |
| `lib/core/constants/app_strings.dart:110-113` (`errEmailRequired`, `errAllFieldsRequired`, `errEmailRequiredForReset` → `auth_repository_impl.dart:154`, `:179`, `:204`, `:256`) | `'Inserisci email e password.'` / `'Inserisci nome, email e password.'` / `'Inserisci un indirizzo email valido.'` | `AuthException.message` (`profile_screen.dart:93` chiama `updateDisplayName`; `login_screen.dart` legge `error.failure`) | `authErrorInvalidEmail` (solo per `errEmailRequiredForReset`); nessuna per le altre |
| `lib/core/constants/app_strings.dart:80-81` (`AppAuthStrings.resetEmailSent` → `auth_repository_impl.dart:212`) | `"Se l'indirizzo è associato a un account, riceverai le istruzioni."` | `AuthException.message` (`login_screen.dart` legge `AuthFailure.resetEmailSent`) | `authResetEmailSent` |
| `lib/core/constants/app_strings.dart:17-452` (classi residue `AppGreetingStrings`, `AppHomeStrings`, `AppPlantStrings`, `AppRoomsStrings`, `AppEncyclopediaStrings`, `AppNavStrings`, `AppErrorsStrings`, `AppCommonStrings` e restanti costanti di `AppAuthStrings`) | Vari testi UI in italiano | Non referenziate in `lib/` (file legacy pre-ARB) | coperte in larga parte dalle chiavi `home*`, `greeting*`, `rooms*`, `encyclopedia*`, `addPlant*`, `nav*`, `err*`, `common*`, `auth*` in `app_it.arb` |
