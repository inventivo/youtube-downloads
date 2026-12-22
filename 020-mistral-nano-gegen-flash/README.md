# Folge 020: Mistral 5 Nano gegen Mistral 5 Flash, klein lokal gegen groß aus der Cloud

Video: https://youtu.be/xsTU6Vz3FII · Test vom 19. bis 21.12.2026

Hier findest du alle zwölf Aufgaben aus dem Video und die Regeln, mit denen beide Modelle sie bekommen haben. Damit
kannst du den Test mit deinem eigenen Modell nachmachen, lokal oder aus der Cloud.

| Datei | Inhalt |
|---|---|
| `aufgaben/A1-windmuehle.md` bis `A7-shop-dashboard.md` | sieben Anwendungen: Windmühle in 3D, Pendelwelle, Mondlandung, Schneekugel, Ampelkreuzung, Fachwerkhaus in 3D, Shop-Dashboard |
| `aufgaben/D1-rechnungspruefer.md` bis `D5-brueckentage.md` | fünf Rechenhelfer mit deutschen Regeln: Rechnungsprüfer, Stundenzettel, Tilgungsplan, IBAN-Prüfer, Feiertage und Brückentage in NRW |
| `aufgaben/_rahmen.md` | der Rahmen, der an jede Aufgabe angehängt wurde: genau eine HTML-Datei in einem Codeblock, keine Erklärung, alle Texte auf Deutsch |

Die Aufgaben sind dieselben wie in [Folge 018](../018-mistral-nano-gegen-codex/) und [Folge 019](../019-mistral-nano-gegen-qwen4/).

## So machst du den Test nach

1. Nachricht zusammensetzen: den Text einer Aufgabe, eine Leerzeile, dann den Text aus `_rahmen.md`.
2. Die Nachricht in einem neuen Chat an dein Modell schicken, ohne Vorgeschichte. Ein Versuch, kein Nachbessern.
   Im Video galt für beide Modelle eine Obergrenze von 65.536 Token (Wortstücke) je Antwort, das Nachdenken zählt mit.
   Beide liefen mit Temperatur 1,0 und Nachdenken auf „high“.
3. Die Antwort als `bau.html` speichern und im Browser öffnen. Die beiden 3D-Aufgaben (A1, A6) laden three.js aus dem
   Netz, alle anderen laufen ohne Internet.
4. Bewerten mit 0 bis 5 Punkten. Es zählt, was die Seite im Browser zeigt und wie sie sich bedienen lässt.
   - Startet sie nicht oder zeigt nur einen Fehler: 0 Punkte.
   - Fehlt der Codeblock, steht Text außerhalb davon oder lädt die Seite andere als die erlaubten Dateien: ein halber Punkt Abzug.
   - Bei D1 bis D5 und beim Dashboard A7 zählt das Hauptergebnis. Ist es falsch, gibt es höchstens 2 Punkte.
5. Jede Aufgabe dreimal laufen lassen und den Mittelwert nehmen. Ein einzelner Lauf kann stark abweichen, bei
   Mistral 5 Flash lagen zwischen dem besten und dem schlechtesten Lauf 25 von 60 Punkten.

## Wenn ein Programm nicht startet

1. Seite im Browser öffnen, Konsole aufrufen (Chrome auf dem Mac: Cmd + Option + J, unter Windows: Strg + Umschalt + J)
   und die Seite neu laden.
2. Die rote Fehlermeldung kopieren und der KI mit der Bitte um Korrektur zurückgeben.
3. Hilft das nicht: Aufgabe in einem neuen Chat noch einmal laufen lassen oder einen Agenten nutzen, der den Code selbst
   startet und nachbessert.

**Wichtig:** Prüf jedes Ergebnis an ein paar Werten nach, die du sicher kennst. Beim Rechnungsprüfer muss zum Beispiel ein
Rechnungsbetrag von 1.118,96 € herauskommen, und der 6. Januar ist in Nordrhein-Westfalen kein gesetzlicher Feiertag.

## Ergebnisse aus dem Video

Mittel über drei Läufe, blind bewertet von zwei KI-Gutachtern (Claude und codex).

| | Mistral 5 Nano | Mistral 5 Flash |
|---|---:|---:|
| Parameter | 95 Milliarden | 422 Milliarden |
| Läuft | lokal in oMLX (4 Bit), MacBook Pro M5 Max mit 128 GB | in der Cloud, abgerufen über OpenRouter |
| Schreibtempo (Token pro Sekunde) | rund 89 | rund 158 |
| Zeit für alle zwölf Aufgaben | rund 56 Minuten | rund 38 Minuten |
| Kosten für alle zwölf Aufgaben | nur Strom | rund 0,10 US-Dollar (zum halben Preis), Listenpreis rund 0,20 |
| Punkte gesamt (von 60) | 55,67 | 49,83 |
| Punkte je Lauf | 56,25 / 55,75 / 55,0 | 59,75 / 34,75 / 55,0 |
| Rechenhelfer D1 bis D5 (von 25) | 21,75 | 20,0 |
| Bauten mit 0 Punkten (von 36) | 0 | 6 |

Alle Werte gelten für diese zwölf Aufgaben und die Vorabversionen vom 17.12.2026. Wie sich beide Modelle als Agent über
viele Schritte schlagen, wurde hier nicht getestet.
