# Folge 021: DeepSeek V4.1 Flash gegen Mistral 5 Nano, beide lokal auf dem MacBook

Video: https://youtu.be/JNFblIbUixE · Test vom 19. bis 22.12.2026

Hier findest du alle zwölf Aufgaben aus dem Video, die Regeln und meine Einstellungen für beide Modelle. Damit kannst du
den Test mit deinem eigenen Modell nachmachen, lokal oder aus der Cloud.

| Datei | Inhalt |
|---|---|
| `aufgaben/A1-windmuehle.md` bis `A7-shop-dashboard.md` | sieben Anwendungen: Windmühle in 3D, Pendelwelle, Mondlandung, Schneekugel, Ampelkreuzung, Fachwerkhaus in 3D, Shop-Dashboard |
| `aufgaben/D1-rechnungspruefer.md` bis `D5-brueckentage.md` | fünf Rechenhelfer mit deutschen Regeln: Rechnungsprüfer, Stundenzettel, Tilgungsplan, IBAN-Prüfer, Feiertage und Brückentage in NRW |
| `aufgaben/_rahmen.md` | der Rahmen, der an jede Aufgabe angehängt wurde: genau eine HTML-Datei in einem Codeblock, keine Erklärung, alle Texte auf Deutsch |
| `einstellungen.md` | Modellfassungen und Einstellungen in oMLX, dazu Speicherbedarf und Tempo |

Die Aufgaben sind dieselben wie in [Folge 018](../018-mistral-nano-gegen-codex/), [Folge 019](../019-mistral-nano-gegen-qwen4/)
und [Folge 020](../020-mistral-nano-gegen-flash/).

## So machst du den Test nach

1. Nachricht zusammensetzen: den Text einer Aufgabe, eine Leerzeile, dann den Text aus `_rahmen.md`.
2. Die Nachricht in einem neuen Chat an dein Modell schicken, ohne Vorgeschichte. Ein Versuch, kein Nachbessern.
   Im Video galt für beide Modelle eine Obergrenze von 65.536 Token (Wortstücke) je Antwort, das Nachdenken zählt mit.
3. Die Antwort als `bau.html` speichern und im Browser öffnen. Die beiden 3D-Aufgaben (A1, A6) laden three.js aus dem
   Netz, alle anderen laufen ohne Internet.
4. Bewerten mit 0 bis 5 Punkten. Es zählt, was die Seite im Browser zeigt und wie sie sich bedienen lässt.
   - Startet sie nicht oder zeigt nur einen Fehler: 0 Punkte.
   - Fehlt der Codeblock, steht Text außerhalb davon oder lädt die Seite andere als die erlaubten Dateien: ein halber Punkt Abzug.
   - Bei D1 bis D5 und beim Dashboard A7 zählt das Hauptergebnis. Ist es falsch, gibt es höchstens 2 Punkte.
5. Jede Aufgabe dreimal laufen lassen und den Mittelwert nehmen. Ein einzelner Lauf kann stark abweichen, bei
   DeepSeek V4.1 Flash lagen zwischen dem besten und dem schlechtesten Lauf fast 8 von 60 Punkten.

## Wenn ein Programm nicht startet

1. Seite im Browser öffnen, Konsole aufrufen (Chrome auf dem Mac: Cmd + Option + J, unter Windows: Strg + Umschalt + J)
   und die Seite neu laden.
2. Die rote Fehlermeldung kopieren und der KI mit der Bitte um Korrektur zurückgeben. Bei der Schneekugel aus dem Video
   stand dort zum Beispiel `floccken is not defined`: An einigen Stellen stand `floccken` statt `flocken`.
3. Hilft das nicht: Aufgabe in einem neuen Chat noch einmal laufen lassen.

**Wichtig:** Prüf jedes Ergebnis an ein paar Werten nach, die du sicher kennst. Beim Rechnungsprüfer muss zum Beispiel ein
Rechnungsbetrag von 1.118,96 € herauskommen. Beim Feiertagsplaner muss der 3. Oktober in der Liste stehen, der 6. Januar
dagegen ist in Nordrhein-Westfalen kein gesetzlicher Feiertag.

## Ergebnisse aus dem Video

Mittel über drei Läufe, blind bewertet von KI-Gutachtern (Claude und codex, bei DeepSeek hat Claude zweimal bewertet).

| | DeepSeek V4.1 Flash | Mistral 5 Nano |
|---|---:|---:|
| Parameter (Sprachmodell) | 552 Milliarden | 95 Milliarden |
| Belegter Arbeitsspeicher | 82 GB | rund 54 GB |
| Schreibtempo (Token pro Sekunde) | rund 21 | rund 89 |
| Zeit für alle zwölf Aufgaben | rund 4 Stunden 44 Minuten | rund 56 Minuten |
| Punkte gesamt (von 60) | 49,61 | 55,67 |
| Punkte je Lauf | 54,67 / 46,83 / 47,33 | 56,25 / 55,75 / 55,0 |
| Rechenhelfer D1 bis D5 (von 25) | 23,0 | 21,75 |
| Programme mit voller Punktzahl (von 36) | 25 | 23 |
| Programme, die nicht funktionieren (von 36) | 5 | 0 |

Alle Werte gelten für diese zwölf Aufgaben, diese komprimierten Fassungen und dieses eine Gerät (MacBook Pro M5 Max mit
128 GB). Ob die starke Komprimierung die Tippfehler im Code verursacht, wurde nicht getestet.
