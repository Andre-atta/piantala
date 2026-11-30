#!/usr/bin/env python3
"""Controlla species_curated.json. Uso: python validate_species.py [file.json]"""
import json, sys

FILE = sys.argv[1] if len(sys.argv) > 1 else "species_curated.json"
LANGS = ("it", "en")
REQUIRED = ["pid", "scientificName", "family", "commonName", "origin",
            "description", "funFacts", "propagation", "toxicity"]
FORBIDDEN = {"temperatureMin", "temperatureMax", "humidityMin", "humidityMax",
             "lightLuxMin", "lightLuxMax", "soilMoistMin", "soilMoistMax",
             "wateringFrequencyDays", "imageUrl"}  # i numeri arrivano da OpenPlantBook
EASE = {None, "easy", "medium", "demanding"}
errors, warnings = [], []

def err(pid, msg): errors.append(f"{pid}: {msg}")

with open(FILE, encoding="utf-8") as f:
    data = json.load(f)

seen = set()
for i, s in enumerate(data):
    pid = s.get("pid") or f"#{i}"
    for k in REQUIRED:
        if k not in s: err(pid, f"manca «{k}»")
    for k in FORBIDDEN & s.keys():
        err(pid, f"«{k}» non va nel file curato (i numeri sono di OpenPlantBook)")
    if pid in seen: err(pid, "pid duplicato")
    seen.add(pid)
    if pid != pid.lower() or pid != pid.strip(): err(pid, "il pid dev'essere minuscolo e senza spazi ai bordi (come in OpenPlantBook)")
    for k in ("commonName", "origin", "description", "propagation"):
        v = s.get(k, {})
        for l in LANGS:
            if not isinstance(v, dict) or not str(v.get(l, "")).strip(): err(pid, f"{k}.{l} vuoto o mancante")
    d = s.get("description", {})
    for l in LANGS:
        n = len(str(d.get(l, "")))
        if n and not 120 <= n <= 520: warnings.append(f"{pid}: description.{l} di {n} caratteri (consigliati 120–520)")
    ff = s.get("funFacts", {})
    counts = [len(ff.get(l, [])) for l in LANGS]
    if counts[0] != counts[1]: err(pid, f"funFacts it/en di lunghezza diversa {counts}")
    if not 2 <= counts[0] <= 4: err(pid, f"servono 2–4 curiosità, ce ne sono {counts[0]}")
    for l in LANGS:
        for t in ff.get(l, []):
            if not str(t).strip(): err(pid, f"curiosità vuota in {l}")
    tox = s.get("toxicity", {})
    for k in ("pets", "humans"):
        if tox.get(k) not in (None, True, False): err(pid, f"toxicity.{k} dev'essere true, false o null")
    if (tox.get("pets") is not None or tox.get("humans") is not None) and not tox.get("source"):
        err(pid, "toxicity compilata senza «source»: la tossicità va sempre verificata")
    if s.get("easeOverride") not in EASE: err(pid, "easeOverride dev'essere easy, medium, demanding o null")
    if s.get("reviewedAt") is None: warnings.append(f"{pid}: non ancora rivista (reviewedAt vuoto)")

print(f"{len(data)} specie controllate")
for w in warnings: print("avviso:", w)
for e in errors: print("ERRORE:", e)
sys.exit(1 if errors else 0)
