#!/bin/bash
# Legt ein frisches Testprojekt "rechnungen-demo" an: 12 Rechnungen als Textdateien, Git-Repo, Aufgabe.
# Aufruf: bash testprojekt_anlegen.sh <zielordner>   (Beispiel: bash testprojekt_anlegen.sh ~/rechnungen-demo)
# Benötigt macOS (date -j) und git. Der Zielordner darf noch nicht existieren.
set -euo pipefail
Z="${1:?Zielordner fehlt}"
if [ -e "$Z" ]; then echo "Abbruch: $Z gibt es schon. Bitte einen neuen Ordnernamen wählen." >&2; exit 1; fi
mkdir -p "$Z/rechnungen"
cd "$Z"
i=0
for zeile in \
  "Stadtwerke|2026-09-03|84,20" "Telekom|2026-09-15|39,95" "Bürobedarf Klein|2026-09-28|127,40" \
  "Stadtwerke|2026-10-02|84,20" "Telekom|2026-10-15|39,95" "Druckerei Weiß|2026-10-21|312,00" \
  "Stadtwerke|2026-11-04|91,10" "Telekom|2026-11-15|39,95" "Hosting Nord|2026-11-30|18,90" \
  "Stadtwerke|2026-12-02|91,10" "Telekom|2026-12-15|39,95" "Bürobedarf Klein|2026-12-09|64,75"; do
  IFS='|' read -r firma datum betrag <<< "$zeile"
  i=$((i+1))
  # Dateiname verrät das Datum absichtlich nicht
  printf 'RECHNUNG\nAbsender: %s\nRechnungsdatum: %s\nBetrag: %s EUR\n' "$firma" "$(date -j -f %Y-%m-%d "$datum" +%d.%m.%Y)" "$betrag" \
    > "rechnungen/scan_$(printf %03d $((i*7 % 100)))_$i.txt"
done
cat > AUFGABE.md <<'EOF'
Schreib ein Python-Skript sortiere.py. Es liest alle Rechnungen im Ordner rechnungen,
findet das Rechnungsdatum in der Datei und verschiebt jede Rechnung in einen Unterordner
nach Monat, zum Beispiel rechnungen/2026-09. Danach gibt es je Monat die Summe der Beträge aus.
Teste das Skript und zeig mir die Ausgabe.
EOF
git init -q .
git -c user.name=demo -c user.email=demo@example.invalid add -A
git -c user.name=demo -c user.email=demo@example.invalid commit -qm "Rechnungen"
echo "ok $Z"
