# pi-sicher: Pi im Container starten (macOS)

Von deinen Dateien sieht Pi nur den Projektordner, aus dem du startest.

**Das schützt der Container nicht:**
- Im Projektordner darf Pi alles, auch löschen. Arbeite mit Kopien.
- Das Netz bleibt offen, auch zu Ollama und anderen Diensten auf deinem Mac und zu Geräten im Heimnetz. Leg keine Passwörter in den Projektordner.
- Sieh dir an, was Pi geschrieben hat, bevor du es auf deinem Mac startest.

## Voraussetzungen
1. Ollama installiert und gestartet, Modell geladen: `ollama pull qwen4:35b-a3b-q4_K_M` (Download rund 36 GB, belegt rund 23 GB Arbeitsspeicher) oder `ollama pull qwen3.5:9b` (Download rund 8 GB, belegt rund 11 GB Arbeitsspeicher)
2. In den Einstellungen von Ollama die Kontextlänge auf mindestens 64.000 Token gestellt
3. Docker Desktop installiert und gestartet
4. Das ganze Paket über „Code“, „Download ZIP“ auf der Startseite https://github.com/ki-transformation/youtube-downloads geladen und entpackt
5. Den Ordner `pi-sicher` aus `025-pi-einrichten` in deinen Benutzerordner gelegt

## Zuerst: Stand mit Git speichern
Ohne einen ersten Stand startet das Skript nicht. Speichere den Stand vor jedem Lauf neu, das Skript prüft nur, ob es überhaupt einen gibt. Öffne das Terminal und ersetze `mein-projekt` durch deinen Ordner. Die Zeile legt ihn an, falls es ihn noch nicht gibt:

    mkdir -p ~/mein-projekt && cd ~/mein-projekt && git init && git add . && git commit --allow-empty -m "Stand vor Pi"
    git rev-parse --short HEAD

Die letzte Zeile zeigt die Nummer dieses Stands. Schreib sie dir auf.
War der Ordner neu und leer, leg jetzt Kopien deiner Dateien hinein und führ beide Zeilen noch einmal aus. Erst dann sind sie gesichert.
Fehlt Git, bietet macOS die Installation beim ersten Aufruf an. Fragt Git nach Name und E-Mail, zeigt es dir die zwei Befehle dafür. Führ sie aus und wiederhole danach die erste Zeile.

So holst du gelöschte und geänderte Dateien zurück, mit deiner Nummer statt `NUMMER`. Alles, was du seitdem selbst geändert hast, geht dabei verloren. Dateien, die du erst danach mit Git gespeichert hast, verschwinden aus dem Ordner:

    git restore --source=NUMMER --staged --worktree .

Neue Dateien von Pi bleiben meist liegen, `git status` zeigt sie dir.
Den Git-Ordner kann Pi im Container nur lesen, dein Stand bleibt also erhalten. Einen neuen Stand speicherst du selbst. Was in deiner Datei `.gitignore` steht, sichert Git nicht. Leg wichtige Dateien deshalb zusätzlich als Kopie außerhalb ab.

Meldet das Skript am Ende weitere Git-Ordner, lösche sie, bevor du wieder Git benutzt. Im Finder zeigt Cmd+Umschalt+Punkt versteckte Ordner. Führ Git nur direkt im Projektordner aus, nicht in Unterordnern, die Pi angelegt hat.
Projekte mit Git-Ordnern in Unterordnern (zum Beispiel Submodule) oder mit eigenen Git-Hooks im Projekt lehnt das Skript ab.

## Starten
Im Terminal in den Projektordner wechseln, Skript aufrufen:

    cd ~/mein-projekt && bash ~/pi-sicher/pi-sicher.sh

Mit dem kleineren Modell. Es braucht weniger Speicher, hat aber in zwei von fünf meiner Testläufe den Ordner mit den Rechnungen gelöscht:

    bash ~/pi-sicher/pi-sicher.sh --model ollama/qwen3.5:9b

Beim ersten Start wird der Container gebaut, das dauert einen Moment.

## Anderes Modell
Namen aus `ollama list` in `models.json` ergänzen und in `settings.json` bei `defaultModel` eintragen.
Pi rechnet mit 64.000 Token Kontext. Hast du in Ollama mehr eingestellt, trag denselben Wert in `models.json` bei `contextWindow` ein.

## Aufräumen
Container-Abbilder und Speicher findest du in Docker Desktop unter „Images“ und „Volumes“, die Namen beginnen mit `pi-sicher`.
