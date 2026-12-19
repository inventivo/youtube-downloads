# Auftrag: Prüfskript für einen Modellvergleich

Schreibe pruefen.py.

Spezifikation der zu prüfenden Funktion steht in aufgabe.txt im selben Ordner (slugify_de). Das Skript:
- nimmt einen Pfad zu einer Textdatei mit einer Modellantwort, extrahiert den Python-Code (Codeblock ```python … ``` oder, falls keiner, den ganzen Text; Denkteile zwischen <think> und </think> vorher entfernen),
- führt ihn in einem eigenen Python-Prozess mit Zeitlimit 10 s aus (python3 -I, kein Netz nötig), importiert `slugify_de`,
- prüft 20 eigene Testfälle, die die Spezifikation vollständig abdecken (Umlaute groß und klein, ß, Akzente, Ziffern, mehrere Sonderzeichen in Folge, führende und schließende Sonderzeichen, leere Eingabe, nur Sonderzeichen, Länge genau 60, Kürzung an Bindestrich-Grenze, Kürzung ohne Bindestrich im Text),
- gibt je Fall „ok“ oder „fehler: erwartet … erhalten …“ und am Ende „bestanden X/20“ aus, Exit 0 immer.
Teste das Skript mit einer eigenen Referenzlösung (20/20) und einer absichtlich fehlerhaften Lösung. Lege beide Testdateien unter `selbsttest/` ab.
