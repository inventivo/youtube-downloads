# Folge 016: Kolibri lokal gegen codex

Video: https://youtu.be/FUiaeFrDr3g · Tests vom 17. und 18.12.2026

Hier findest du alles, um den Test aus dem Video selbst nachzumachen: die Aufgabe, das Prüfskript mit den 20 Tests,
die Lösungen aus dem Video, die Befehle zum Verkleinern von Kolibri und meine Einstellung für den Agenten Pi mit
Sandbox.

| Datei | Inhalt |
|---|---|
| `aufgabe.txt` | die Aufgabe, genau so, wie die Teilnehmer sie bekommen haben |
| `pruefen.py` | Prüfskript mit den 20 Tests (nur Python-Standardbibliothek) |
| `loesungen/` | die vier Lösungen aus Runde 1 |
| `auftrag-runde3.md` | der „echte Auftrag“ aus Runde 3 |
| `pi/models.json`, `pi/settings.json` | Pi mit oMLX als lokalem Anbieter |
| `pi/pi-sandbox.sb` | macOS-Sandbox für Pi: Schreiben nur im Arbeitsordner, kein Internet |
| `messwerte.csv` | alle Ergebnisse aus dem Video |

## Aufbau

- **Kolibri 8 Bit:** MacBook Pro, Apple M5 Max, 128 GB Arbeitsspeicher, oMLX 0.8.6rc2
- **Kolibri 4 Bit:** MacBook Pro, Apple M1 Max, 64 GB Arbeitsspeicher
- **Modell:** Kolibri 1 von Aleph Alpha, auf Hugging Face heute `Aleph-Alpha/Bienenelfe-1`, Original in FP8, 79 GB,
  Lizenz Apache 2.0
- **Agenten:** Pi 1.10.0 (pi.dev, MIT-Lizenz) und Hermes; auf der anderen Seite codex von OpenAI in der Cloud
- Jeder Teilnehmer startet in einem **leeren Ordner**. Prüfskript und Musterlösung liegen woanders.

## Ergebnisse

### Runde 1: Funktion `slugify_de`, 20 Tests

| Teilnehmer | Mac | Dauer | Tests |
|---|---|---:|---:|
| codex (Cloud) | | 15 s | 18/20 |
| Pi + Kolibri 8 Bit | M5 Max, 128 GB | 3:24 Min | 19/20 |
| Pi + Kolibri 4 Bit | M1 Max, 64 GB | 4:15 Min | 19/20 |
| Hermes + Kolibri 4 Bit | M1 Max, 64 GB | 5:11 Min | 0/20 |

- Die 20 Tests hat codex vorher in einem eigenen Auftrag geschrieben. Test 19 (75-mal „x“) und Test 20 (31-mal „ä“)
  prüfen ein überlanges Wort ohne Bindestrich. Was dann passieren soll, legt `aufgabe.txt` **nicht** fest. Das
  Prüfskript erwartet die harten ersten 60 Zeichen; codex hat als Löser einen leeren Text geliefert.
- Hermes: Der Code war fast richtig, aber `import re` und `import unicodedata` fehlten. Mit den zwei Zeilen: 19/20.
- Kolibri 8 Bit verliert Test 18 (Bindestrich direkt nach Position 60).

### Runde 2: Zweitprüfung mit 20 eigenen Fällen und Schulnoten

Geprüft hat codex, auch die eigene Lösung, mit 20 eigenen Testfällen und zusätzlichen Robustheitsfällen (zerlegt
gespeicherte Umlaute, großes „ẞ“). Die Beispiele aus dem Video habe ich selbst nachgeprüft.

**Achtung, offener Fall:** Bei einem einzelnen Wort mit mehr als 60 Zeichen hat die Zweitprüfung die Regel „nur an
einem Bindestrich kürzen“ streng ausgelegt und einen leeren Text erwartet. Runde 1 (`pruefen.py`) erwartet dort die
ersten 60 Zeichen. Dasselbe Verhalten zählt also in Runde 1 als Fehler und in Runde 2 als richtig. Davon profitiert
codex in Runde 2, Kolibri verliert dort Punkte. Die Aufgabe legt den Fall nicht fest; lege ihn in deinem eigenen Test
vorher fest.

| Lösung | Zweitprüfung | Note |
|---|---:|---:|
| codex | 20/20 | 1 |
| Pi + Kolibri 8 Bit | 16/20 | 3 |
| Pi + Kolibri 4 Bit | 17/20 | 4 |
| Hermes + Kolibri 4 Bit | nicht lauffähig | 5 |
| Runde 3, Kolibri 8 Bit | Auftrag verfehlt | 6 |

Beispiele: Ein „ü“, das als „u“ plus zwei Punkte gespeichert ist, macht die 8-Bit-Lösung aus „München“ zu `munchen`
statt `muenchen`. Die 4-Bit-Lösung kürzt `hallo ` + 60-mal „a“ mitten im Wort zu `hallo-aaaa…` statt zu `hallo`.

Warum 4 Bit in Runde 1 19/20 schafft und trotzdem nur eine 4 bekommt: Die Zweitprüfung hat eigene Fälle (siehe oben),
Runde 1 nur die 20 Tests aus `pruefen.py`.

### Runde 3: echter Auftrag

Der Auftrag in `auftrag-runde3.md` ist derselbe, mit dem codex das Prüfskript gebaut hat. codex hat es geliefert und
selbst getestet (richtige Lösung 20/20, absichtlich falsche 6/20). Pi + Kolibri 8 Bit hat nach 3:06 Min nur wieder die
Funktion `slugify_de` geschrieben: kein Prüfskript, keine Testfälle, kein Selbsttest.

### Tempo

| Fassung | Mac | Belegt | Schreiben |
|---|---|---:|---:|
| Kolibri 8 Bit | M5 Max, 128 GB | rund 76 GB | 64 Token/s |
| Kolibri 4 Bit | M1 Max, 64 GB | rund 42 GB Datei, Spitze 45 GB | 46 Token/s |

## Selbst testen

1. Gib deinem Modell oder Agenten den Inhalt von `aufgabe.txt`. Starte einen Agenten dabei in einem **leeren Ordner**,
   nicht in diesem Paket: Sonst kann er `pruefen.py` und die Lösungen lesen.
2. Speichere die Antwort als Textdatei, zum Beispiel `antwort.txt`. Ein Codeblock ```` ```python ```` darf drin sein,
   Denkteile zwischen `<think>` und `</think>` werden ignoriert.
3. Prüfen:
   ```
   python3 pruefen.py antwort.txt
   ```
   Ausgabe: je Test „ok“ oder „fehler: erwartet … erhalten …“, am Ende `bestanden X/20`.
   Gegenprobe mit den Lösungen aus dem Video: `python3 pruefen.py loesungen/loesung-pi-kolibri-8bit.md` (19/20).

`pruefen.py` führt den Code in einem eigenen Python-Prozess mit 10 Sekunden Zeitlimit aus. Das ist **keine**
Sicherheits-Sandbox: Der fremde Code läuft mit deinen vollen Benutzerrechten (Dateien, Netz, Programme). Prüfe nur
Code, den du vorher gelesen hast. Ein Antwortcode, der es darauf anlegt, könnte auch das Ergebnis fälschen; das
Ergebnis ist also nur bei angesehenem Code aussagekräftig.

## Kolibri selbst verkleinern (8 Bit und 4 Bit)

Das eingebaute Verkleinern in oMLX bricht bei Kolibri mit „Model type kolibri1 not supported“ ab. Im Terminal geht es mit
`mlx-vlm`, das oMLX schon mitbringt. Platz auf der Festplatte: Original 79 GB, 8 Bit 76 GB, Zwischenstufe 16 Bit rund
146 bis 150 GB, 4 Bit 42 GB. Zwischendurch also über 300 GB frei.

**0. Python und mlx-vlm aus oMLX verwenden** (Pfade der oMLX-App vom Dezember 2026, bei anderen Versionen nachsehen):
```
export PYTHONPATH=/Applications/oMLX.app/Contents/Resources/Python/framework-mlx-base/lib/python3.11/site-packages
alias python3=/Applications/oMLX.app/Contents/Resources/Python/cpython-3.11/bin/python3
```
Das gilt nur für dieses Terminal-Fenster. Danach Fenster schließen oder `unset PYTHONPATH; unalias python3`.
`--model` ist bei `mlx_vlm convert` ein anderer Name für `--hf-path` und nimmt auch einen lokalen Ordner.

**1. Original laden**, zum Beispiel mit der Hugging-Face-Kommandozeile (Repo `Aleph-Alpha/Bienenelfe-1`, früher `Kolibri-1`):
```
hf download Aleph-Alpha/Bienenelfe-1 --local-dir Kolibri-1
```

**2. Ins Mac-Format, bleibt 8 Bit** (wenige Minuten, rund 76 GB):
```
python3 -m mlx_vlm convert --model Kolibri-1 --mlx-path Kolibri-1-mlx-8bit
```
Das Werkzeug übernimmt die FP8-Gewichte als MXFP8. Falle: In `config.json` steht danach oben oft „affine, Gruppe 64“.
oMLX meldet dann „Missing … parameters … biases“. Lösung: im Block `"quantization"` und im Block
`"quantization_config"` jeweils oben eintragen:
```
"group_size": 32,
"bits": 8,
"mode": "mxfp8"
```

**3. Auf 16 Bit auspacken** (Zwischenstufe, rund 150 GB, etwa 1,5 Min):
```
python3 -m mlx_vlm convert --model Kolibri-1-mlx-8bit --mlx-path Kolibri-1-bf16 --dequantize
```
Direkt `--q-bits 4` aus dem FP8-Original wird ignoriert, heraus kommt wieder 8 Bit. Deshalb der Umweg.

**4. Auf 4 Bit verkleinern** (etwa 1 Min, 42 GB):
```
python3 -m mlx_vlm convert --model Kolibri-1-bf16 --mlx-path Kolibri-1-mlx-4bit -q --q-bits 4 --q-group-size 64
du -sh Kolibri-1-mlx-4bit
rm -r Kolibri-1-bf16
```
Falle: Steht in `config.json` oben noch „mxfp8, 8 Bit“, dort (in `"quantization"` und `"quantization_config"`)
`"group_size": 64`, `"bits": 4`, `"mode": "affine"` eintragen. Die einzelnen Schichten darunter sind schon 4 Bit.

Tipp: `python3 -m mlx_vlm convert` (mit Leerzeichen) statt `python3 -m mlx_vlm.convert`, sonst erscheint eine harmlose
RuntimeWarning.

**5. In oMLX einbinden:** Ordner in den Modellordner von oMLX legen, Modelltyp auf „VLM“ stellen. Meine Einstellung:
Temperatur 1, Top P 0,97, Top K 128. Kolibri denkt vor der Antwort auf Englisch; für kurze Fragen das Denken in oMLX
abschalten.

**Welcher Mac reicht?** 4 Bit ab 64 GB Arbeitsspeicher. 8 Bit habe ich mit 128 GB getestet; mit 96 GB wird es eng,
weil macOS und andere Programme auch Platz brauchen.

## Pi einrichten

1. Pi installieren (Anleitung auf pi.dev), oMLX starten. oMLX läuft unter `http://127.0.0.1:8000`.
2. Einen **eigenen Pi-Ordner nur für die Sandbox** anlegen und die beiden Dateien hineinkopieren:
   ```
   mkdir -p ~/pi-sandbox-agent
   cp pi/models.json pi/settings.json ~/pi-sandbox-agent/
   ```
   Nimm nicht deinen normalen Pi-Ordner `~/.pi/agent`: Dort können Logins für Cloud-Anbieter liegen, und die soll
   das Modell nicht lesen können. Modell-IDs in `models.json` an deine Ordnernamen in oMLX anpassen.
3. Den API-Schlüssel aus den oMLX-Einstellungen **nicht** in die Datei schreiben. `models.json` liest ihn aus der
   Umgebungsvariable `PI_OMLX_API_KEY`. Nimm für Pi einen eigenen oMLX-Schlüssel, den du sonst nirgends verwendest:
   Darf das Modell Befehle ausführen, kann es Umgebungsvariablen lesen (`env`) und sieht damit auch diesen Schlüssel.
   Er öffnet nur den lokalen oMLX, den die Sandbox ohnehin erreicht.

`settings.json` startet Pi nur mit Lese-Werkzeugen (`read`, `grep`, `find`, `ls`). Schreiben und Befehle gibst du erst
mit `--tools` frei, und dann am besten nur in der Sandbox.

## Pi in der Sandbox

Pi hat keine eingebaute Ordnergrenze. Ich starte es deshalb mit `sandbox-exec` und dem Profil `pi/pi-sandbox.sb`.
Was das Profil erlaubt:

- **Schreiben** nur im Arbeitsordner (dort aber nicht in `.git`, `.vscode`, `.pi` und ähnlichen Ordnern) und im
  eigenen Pi-Sandbox-Ordner nur `auth.json`, `trust.json` und Sperrdateien.
- **Lesen:** Systemordner (`/usr`, `/bin`, `/System`, `/Library`, `/private/etc`), dein Node-Ordner, ripgrep,
  `settings.json` und `models.json` aus dem Sandbox-Ordner und der Arbeitsordner. Dein Benutzerordner, `~/Documents`
  und dein normaler Pi-Ordner bleiben gesperrt.
- **Überall erlaubt** ist nur, Dateinamen und Größen abzufragen, wenn man den genauen Pfad kennt. Inhalte und
  Ordnerlisten außerhalb bleiben gesperrt.
- **Programme** darf Pi starten; sie laufen in derselben Sandbox.
- **Netz** nur zu `localhost:8000` (oMLX). Kein Internet, kein DNS. oMLX selbst läuft außerhalb und ist nicht eingeschränkt.

Start (zsh, Standard auf dem Mac). Der Schlüssel wird verdeckt abgefragt und landet so nicht im Befehlsverlauf:
```
mkdir -p ~/pi-test/.tmp && cd ~/pi-test
read -rs "PI_OMLX_API_KEY?oMLX-Schlüssel: " && export PI_OMLX_API_KEY
NODE_DIR="$(dirname "$(dirname "$(which node)")")"
[ "$NODE_DIR" != "$HOME" ] || echo "NODE_DIR ist dein Benutzerordner, bitte abbrechen"
sandbox-exec -f /pfad/zum/paket/pi/pi-sandbox.sb -D ARBEIT="$(pwd -P)" -D AGENT="$HOME/pi-sandbox-agent" -D NODE="$NODE_DIR" -D TERMINAL=/dev/null /usr/bin/env TMPDIR="$(pwd -P)/.tmp/" pi --agent-dir "$HOME/pi-sandbox-agent" --print --provider omlx-lokal --model Kolibri-1-mlx-8bit --offline --no-session --no-extensions --no-mcp --no-skills --no-context-files --tools read,grep,find,ls,edit,write,bash < /pfad/zum/paket/aufgabe.txt > antwort.txt
unset PI_OMLX_API_KEY
```

- `NODE_DIR` ist der Node-Ordner, in dem `bin/node` und `bin/pi` liegen (bei nvm z. B. `~/.nvm/versions/node/v22.x.y`).
  Er darf nie dein Benutzerordner sein, sonst gibt das Profil ihn zum Lesen frei. Ebenso ist der Arbeitsordner nie
  `$HOME` und nie ein bestehendes Projekt, sondern ein leerer Ordner.
- `ripgrep` erwartet das Profil unter `/opt/homebrew`. Liegt es woanders, die drei Zeilen dazu im Profil anpassen.
- Geprüft auf meinem Mac (ohne Modellanfrage): `node` und `pi --version` starten, `pi --list-models` liest den
  Sandbox-Ordner, der normale Pi-Ordner ist gesperrt, Schreiben im Arbeitsordner geht, Schreiben im Benutzerordner
  und Lesen von `~/Documents` werden abgelehnt, `https://example.com` ist gesperrt, oMLX auf `127.0.0.1:8000` ist
  erreichbar. Die Läufe im Video liefen mit einem eigenen Startskript und einer Fassung des Profils mit festen Pfaden.
- **Die Sandbox schützt nur, während Pi arbeitet.** Prüfst du die Antwort danach mit `pruefen.py`, läuft der Code
  außerhalb der Sandbox mit deinen Rechten. Lies ihn vorher.
- `sandbox-exec` ist bei Apple als veraltet markiert, funktioniert unter macOS aber weiterhin.

