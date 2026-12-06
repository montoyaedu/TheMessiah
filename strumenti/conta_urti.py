#!/usr/bin/env python3
"""Conta gli urti fra segni di voci diverse nelle edizioni indicate.

Compila ogni edizione con strumenti/urti.ly (che non cambia la partitura) e
stampa una tabella: una riga per edizione, una colonna per tipo di urto.
È un conto meccanico: serve a confrontare due regolazioni della libreria o
a trovare i punti da guardare, non a dire se una pagina si legge bene.

Uso:
  python3 strumenti/conta_urti.py                      # un'edizione per brano
  python3 strumenti/conta_urti.py brani/x/editions/y.ly [...]
  python3 strumenti/conta_urti.py --dove brani/x/editions/y.ly   # elenca i punti
  python3 strumenti/conta_urti.py --json ...
  python3 strumenti/conta_urti.py --soglia=0.45 ...   # soglia piu' larga (di norma 0.25)

«quando» è la battuta e la distanza dal suo inizio in semibrevi: b.31+3/4 è
il quarto tempo della battuta 31 in 4/4. Se un'edizione contiene più brani
(Elijah: Introduzione e Overture) i numeri di battuta ricominciano.
"""
import collections
import json
import os
import re
import subprocess
import sys
import tempfile

RADICE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TIPI = ["codetta-coperta", "trave-testa", "trave-taglio", "trave-trave", "trave-accanto",
        "pausa-sopra", "pausa-vicina", "pausa-lontana"]
PREDEFINITE = [
    "brani/mendelssohn-elijah/editions/elijah.ly",
    "brani/messiah-overture/editions/overture-classica.ly",
    "brani/messiah-overture/editions/overture-manoscritto-bozza.ly",
    "brani/messiah-overture/editions/allegro-bozza.ly",
    "brani/messiah-comfort-ye/editions/comfort-ye-chitarra.ly",
    "brani/smetana-moldava/editions/moldava-due-voci.ly",
    "brani/vivaldi-rv93/editions/rv93-primo-chitarra.ly",
]


def conta(edizione):
    """Restituisce (lista di (tipo, quando), pagine, errore)."""
    with tempfile.TemporaryDirectory() as d:
        r = subprocess.run(
            ["lilypond", "-dno-point-and-click",
             "-dinclude-settings=" + os.path.join(RADICE, "strumenti", "urti.ly"),
             "-I", RADICE, "-o", os.path.join(d, "x"),
             os.path.join(RADICE, edizione)],
            capture_output=True, text=True)
        # senza ancora a inizio riga: LilyPond scrive i suoi messaggi di
        # avanzamento senza andare a capo, e la prima riga dopo ci finisce attaccata
        urti = re.findall(r"URTO (\S+) quando=(\S+)", r.stderr)
        pagine = None
        pdf = os.path.join(d, "x.pdf")
        if os.path.exists(pdf):
            o = subprocess.run(["pdfinfo", pdf], capture_output=True, text=True).stdout
            m = re.search(r"(?m)^Pages:\s+(\d+)", o)
            pagine = int(m.group(1)) if m else None
        strette = len(re.findall(r"over-full page", r.stderr))
        return urti, pagine, strette, r.returncode


def main():
    arg = sys.argv[1:]
    dove = "--dove" in arg
    come_json = "--json" in arg
    for a in arg:
        if a.startswith("--soglia="):
            os.environ["URTI_SOGLIA"] = a.split("=", 1)[1]
    edizioni = [a for a in arg if not a.startswith("--")] or PREDEFINITE
    righe = []
    for e in edizioni:
        urti, pagine, strette, esito = conta(e)
        c = collections.Counter(t for t, _ in urti)
        righe.append({"edizione": e, "pagine": pagine, "pagine_strette": strette,
                      "esito": esito, "urti": {t: c.get(t, 0) for t in TIPI},
                      "punti": urti})
    if come_json:
        json.dump(righe, sys.stdout, ensure_ascii=False, indent=1)
        print()
        return
    print("%-34s %s  pag." % ("edizione", " ".join("%15s" % t for t in TIPI)))
    tot = collections.Counter()
    for r in righe:
        nome = os.path.basename(r["edizione"])[:-3]
        print("%-34s %s  %s%s%s" % (
            nome, " ".join("%15d" % r["urti"][t] for t in TIPI), r["pagine"],
            "  (pagina troppo piena)" if r["pagine_strette"] else "",
            "  ERRORE di compilazione" if r["esito"] else ""))
        tot.update(r["urti"])
        if dove:
            for t, q in r["punti"]:
                print("    %-14s %s" % (t, q))
    print("%-34s %s" % ("totale", " ".join("%15d" % tot[t] for t in TIPI)))


if __name__ == "__main__":
    main()
