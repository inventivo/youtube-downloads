#!/bin/bash
# Startet Pi in einem Container. Von deinen Dateien sieht Pi nur den Ordner, in dem du gerade stehst.
set -euo pipefail

PAKET="$(cd -P "$(dirname "$0")" && pwd -P)"
PROJEKT="$(pwd -P)"

stopp() { echo "Stopp: $1" >&2; exit 1; }

# 1. Zu große oder heikle Ordner ablehnen
ordner="$HOME"
while :; do
  [ "$PROJEKT" -ef "$ordner" ] && stopp "Hier würde Pi zu viel sehen. Wechsle in einen eigenen Projektordner."
  [ "$ordner" = / ] && break
  ordner="$(dirname "$ordner")"
done
for name in Desktop Documents Downloads Library Movies Music Pictures; do
  [ "$PROJEKT" -ef "$HOME/$name" ] && stopp "Nimm bitte einen Unterordner, nur für dieses Projekt."
done
ordner="$PROJEKT"; im_home=0
while [ "$ordner" != / ]; do
  [ "$ordner" -ef "$HOME/Library" ] && stopp "Hier liegen App-Daten und Passwörter."
  eltern="$(dirname "$ordner")"
  if [ "$eltern" -ef "$HOME" ]; then
    im_home=1
    case "$(basename "$ordner")" in .*) stopp "Hier liegen Einstellungen oder Schlüssel." ;; esac
  fi
  ordner="$eltern"
done
[ "$im_home" = 1 ] || stopp "Leg deinen Projektordner bitte in deinem Benutzerordner an."
ordner="$PAKET"
while [ "$ordner" != / ]; do
  [ "$ordner" -ef "$PROJEKT" ] && stopp "Hier liegt pi-sicher selbst. Wechsle in deinen Projektordner."
  ordner="$(dirname "$ordner")"
done
ordner="$PROJEKT"
while [ "$ordner" != / ]; do
  [ "$ordner" -ef "$PAKET" ] && stopp "Dein Projekt darf nicht im Ordner pi-sicher liegen."
  ordner="$(dirname "$ordner")"
done
case "$PROJEKT" in *:*) stopp "Der Ordnername darf keinen Doppelpunkt enthalten." ;; esac

# 2. Stand mit Git gesichert? Ohne eigenen Git-Ordner könnte Pi selbst einen anlegen, dessen Hooks später dein Mac ausführt
GIT="$PROJEKT/.git"
if [ -L "$GIT" ] || [ ! -d "$GIT" ] || [ -L "$GIT/config" ] || [ ! -f "$GIT/config" ] || [ -L "$GIT/hooks" ] \
   || ! git -C "$PROJEKT" rev-parse --verify --quiet HEAD >/dev/null 2>&1; then
  stopp "Sichere zuerst deinen Stand, hier im Projektordner:
  git init
  git add .
  git commit --allow-empty -m \"Stand vor Pi\""
fi

# Was Pi ändern kann, darf dein Mac später nicht über Git ausführen: keine Git-Ordner in Unterordnern, keine Hooks aus dem Projekt
fremde() { find "$PROJEKT" -mindepth 2 -iname .git -not -path "$GIT/*" 2>/dev/null; }
if ! FREMD="$(fremde)" || [ -n "$FREMD" ]; then
  stopp "Im Projekt liegen weitere Git-Ordner oder gesperrte Ordner. Nimm ein Projekt ohne sie."
fi
HOOKS="$(git -C "$PROJEKT" config --type=path --get core.hooksPath || true)"
case "$HOOKS" in "$PROJEKT"|"$PROJEKT"/*|[!/]*) stopp "Dein Projekt führt eigene Git-Hooks aus, die Pi ändern könnte. Nimm eine Kopie ohne sie." ;; esac
if [ -d "$GIT/hooks" ] && [ -n "$(find "$GIT/hooks" -type l)" ]; then
  stopp "Dein Projekt führt eigene Git-Hooks aus, die Pi ändern könnte. Nimm eine Kopie ohne sie."
fi

# 3. Läuft Docker?
docker info >/dev/null 2>&1 || stopp "Bitte starte zuerst Docker Desktop."

# 4. Container bauen, falls er fehlt oder sich eine Paketdatei geändert hat
kurz() { shasum -a 256 | cut -c1-12; }
STAND="$(cat "$PAKET/Dockerfile" "$PAKET/models.json" "$PAKET/settings.json" | kurz)"
ABBILD="pi-sicher:$STAND"
docker image inspect "$ABBILD" >/dev/null 2>&1 || docker build -t "$ABBILD" "$PAKET"

# 5. Jedes Projekt bekommt einen eigenen Speicher für Pi. Den Git-Ordner kann Pi nur lesen: So bleibt dein Stand erhalten,
#    und Pi kann dort nichts ablegen, was dein Mac später mit Git ausführt
SPEICHER="pi-sicher-$(printf '%s' "$PROJEKT" | kurz)-$STAND"

TERMINAL=(-i)
[ -t 0 ] && [ -t 1 ] && TERMINAL=(-it)

ergebnis=0
docker run --rm "${TERMINAL[@]}" \
  --cap-drop=ALL --security-opt=no-new-privileges --pids-limit=512 \
  -v "$PROJEKT:/workspace" \
  -v "$GIT:/workspace/.git:ro" \
  -v "$SPEICHER:/home/node/.pi/agent" \
  "$ABBILD" "$@" || ergebnis=$?

# 6. Hat Pi weitere Git-Ordner angelegt? Sie können Befehle für deinen Mac enthalten
if ! FREMD="$(fremde)" || [ -n "$FREMD" ]; then
  echo "Achtung: Pi hat weitere Git-Ordner oder gesperrte Ordner hinterlassen. Lösche sie, bevor du Git benutzt:" >&2
  printf '%s\n' "$FREMD" | LC_ALL=C tr -d '\000-\011\013-\037\177' >&2
fi
exit "$ergebnis"
