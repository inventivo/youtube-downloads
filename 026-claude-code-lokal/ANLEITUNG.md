# Claude Code mit lokalem Modell: Einstellungsdatei

Stand 24.12.2026, getestet auf dem Mac mit Claude Code 2.1.358 und Ollama 0.40.21. Nötig ist mindestens Claude Code 2.1.314 (prüfen mit `claude --version`). Anthropic unterstützt Claude Code mit fremden Modellen offiziell nicht.

## Einrichten

1. Einen eigenen Projektordner anlegen und im Terminal dorthin wechseln. Der Pfad darf kein `*`, `?` oder `[` enthalten, sonst greift die Lesesperre für Befehle nicht. Nimm nie deinen Benutzerordner: Dann wäre alles darin freigegeben, und die Datei würde für alle deine Projekte gelten.
2. Im Projektordner den Unterordner `.claude` anlegen: `mkdir -p .claude`
3. Die Datei `settings.json` aus diesem Paket dort hineinlegen. Liegt dort schon eine, nicht überschreiben, sondern die Einträge ergänzen. Eine vorhandene `settings.local.json` hat Vorrang.
4. Starten: `ollama launch claude`. Unten muss `manual mode on` stehen. Meldet Claude Code „Settings Error“, abbrechen und die Datei neu laden, sonst fehlt der Schutz.

## Was die Datei tut

- Claude Code startet mit Nachfragen, der Auto-Modus ist aus.
- Deine Dateien außerhalb des Projektordners sind gesperrt, zum Lesen und zum Schreiben. Das gilt für den ganzen Benutzerordner und für externe Laufwerke. Ausnahmen laut Anthropic: Teile von `~/.claude` und die Git-Konfiguration bleiben lesbar.
- Die Sandbox ist an, damit gelten die Sperren auch für Befehle, die Claude Code im Terminal ausführt.
- Nutzungsdaten und die Suche nach Updates sind aus. Updates musst du dann selbst einspielen.

## Was die Datei nicht tut

- Sie sperrt nicht das Internet. Lehne Netzabfragen ab, die du nicht kennst. Einige Seiten mit Dokumentation ruft Claude Code ohne Nachfrage ab.
- Ordner für temporäre Dateien (`/private/tmp`) und Systemordner bleiben für Befehle lesbar. Leg dort nichts Vertrauliches ab.
- Hooks und lokale MCP-Server laufen außerhalb der Sandbox, Befehle, die du selbst mit `!` eingibst, können es auch. Öffne damit keine fremden Projekte, denen du nicht vertraust.
- Frühere Freigaben, die du Claude Code dauerhaft erteilt hast, gelten weiter.
- Passwörter in Umgebungsvariablen sind nicht geschützt.
- Die Sandbox ist laut Anthropic keine echte Sicherheitsgrenze.

Unter Windows läuft die Datei nur mit WSL2. Unter Linux und WSL2 vorher `bubblewrap` und `socat` installieren. Getestet habe ich nur den Mac.

Arbeite mit Kopien, nie mit deinen einzigen Originalen.
