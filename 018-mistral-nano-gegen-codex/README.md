# Folge 018: Mistral 5 Nano lokal gegen codex & Opus 5.5

Video: https://youtu.be/2l_nuCa31EY · Bautest vom 19. bis 21.12.2026

Hier findest du alle zwölf Aufgaben aus dem Video und den Rahmen, mit dem jedes Modell sie bekommen hat. Damit kannst du
den Test mit deinem eigenen Modell nachmachen, lokal oder aus der Cloud.

| Datei | Inhalt |
|---|---|
| `aufgaben/A1-windmuehle.md` bis `A7-shop-dashboard.md` | sieben Bauaufgaben: Windmühle in 3D, Pendelwelle, Mondlandung, Schneekugel, Ampelkreuzung, Fachwerkhaus in 3D, Shop-Dashboard |
| `aufgaben/D1-rechnungspruefer.md` bis `D5-brueckentage.md` | fünf Rechenaufgaben aus dem deutschen Büroalltag: Rechnungsprüfer, Stundenzettel, Tilgungsplan, IBAN-Prüfer, Feiertage und Brückentage in NRW |
| `aufgaben/_rahmen.md` | der Rahmen, der an jede Aufgabe angehängt wurde: genau eine HTML-Datei, keine Erklärung, alle Texte auf Deutsch |

## So machst du den Test nach

1. Nachricht zusammensetzen: den Text einer Aufgabe, eine Leerzeile, dann den Text aus `_rahmen.md`. Genau so hat jedes
   Modell die Aufgabe bekommen.
2. Die Nachricht in einem neuen Chat an dein Modell schicken, ohne Vorgeschichte. Ein Versuch, kein Nachbessern.
3. Die Antwort als `bau.html` speichern und im Browser öffnen. Die beiden 3D-Aufgaben (A1, A6) laden three.js aus dem
   Netz, alle anderen laufen ohne Internet.
4. Bewerten mit 0 bis 5 Punkten, so wie im Test: Bewertet wird, was die Seite im Browser zeigt und wie sie sich bedienen
   lässt. Startet sie nicht oder zeigt nur einen Fehler, gibt es 0 Punkte. Schreibt das Modell Text außerhalb des
   Codeblocks oder lädt fremde Dateien, gibt es einen halben Punkt Abzug. Bei den Rechenaufgaben D1 bis D5 und beim
   Dashboard A7 zählt das Hauptergebnis: Ist es falsch, gibt es höchstens 2 Punkte, auch wenn der Rest stimmt.
5. Wenn du Modelle vergleichen willst: jede Aufgabe dreimal laufen lassen und den Mittelwert nehmen. Ein einzelner Lauf
   schwankt stark.

Mistral 5 Nano lokal probieren (so wie im Video): oMLX installieren, Mistral 5 Nano von Hugging Face laden und mit der
eingebauten oQ-Quantisierung auf 4 Bit verkleinern. Unter „Erweiterte Einstellungen“ den Haken „MTP-Gewichte
beibehalten“ setzen: Mit diesem Vorausrater schrieb Nano in meiner Messung 85,7 statt 68,7 Token pro Sekunde, also rund
ein Viertel schneller. Meine Fassung belegt beim Arbeiten 53 bis 55 GB Arbeitsspeicher; das Verkleinern selbst braucht
laut oMLX rund 93 GB. Hat dein Mac dafür zu wenig Speicher, nimm die fertig verkleinerte Fassung aus Ollama (53 GB),
dann entfällt der Schritt.

**Wichtig:** Prüf jedes Ergebnis selbst nach, bevor du damit arbeitest, vor allem dort, wo Fachwissen drinsteckt. Im
Test hat Nano bei den Feiertagen in NRW in allen drei Läufen falsch gezählt, zweimal mit einem Feiertag, den es dort
gar nicht gibt.

## Ergebnisse aus dem Video

Mittel über drei Läufe, höchstens 60 Punkte (12 Aufgaben × 5 Punkte), blind bewertet von zwei KI-Gutachtern.

| Modell | Wo | Punkte |
|---|---|---:|
| Claude Opus 5.5 | Cloud | 59,25 |
| codex (OpenAI) | Cloud | 59,17 |
| Mistral 5 Nano, 4 Bit | lokal, MacBook Pro M5 Max, 128 GB | 55,67 |
| Mistral 5 Flash | Cloud | 49,83 |
| Qwen 4 | lokal | 36,25 |
| Kolibri 1, 8 Bit | lokal | 33,42 |

Mistral 5 Nano hatte in 36 Bauten keinen einzigen Ausfall und schrieb im Mittel rund 89 Token pro Sekunde.
