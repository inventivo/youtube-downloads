# Folge 014: Qwen 4 gegen Qwen 3.8 Flash Next (lokal, M5 Max)

Video: https://youtu.be/5V3aDxqIi1k · Messung am 16.12.2026

## Aufbau
- Gerät: MacBook Pro, Apple M5 Max, 128 GB Arbeitsspeicher
- Programm: oMLX (lokaler Modellserver für Apple Silicon)
- Modelle:
  - Qwen 4 35B-A3B, 8-Bit-Fassung (Datei ca. 58 GB), mit MTP
  - Qwen 3.8 Flash Next, 4-Bit-Fassung (Datei ca. 100 GB), mit MTP
- Einstellungen für beide: Kontextfenster 262.144 Token, max. 32.768 Ausgabe-Token, temperature 1.0, top_p 0.95, top_k 20
- Denkstufe: zuerst Standard, bei den Rechnungen und der App zusätzlich „niedrig“ (siehe Video)

## Aufgaben (je ca. 200.000 bis 240.000 Token Eingabe)
1. **Rechnungen:** ca. 900 erfundene Eingangsrechnungen eines kleinen Betriebs ordnen, Summen bilden, Auffälligkeiten
   finden (8 eingebaut, z. B. doppelte Rechnung, fremde Kontonummer). Folgefrage im selben Chat: Welche drei zuerst klären?
2. **Vertrag:** anonymisierter Dienstvertrag mit erfundenen Einzelaufträgen, Nachträgen und Anlagen; 7 eingebaute Fallen,
   3 harmlose Klauseln.
3. **App:** Kopie einer iPhone-App mit 5 eingebauten Fehlern; einmal im Chat, einmal als Agent (Hermes) mit 263
   automatischen Tests.

Bewertet hat Claude als Prüfer, ohne zu wissen, welche Antwort von welchem Modell stammt.

## Ergebnisse
Siehe [messwerte.csv](messwerte.csv). Kurzfassung:

| | Qwen 4 | Qwen 3.8 Flash Next |
|---|---|---|
| Lesen (Token/s, langer Text) | ca. 3.400 bis 3.700 | ca. 1.550 bis 2.000 |
| Schreiben (Token/s) | ca. 70 bis 92 | ca. 44 bis 62 |
| Vertrag: Fallen / harmlose Klauseln | 7 von 7 / 3 von 3, ca. 6 Min. | 7 von 7 / 3 von 3, ca. 13 Min. |
| Rechnungen (Denkstufe niedrig) | 7 von 8 Auffälligkeiten; Betrag diese Woche richtig (12.726,89 €, im 2. Versuch); eine Rechnung grundlos als sofort zahlbar; keine Lieferantensummen gebildet (offen gesagt) | 7 von 8 Auffälligkeiten; 4 fällige Rechnungen übersehen; Lieferantensummen gebildet, aber falsch |
| App im Chat (Denkstufe niedrig) | 5 von 5 Fehler, ca. 3 Min. | 1 Fehler erklärt, dann von sich aus beendet (ca. 8 Min.) |
| App als Agent (Hermes) | alle Tests grün, ca. 50 Min., 39 Schritte | alle Tests grün, ca. 6 Min., 20 Schritte |
| Belegter Speicher (Spitze, lange Aufgaben) | ca. 81 GB | bis ca. 97 GB |

## Welcher Mac reicht? (grob gerechnet, gemessen nur auf 128 GB)
| Arbeitsspeicher | Qwen 4 | Qwen 3.8 Flash Next |
|---|---|---|
| 16 oder 24 GB | nicht sinnvoll | nicht sinnvoll |
| 36 oder 48 GB | stark verkleinerte Fassung (nicht getestet) | reicht nicht |
| 64 GB | mittlere Fassung; die Testfassung braucht mehr | reicht nicht |
| 128 GB | Testfassung | Testfassung |

## Grenzen
Je Aufgabe und Modell ein gewerteter Lauf; Wiederholungen gab es nach Festdenken oder nach einem Abbruch durch den
oMLX-Speicherschutz (alle Läufe in messwerte.csv). Bei Standard-Denkstufe kam bei den Rechnungen von beiden keine Antwort,
weil das Limit von 32.768 Ausgabe-Token schon beim Nachdenken voll war. Bei Flash Next hat der Speicherschutz von oMLX
mit der Standardeinstellung abgebrochen, erst mit der lockersten Stufe lief die Aufgabe durch.
