# Folge 015: Lokale KI verstehen, am Modellnamen Qwen4-35B-A3B-oQ8-mtp

Video: https://youtu.be/J_dBAA-xbCE · Messung am 17.12.2026

## Aufbau
- Gerät: MacBook Pro, Apple M5 Max, 128 GB Arbeitsspeicher, macOS 27.2.1
- Programm: Ollama 0.40.21
- Modelle: Qwen 3.5 4B (4 Bit und Original bf16), Qwen 3.5 9B, Qwen 3.8 27B, Qwen 4 35B-A3B, jeweils in Ollamas
  klassischer 4-Bit-Fassung `q4_K_M`
- Gemessen: Download-Größe, Ladezeit, belegter Speicher laut `ollama ps` bei 4.096, 32.768 und 131.072 Token
  Kontextfenster, Lese- und Schreibtempo (Median aus drei Läufen)

## Die Befehle aus dem Video
Einstieg (Kapitel „Wie richte ich das ein?“):
```
ollama run qwen3.5:9b                       # Modell laden und im Terminal chatten
ollama run qwen3.5:4b                       # stattdessen bei 8 GB Arbeitsspeicher
/bye                                        # Chat beenden
ollama ps                                   # geladenes Modell, belegter Speicher (SIZE), Kontextfenster (CONTEXT)
```
Achtung: Mit dem Kurznamen (`qwen3.5:9b`, `qwen3.5:4b`) lädt Ollama auf dem Mac die Apple-Fassung. Die Messwerte unten
gelten für die klassische Fassung; die startest du mit dem vollen Namen (siehe „Kurzname gegen q4_K_M“ weiter unten).

Nachmessen wie im Video:
```
ollama run qwen3.5:4b-q4_K_M                # klassische Fassung des kleinen Modells
ollama run qwen3.8:27b-q4_K_M               # Qwen 3.8 mit 27 Milliarden Parametern
/set parameter num_ctx 4096                 # im Chat: Kontextfenster auf 4.096 Token
/set parameter num_ctx 131072               # im Chat: Kontextfenster auf rund 131.000 Token
ollama show qwen4:35b-a3b-q4_K_M            # Steckbrief des Modells (Parameter, Kontextlänge)
ollama run qwen4:35b-a3b-q4_K_M --verbose   # zeigt nach jeder Antwort das Tempo (eval rate)
```
Nach jedem `/set parameter num_ctx …` eine Frage stellen und dann in einem zweiten Terminal-Fenster `ollama ps`
aufrufen. Dauerhaft für alle Modelle lässt sich das Kontextfenster laut Ollama-Doku mit der Umgebungsvariable
`OLLAMA_CONTEXT_LENGTH` festlegen, zum Beispiel, wenn du Ollama ohne App im Terminal startest (App vorher beenden):
`OLLAMA_CONTEXT_LENGTH=4096 ollama serve`.

## Messwerte
Alle Werte in [messwerte.csv](messwerte.csv), dort in GiB (so zeigt es `ollama ps`) und in GB (so im Video gesprochen).

| Modell (Ollama-Tag) | Datei | belegt bei 4.096 Token | bei 131.072 Token | Schreiben |
|---|---:|---:|---:|---:|
| `qwen3.5:4b-q4_K_M` | 3,3 GB | 3,2 GB | 8,5 GB | 132 Token/s |
| `qwen3.5:4b-bf16` (Original) | 9,3 GB | 8,9 GB | 14,3 GB | 49 Token/s |
| `qwen3.5:9b-q4_K_M` | 6,6 GB | 4,8 GB | 10,2 GB | 78 Token/s |
| `qwen3.8:27b-q4_K_M` | 17,7 GB** | 15,6 GB | 24,6 GB | 25 Token/s |
| `qwen4:35b-a3b-q4_K_M` | 37,0 GB | 21,8 GB* | 22,6 GB* | 58 Token/s |

\* Bei Qwen 4 zählt `ollama ps` nur den Teil, der auf dem Grafikchip liegt. Die Nachschlagetabelle (rund 14 GB der Datei)
liest Ollama nur bei Bedarf von der Platte und zeigt sie nicht an. Laut Ladeprotokoll braucht Qwen 4 bei 131.072 Token
zusätzlich rund 3,5 GB für die Notizen zum Kontextfenster, `ollama ps` zeigt davon nur einen Teil. Plane deshalb die
ganze Datei plus Luft ein.

\** Im Video nenne ich 18 GB, so steht es auf ollama.com. Gemessen sind es 16,5 GiB, also 17,7 GB.

## GiB gegen GB
`ollama ps` und `ollama list` rechnen in GiB (1 GiB = 1,074 GB). 20,3 GiB in `ollama ps` sind also 21,8 GB. Im Video
nenne ich durchgehend GB, deshalb weichen einzelne Zahlen im Bild um ein paar Prozent von der gesprochenen Zahl ab.
Beispiel: Beim kleinen Qwen 3.5 mit großem Kontextfenster zeigt `ollama ps` 12 GiB, gesprochen sind das rund 13 GB.

## Kurzname gegen q4_K_M gegen Apple-Fassung
Gemessen habe ich die klassischen Fassungen mit dem Zusatz `q4_K_M` im Namen. Tippst du auf dem Mac nur den Kurznamen,
zum Beispiel `ollama run qwen3.5:4b`, lädt Ollama inzwischen eine eigene Fassung für Apple-Chips (MLX). Das ist ein anderes
Modell-Paket (auf ollama.com je nach Fassung 3,3 bis 4,0 GB beim 4B und 6,6 bis 7,6 GB beim 9B) und belegt anders viel
Speicher: Das 4B belegte bei mir in der Apple-Fassung mit dem großen Kontextfenster von 262.144 Token gut 4 GB, die
klassische `q4_K_M`-Fassung mit demselben Fenster rund 13 GB (`ollama ps`: 12 GiB). Für die Tabelle oben und die Empfehlungen im Video gelten die
`q4_K_M`-Werte.

## Das Kontextfenster stellt Ollama selbst ein
Ohne eigene Einstellung wählt Ollama das Kontextfenster nach dem Grafikspeicher (laut docs.ollama.com/context-length:
unter 24 GiB 4.096 Token, 24 bis 48 GiB 32.768, ab 48 GiB 262.144). Auf dem Mac kann der Grafikchip nur einen Teil des
Arbeitsspeichers nutzen, die Schwelle liegt also etwas höher als die Zahl auf dem Kaufschild. Auf meinem Mac mit
128 GB waren es 262.144 Token. Weil Ollama den Speicher für das ganze Fenster vorab reserviert, belegt dasselbe Modell dann
deutlich mehr. Was bei dir eingestellt ist, zeigt die Spalte CONTEXT in `ollama ps`.

## Welcher Mac reicht? (abgeleitet aus den Messungen bei 4.096 Token)
| Arbeitsspeicher | Modell | belegt |
|---|---|---:|
| 8 GB | `qwen3.5:4b` | 3,2 GB (knapp, andere Programme schließen) |
| 16 GB | `qwen3.5:9b` | 4,8 GB |
| 32 GB | `qwen3.8:27b` | 15,6 GB |
| 64 GB | `qwen4:35b-a3b` | Datei 37 GB |

Faustregel: neben dem Modell 4 bis 6 GB für macOS und andere Programme einplanen, für längere Texte eine Stufe mehr.
Gemessen habe ich nur auf dem Mac mit 128 GB, die Zeilen für kleinere Macs sind daraus abgeleitet.

## Grenzen
Je Modell eine Messreihe auf einem Gerät. Tempo als Median aus drei warmen Wiederholungen; Ollama kann Eingaben
zwischenspeichern, das beeinflusst besonders das Lesetempo. Speicher laut `ollama ps`, kein gemessener Gesamtverbrauch
des Macs. Der Qualitätsvergleich 4 Bit gegen Original ist eine einzelne Stichprobe (eine Frage), kein Test.
