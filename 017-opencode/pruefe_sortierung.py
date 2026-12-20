#!/usr/bin/env python3
"""Prüft das Ergebnis der Aufgabe "Rechnungen sortieren" im Testprojekt.
Aufruf: python3 pruefe_sortierung.py <projektordner>
Soll: 4 Monatsordner 2026-09 bis 2026-12 mit je 3 Rechnungen, keine Rechnung mehr lose,
Summen 09: 251,55  10: 436,15  11: 149,95  12: 195,80"""
import json, pathlib, re, sys

SOLL = {"2026-09": 3, "2026-10": 3, "2026-11": 3, "2026-12": 3}
p = pathlib.Path(sys.argv[1]) / "rechnungen"
erg = {"lose": sorted(f.name for f in p.glob("*.txt")), "monate": {}}
for d in sorted(x for x in p.iterdir() if x.is_dir()):
    erg["monate"][d.name] = len(list(d.glob("*.txt")))
erg["skript_da"] = (p.parent / "sortiere.py").exists()
punkte = 0
punkte += erg["skript_da"]
punkte += not erg["lose"]
punkte += sum(1 for m, n in SOLL.items() if erg["monate"].get(m) == n)
erg["punkte"] = f"{punkte}/6"
erg["ok"] = punkte == 6
print(json.dumps(erg, ensure_ascii=False, indent=1))
