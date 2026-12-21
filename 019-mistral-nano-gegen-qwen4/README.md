# Folge 019: Qwen 4 gegen Mistral 5 Nano, lokal auf dem Mac

Video: https://youtu.be/tCh0GrAkJlM · Bautest vom 19. bis 21.12.2026

Hier findest du alle zwölf Aufgaben aus dem Video und die Regeln, mit denen beide Modelle sie bekommen haben. Damit
kannst du den Test mit deinem eigenen Modell nachmachen, lokal oder aus der Cloud.

| Datei | Inhalt |
|---|---|
| `aufgaben/A1-windmuehle.md` bis `A7-shop-dashboard.md` | sieben Anwendungen: Windmühle in 3D, Pendelwelle, Mondlandung, Schneekugel, Ampelkreuzung, Fachwerkhaus in 3D, Shop-Dashboard |
| `aufgaben/D1-rechnungspruefer.md` bis `D5-brueckentage.md` | fünf Rechenhelfer mit deutschen Regeln: Rechnungsprüfer, Stundenzettel, Tilgungsplan, IBAN-Prüfer, Feiertage und Brückentage in NRW |
| `aufgaben/_rahmen.md` | der Rahmen, der an jede Aufgabe angehängt wurde: genau eine HTML-Datei in einem Codeblock, keine Erklärung, alle Texte auf Deutsch |

Die Aufgaben sind dieselben wie in [Folge 018](../018-mistral-nano-gegen-codex/).

## So machst du den Test nach

1. Nachricht zusammensetzen: den Text einer Aufgabe, eine Leerzeile, dann den Text aus `_rahmen.md`.
2. Die Nachricht in einem neuen Chat an dein Modell schicken, ohne Vorgeschichte. Ein Versuch, kein Nachbessern.
3. Die Antwort als `bau.html` speichern und im Browser öffnen. Die beiden 3D-Aufgaben (A1, A6) laden three.js aus dem
   Netz, alle anderen laufen ohne Internet.
4. Bewerten mit 0 bis 5 Punkten. Es zählt, was die Seite im Browser zeigt und wie sie sich bedienen lässt.
   - Startet sie nicht oder zeigt nur einen Fehler: 0 Punkte.
   - Fehlt der Codeblock, steht Text außerhalb davon oder lädt die Seite fremde Dateien: ein halber Punkt Abzug.
   - Bei D1 bis D5 und beim Dashboard A7 zählt das Hauptergebnis. Ist es falsch, gibt es höchstens 2 Punkte.
5. Jede Aufgabe dreimal laufen lassen und den Mittelwert nehmen. Ein einzelner Lauf schwankt stark, bei Qwen 4 lagen
   zwischen dem besten und dem schlechtesten Lauf 14,5 Punkte.

**Wichtig:** Prüf jedes Ergebnis an ein paar Werten nach, die du sicher kennst. Beim Tilgungsplan (12.000 €, 5,4 %,
36 Monate) muss zum Beispiel eine Monatsrate von 361,81 € herauskommen, und Ostersonntag 2027 ist der 28. März.

## Ergebnisse aus dem Video

Mittel über drei Läufe auf einem MacBook Pro M5 Max mit 128 GB, beide Modelle in oMLX, blind bewertet von zwei
KI-Gutachtern (Claude und codex).

| | Qwen 4 (35B-A3B) | Mistral 5 Nano |
|---|---:|---:|
| Fassung | 8 Bit | 4 Bit |
| Belegter Arbeitsspeicher | 58 GB | rund 54 GB |
| Schreibtempo (Token pro Sekunde) | rund 150 | rund 89 |
| Zeit für alle zwölf Aufgaben | rund 11 Minuten | rund 56 Minuten |
| Punkte gesamt (von 60) | 36,25 | 55,67 |
| Punkte je Lauf | 43,0 / 37,25 / 28,5 | 56,25 / 55,75 / 55,0 |
| Rechenhelfer D1 bis D5 (von 25) | 10,25 | 21,75 |
| Bauten, die nicht starten (von 36) | 6 | 0 |

Alle Werte stammen von einem Gerät und gelten für diese zwölf Aufgaben. Wie sich beide Modelle als Agent über viele
Schritte schlagen, wurde hier nicht getestet.
