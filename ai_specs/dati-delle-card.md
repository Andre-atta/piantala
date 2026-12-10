# Dati della card "Mia pianta" (009)

Regole per i testi e i valori del **retro** (e dei consigli del fronte). Fonte di layout: `ai_specs/img/009-references/Pianta-retro-3.png`. Non inventare regole né valori botanici: se un dato manca, si mostra lo stato "non disponibile" (§10).

Fonti dei dati, in ordine: (1) cache specie (`species_cache_collection`, valori OpenPlantBook), (2) `assets/data/species_curated.json` (testi e tossicità rivisti a mano), (3) nulla. Mai valori di ripiego inventati, salvo dove indicato.

## 1. Struttura del retro
Card 362 × 700, titolo = nome della specie (nome comune localizzato, altrimenti scientifico), sotto il solo `scientificName` in regular. Non mostrare varietà né famiglia. Etichetta "scheda di cura" sopra il titolo. Otto voci numerate 01–08 in ordine fisso: Luce, Acqua, Umidità, Temperatura, Terreno, Concime, Potatura, Tossicità. Riga finale di attribuzione (§11) e nastrino "vedi in enciclopedia" (apre la specie).

## 2. 01 Luce
Dati: `lightLuxMin`, `lightLuxMax` (lux).
- Parola da `lightLuxMin`: < 1.000 → **Anche poca**; 1.000–2.999 → **Luce media**; 3.000–9.999 → **Molta luce**; ≥ 10.000 → **Sole diretto**.
- Sotto la parola: `min–max lux` con separatore delle migliaia (es. `500–12.000 lux`).
- Barra: scala 0–20.000 lux; segmento verde da min a max, con due tacche (se max > 20.000 il segmento si ferma al bordo).
- Se manca uno dei due valori: nessuna barra e nessun intervallo; mostra solo la parola se `lightLuxMin` c'è, altrimenti stato "non disponibile".

## 3. 02 Acqua
Dato: `soilMoistMin` (% di umidità del terreno).
- < 15 → **Poca** (1 goccia piena su 3), 15–30 → **Moderata** (2 gocce), > 30 → **Abbondante** (3 gocce); le gocce restanti sono tratteggiate.
- Frase sotto: Poca "lascia asciugare bene il terriccio tra due annaffiature"; Moderata "lascia asciugare la superficie tra due annaffiature"; Abbondante "tieni il terriccio sempre leggermente umido".
- Coltura in acqua (idrocoltura): invece della scala, la frase "In acqua: cambiala quando si intorbidisce."
- Dato mancante: "non disponibile" (§10). Le soglie sono le stesse di `SchedulingEngine.soilBaseFreqFromMoisture`: non cambiarle qui.
- Questa voce descrive la specie; non cambia le scadenze della pianta.

## 4. 03 Umidità
Dato: `minEnvHumid` (%), già mappato in `humidityRequirement`.
- ≥ 60 → **Alta**; ≤ 30 → **Bassa**; altrimenti **Media**.
- Barra divisa in tre parti uguali, evidenziata la parte corrispondente.
- Frase: Bassa "va bene anche in aria secca"; Media "in casa va bene"; Alta "ama aria umida: vaporizza o avvicina altre piante".
- Dato mancante: non mostrare la barra, usare "non disponibile". Non usare il ripiego "medium" del repository per riempire la card.

## 5. 04 Temperatura
Dati: `temperatureMin`, `temperatureMax` (°C).
- Testo: `min–max °C` (es. `10–32 °C`), sotto: "minima e massima".
- Barra: scala 0–40 °C, segmento terracotta con due cerchietti agli estremi.
- Manca uno dei due: "non disponibile".

## 6. 05 Terreno / 06 Concime / 07 Potatura
Testi, non numeri. Fonte: `careSoil`, `careFertilization` (OPB) solo se presenti **e** in italiano nel file curato; altrimenti campo `soilIt`/`fertilizingIt`/`pruningIt` del curato (da aggiungere a `species_curated.json` in un lavoro a parte). Potatura non esiste in OPB: finché non c'è nel curato è sempre "non disponibile".
- Nessuna traduzione automatica a runtime e nessun testo generico per riempire.

## 7. 08 Tossicità
Fonte: `toxicity.pets` / `toxicity.humans` / `toxicity.source` del curato (oggi `null` per tutte le specie).
- `pets` = true → "Tossica per cani e gatti se masticata."; `humans` = true → riga aggiunta "Anche per le persone se ingerita."; false/false → "Non risulta tossica per animali domestici e persone."
- Riga di cautela sempre sotto quando c'è un dato: "Verifica con il veterinario in caso di dubbio."
- Se `toxicity` è null o senza fonte: "non disponibile" (§10). Non dedurre mai la tossicità da famiglia o altro.

## 8. Titolo e nome scientifico
Titolo: nome comune nella lingua dell'app (`commonName.it`/`en`), altrimenti nome scientifico; usare lo stile `h1` del tema a 32/50. Sotto mostrare solo `scientificName`, in regular: nessuna varietà o famiglia.

## 9. Nastrino "vedi in enciclopedia"
Apre la scheda della specie. Se la pianta non ha una specie associata, il nastrino non si mostra.

## 10. Stato "non disponibile"
Riquadro con bordo tratteggiato (1 px, inchiostro al 55%), testo 12,5/17 `#3A3E34`: "Dato non disponibile per questa specie." Niente barra, niente icona di errore.

## 11. Attribuzione
Una riga 11/16 `#3A3E34`: "Dati numerici: OpenPlantBook. Testi: Piantala. Non cambiano le scadenze di {nome}." Se la specie non è presente in OPB (solo curato) togli "Dati numerici: OpenPlantBook." La licenza OPB è ancora in attesa: il testo può cambiare.

## 12. Consigli di oggi (fronte)
Fino a due righe, in questo blocco **una sola**, senza meteo né posizione:
- Terriccio: "Controlla il terriccio con un dito prima di annaffiare."
- Coltura in acqua: "Controlla l'acqua: cambiala se è torbida."
Quando arriverà il meteo (feature futura) si aggiungono, in questo ordine, e solo con dati e permesso reali: cielo coperto → "Oggi è nuvoloso: arriva poca luce, tieni {nome} vicino alla finestra."; temperatura esterna sotto `temperatureMin` della specie → "Fuori fa freddo ({n} °C): sotto i {min} °C la specie soffre, lontano dai vetri." Senza permesso o senza dato: resta il consiglio generico.

## 13. Lingue
Tutti i testi in ARB IT/EN. Le parole delle voci (Anche poca, Moderata, ecc.) sono chiavi ARB; i dati botanici di OPB sono numeri e non si traducono.
