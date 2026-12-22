# Einstellungen: DeepSeek V4.1 Flash und Mistral 5 Nano in oMLX

Gerät: MacBook Pro M5 Max mit 128 GB RAM. Programm: oMLX 0.8.7 (kostenlos, https://omlx.ai).

## DeepSeek V4.1 Flash

| Einstellung | Wert |
|---|---|
| Fassung | [`Jundot/DeepSeek-V4.1-Flash-1214-oQ2h-ngram-mtp`](https://huggingface.co/Jundot/DeepSeek-V4.1-Flash-1214-oQ2h-ngram-mtp), komprimiert vom Entwickler von oMLX |
| Größe auf der SSD | 393 GB, davon rund 203 GB Nachschlagetabellen (Engram) |
| Komprimierung | im Schnitt 2,7 Bit je Zahlenwert, ohne die Nachschlagetabellen gerechnet |
| Experten auf die SSD auslagern (`moe_expert_offload_enabled`) | an |
| Anteil der Experten im Arbeitsspeicher (`moe_expert_offload_resident_fraction`) | 0,40 |
| Nachschlagetabellen auf der SSD lassen (`deepseek_v41_engram_ssd_offload`) | an |
| MTP (schlägt mehrere Wortstücke auf einmal vor, macht das Schreiben schneller) | an |
| Temperatur / top_p | 1,0 / 1,0 |
| Nachdenkstufe | Voreinstellung |
| Obergrenze je Antwort | 65.536 Token |

Wie viel Arbeitsspeicher welcher Anteil kostet, gemessen an einer Bauaufgabe mit 2.000 Token Ausgabe:

| Anteil im Arbeitsspeicher | Belegt | Tempo |
|---|---:|---:|
| 25 % | 58 GB | 15,8 Token pro Sekunde |
| 40 % (im Test) | 82 GB | 18,3 Token pro Sekunde |
| 50 % | oMLX lehnt den Start mit Fehler 507 ab | nicht messbar |

Im Test selbst lag das Tempo im Median bei rund 21 Token pro Sekunde. Willst du neben DeepSeek noch arbeiten, nimm 25 %.

DeepSeek selbst empfiehlt für V4.1 Flash (Fassung 1214) eine Obergrenze von mindestens 256.000 Token je Antwort. Im Test galten für beide Modelle 65.536, eine von drei Schneekugeln ist daran
gescheitert.

## Mistral 5 Nano

| Einstellung | Wert |
|---|---|
| Fassung | Vorabversion (Preview) vom 17.12.2026, von mir mit oMLX auf 4 Bit verkleinert (oQ4e) |
| Belegter Arbeitsspeicher | rund 54 GB |
| MTP | an |
| Temperatur / top_p / min_p | 1,0 / 1,0 / 0,005 |
| Nachdenkstufe | high |
| Obergrenze je Antwort | 65.536 Token |

Wie du Mistral 5 Nano auf dem Mac einrichtest, zeigt das Video zu Folge 018: https://youtu.be/2l_nuCa31EY

## Bevor du DeepSeek lädst

- Plane rund 450 GB freien Platz auf der SSD ein.
- Getestet ist nur ein Mac mit 128 GB RAM.
- Die Nachdenkstufen waren nicht gleich: Mistral 5 Nano lief auf „high“, DeepSeek in der Voreinstellung.
