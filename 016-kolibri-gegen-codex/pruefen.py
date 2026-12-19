#!/usr/bin/env python3
"""Prüft eine Modellantwort mit slugify_de, ausschließlich mit der Standardbibliothek.

Aufruf: python3 /absoluter/pfad/pruefen.py /absoluter/pfad/antwort.txt
Ohne Bindestrich im überlangen Wort gilt als Rückfall die harte 60-Zeichen-Grenze.
python3 -I isoliert nur Python-Importpfade. Keine Sandbox: Der fremde Code läuft mit deinen vollen Benutzerrechten
und könnte auch das Ergebnis fälschen. Nur Code prüfen, den du gelesen hast.
"""

import json
from pathlib import Path
import re
import signal
import subprocess
import sys
import tempfile


CASES = (
    ("Umlaute klein", "ä ö ü", "ae-oe-ue"),
    ("Umlaute groß", "Ä Ö Ü", "ae-oe-ue"),
    ("Eszett", "Straße weiß Fuß", "strasse-weiss-fuss"),
    ("Akzente", "Café garçon déjà piñata", "cafe-garcon-deja-pinata"),
    ("Akzente groß", "ÉCOLE ÇA À Ô", "ecole-ca-a-o"),
    ("Kleinschreibung", "HALLo WeLT", "hallo-welt"),
    ("Ziffern", "Artikel 0123456789 Version 2", "artikel-0123456789-version-2"),
    ("Sonderzeichenfolge", "eins!?/@#$%&*+=zwei", "eins-zwei"),
    ("Sonderzeichen außen", "!!! Hallo Welt ???", "hallo-welt"),
    ("Leer", "", ""),
    ("Nur Sonderzeichen", " !?_-\t\n💡 ", ""),
    ("Leerraum", " eins\t\n  zwei\r\ndrei ", "eins-zwei-drei"),
    ("Bindestriche und Unterstriche", "a---b___c", "a-b-c"),
    ("Unicode als Trenner", "abc猫💡def", "abc-def"),
    ("Genau 60 Zeichen", "a" * 29 + "-" + "b" * 30, "a" * 29 + "-" + "b" * 30),
    ("Kürzung im Wort", "a" * 25 + "-" + "b" * 25 + "-" + "c" * 20,
     "a" * 25 + "-" + "b" * 25),
    ("Bindestrich auf Position 60", "a" * 59 + "-" + "b" * 10, "a" * 59),
    ("Bindestrich direkt nach Position 60", "a" * 30 + "-" + "b" * 29 + "-ende",
     "a" * 30 + "-" + "b" * 29),
    ("Kürzung ohne Bindestrich", "x" * 75, "x" * 60),
    ("Länge nach Umlautersetzung", "ä" * 31, "ae" * 30),
)

# Ergebnisse laufen separat von beliebigen Ausgaben der eingelesenen Antwort.
WORKER = r'''
import importlib.util
import json
import sys

source, cases_path, results_path = sys.argv[1:]
with open(cases_path, encoding="utf-8") as file:
    cases = json.load(file)
with open(results_path, "w", encoding="utf-8", buffering=1) as results:
    def record(value):
        results.write(json.dumps(value, ensure_ascii=True) + "\n")
    try:
        spec = importlib.util.spec_from_file_location("modellantwort", source)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        function = getattr(module, "slugify_de")
        if not callable(function):
            raise TypeError("slugify_de ist nicht aufrufbar")
    except BaseException as error:
        record({"import_error": type(error).__name__ + ": " + str(error)[:500]})
    else:
        for label, value, expected in cases:
            try:
                actual = function(value)
                if isinstance(actual, str):
                    record({"value": actual[:1000], "ok": actual == expected})
                else:
                    record({"error": "Rückgabetyp " + type(actual).__name__})
            except BaseException as error:
                record({"error": type(error).__name__ + ": " + str(error)[:500]})
'''


def extract_code(answer):
    answer = re.sub(r"<think>.*?</think>", "", answer, flags=re.DOTALL | re.IGNORECASE)
    blocks = re.findall(r"^[ \t]*```python[ \t]*\r?\n(.*?)^[ \t]*```[ \t]*$",
                        answer, flags=re.MULTILINE | re.DOTALL | re.IGNORECASE)
    return "\n\n".join(blocks) if blocks else answer


def evaluate(answer_path):
    code = extract_code(Path(answer_path).read_text(encoding="utf-8-sig"))
    with tempfile.TemporaryDirectory(prefix="slugify-pruefung-") as directory:
        root = Path(directory)
        source = root / "modellantwort.py"
        cases_path = root / "faelle.json"
        results_path = root / "ergebnisse.jsonl"
        source.write_text(code, encoding="utf-8")
        cases_path.write_text(json.dumps(CASES), encoding="utf-8")
        process = subprocess.Popen(
            ["python3", "-I", "-c", WORKER, str(source), str(cases_path), str(results_path)],
            cwd=root, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL, start_new_session=True,
        )
        reason = None
        try:
            process.wait(timeout=10)
            if process.returncode:
                reason = f"Prozessabbruch (Exit {process.returncode})"
        except subprocess.TimeoutExpired:
            reason = "Zeitlimit von 10 s überschritten"
        finally:
            # Vom Antwortcode gestartete Kindprozesse beenden, soweit sie in der Prozessgruppe bleiben.
            try:
                import os
                os.killpg(process.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            process.wait()
        rows = []
        if results_path.exists():
            for line in results_path.read_text(encoding="utf-8").splitlines():
                try:
                    rows.append(json.loads(line))
                except json.JSONDecodeError:
                    reason = reason or "Unvollständiges Prozessergebnis"
        if rows and "import_error" in rows[0]:
            reason = rows[0]["import_error"]
            rows = []
        return rows, reason


def main():
    try:
        if len(sys.argv) != 2:
            raise ValueError("Aufruf: pruefen.py PFAD_ZUR_ANTWORT.txt")
        rows, reason = evaluate(sys.argv[1])
    except Exception as error:
        rows, reason = [], f"{type(error).__name__}: {error}"
    passed = 0
    for index, (label, _, expected) in enumerate(CASES):
        row = rows[index] if index < len(rows) else {}
        if row.get("ok") is True:
            passed += 1
            print(f"{index + 1:02d} {label}: ok")
        else:
            actual = repr(row["value"]) if "value" in row else row.get("error", reason or "kein Ergebnis")
            print(f"{index + 1:02d} {label}: fehler: erwartet {expected!r} erhalten {actual}")
    print(f"bestanden {passed}/20")
    return 0


if __name__ == "__main__":
    sys.exit(main())
