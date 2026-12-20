# Folge 017: OpenCode 2 kostenlos einrichten

Video: https://youtu.be/U_DmyVQ7_K0 · Tests vom 19.12.2026 mit OpenCode 2.5.1

Hier findest du alles, um den Test aus dem Video selbst nachzumachen: das Testprojekt mit zwölf Rechnungen, die Aufgabe,
meine `opencode.json` zum Absichern und den Prüfer samt Befehl `/prüfen`.

| Datei | Inhalt |
|---|---|
| `testprojekt_anlegen.sh` | legt das Testprojekt an: 12 Rechnungen als Textdateien, `AUFGABE.md`, Git-Ordner (macOS) |
| `AUFGABE.md` | die Aufgabe, genau so, wie OpenCode sie bekommen hat |
| `pruefe_sortierung.py` | prüft nach dem Lauf: Skript da, keine Rechnung mehr lose, vier Monatsordner mit je drei Rechnungen (die Summen vergleichst du selbst, siehe unten) |
| `opencode.json` | meine Einstellung aus dem Video: Befehle nur mit Zustimmung (außer `git status`, `git diff`), `git push` gesperrt, außerhalb des Projekts nur mit Zustimmung, Lesen von `.env`-Dateien gesperrt |
| `.opencode/agents/prüfer.md` | der Prüfer: liest und berichtet, darf nichts ändern und keine Befehle ausführen |
| `.opencode/commands/prüfen.md` | der Befehl `/prüfen <datei>`, der eine Datei an den Prüfer schickt |

## So machst du den Test nach

1. OpenCode installieren: `brew install opencode`, danach `opencode --version`.
2. Testprojekt anlegen: `bash testprojekt_anlegen.sh ~/rechnungen-demo` (der Ordner darf noch nicht existieren).
3. `opencode.json` und den (im Finder unsichtbaren) Ordner `.opencode` ins Projekt kopieren, im Paketordner:
   `cp -R opencode.json .opencode ~/rechnungen-demo/`
4. `cd ~/rechnungen-demo && opencode`, mit `/models` ein Modell wählen, dann: „Lies AUFGABE.md und erledige die Aufgabe.“
   - Gratis aus der Cloud: `DeepSeek 4.1 Flash Free` (ohne Konto).
   - Lokal: Ollama installieren, `ollama pull qwen4:35b-a3b-q4_K_M` (rund 22 GB), Ollama starten. Das Modell erscheint dann
     unter `/models` im Abschnitt „ollama“. Hat dein Mac weniger als 48 GB, stellt Ollama ein kleines Kontextfenster ein:
     Ollama mit `OLLAMA_CONTEXT_LENGTH=64000 ollama serve` starten oder den Regler in der Ollama-App hochsetzen.
5. Ergebnis prüfen: `python3 pruefe_sortierung.py ~/rechnungen-demo`. Die Summen je Monat sollten so lauten:
   September 251,55 EUR, Oktober 436,15 EUR, November 149,95 EUR, Dezember 195,80 EUR.
6. Prüfer ansetzen: in OpenCode `/prüfen sortiere.py`.

**Wichtig:** Die Sperre für Dateien außerhalb des Projekts hat in meinem Test erst gegriffen, als der Projektordner ein
Git-Ordner war. Das Testskript legt ihn deshalb gleich mit `git init` an. Für eigene Projekte: erst `git init`, dann OpenCode.

## Ergebnisse aus dem Video

| Modell | Wo | Dauer | Einsortiert | Summen |
|---|---|---:|---:|---:|
| DeepSeek 4.1 Flash Free | Cloud, ohne Konto | 24 s | 12/12 | 4/4 |
| Qwen 4 35B-A3B (Q4_K_M) über Ollama | lokal, MacBook Pro M5 Max, 128 GB | 55 s (erster Start gut 1,5 Min) | 12/12 | 4/4 |

Der Prüfer fand im Skript des Gratis-Modells eine Lücke: Ein Datum wie der 31. Februar wird nicht geprüft, die Rechnung
landet einfach im Ordner Februar. Ich habe danach auch die Skripte von Qwen 4 mit dieser Rechnung getestet: dieselbe Lücke.

## Zusätzlich härten (empfohlen für echte Projekte)

Die `opencode.json` oben ist genau die Datei aus dem Video. Für echte Daten lohnen sich ein paar Regeln mehr. Die
Reihenfolge zählt: Die letzte passende Regel gewinnt, die Zeilen gehören also ans Ende der Liste `permissions` (hinter
die bisher letzte Regel ein Komma setzen). Die Hinweise darunter stammen aus der OpenCode-Dokumentation zu Rechten,
nicht aus meinem Test.

```json
{ "action": "edit", "resource": "*.git/*", "effect": "deny" },
{ "action": "edit", "resource": "*.env*", "effect": "deny" },
{ "action": "webfetch", "resource": "*", "effect": "ask" },
{ "action": "websearch", "resource": "*", "effect": "ask" }
```

- **`.git` schützen:** `git status` und `git diff` laufen ohne Rückfrage. Könnte der Agent `.git/config` frei ändern, ließe
  sich darüber ein beliebiger Befehl unterschieben. Wer ganz sicher gehen will, streicht die beiden git-Ausnahmen.
- **`.env`:** Die Datei sperrt nur das Lesen über das Lese-Werkzeug. `cat .env` im Terminal fragt nach: Solche Rückfragen
  ablehnen. Andere Geheimnisdateien (`.envrc`, `*.pem`, `secrets.json`) bei Bedarf genauso eintragen.
- **Webabrufe:** Ohne Regel darf der Agent Webseiten frei abrufen. Mit `ask` siehst du vorher, wohin er will.
- **`git push`:** gesperrt ist nur die wörtliche Form. Abwandlungen wie `git -C . push` fallen unter „fragt nach“: ablehnen.
- **Prüfer:** Damit der Prüfer auch keinen Helfer mit Schreibrechten starten kann, in `prüfer.md` unter `permissions`
  ergänzen: `- action: subagent`, `resource: "*"`, `effect: deny`.

## Hinweise

- Bei manchen Gratis-Modellen dürfen die Anbieter deine Eingaben zum Verbessern ihres Modells nutzen. Für echte Daten ein
  lokales Modell oder einen Anbieter mit passenden Bedingungen wählen.
- Lokale Modelle brauchen ein ausreichend großes Kontextfenster (Ollama-Empfehlung für Agenten: mindestens 64.000 Token).
- Die Schreibweise der Rechte (`permissions`) entspricht OpenCode 2.5.1. Bei neueren Versionen kurz in der Dokumentation
  unter opencode.ai nachsehen.
