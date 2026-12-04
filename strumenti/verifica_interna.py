#!/usr/bin/env python3
"""Una voce interna sta sotto le dita insieme al canto e al basso?

Uso (dalla radice):
  python3 strumenti/verifica_interna.py FILE.ly CANTO INTERNA BASSO --da 39 --a 56

FILE.ly ha una variabile per voce, una battuta per riga, ogni battuta preceduta
da un commento col suo numero (%39). Le tre voci devono essere a note singole
(niente accordi <...>), in altezze assolute e nomi italiani.
Per ogni battuta dell'intervallo controlla, istante per istante:
  - che ogni nota stia sulla tastiera (accordatura normale);
  - che l'interna non salga sopra il canto e non scenda sotto il basso;
  - che interna e canto, e interna e basso, si possano prendere insieme
    (corde diverse, al massimo 4 tasti di distanza, o una corda a vuoto);
  - che le tre note insieme abbiano una diteggiatura possibile.
Stampa "N OK" oppure i problemi. E' un controllo meccanico: dice che le note si
possono prendere, non che il passo si suoni bene a tempo.
Esce con 1 se almeno una battuta ha problemi.
"""
import argparse, itertools, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import suonabile as S


def battute(testo, nome):
    i = testo.index("\n" + nome + " = {")
    j = testo.index("\n}", i)
    righe = testo[i:j].split("\n")
    d = {}
    for k, r in enumerate(righe):
        m = re.match(r"\s*%(\d+)\s*$", r)
        if m and k + 1 < len(righe):
            d[int(m.group(1))] = righe[k + 1].split("|")[0].strip()
    return d


def pulita(riga):
    """toglie legature, staccati e simili, che al controllo non servono."""
    riga = re.sub(r"[~()]", "", riga)
    riga = re.sub(r"-[.>\-_^+!]", "", riga)
    return riga


def tripla(a, b, c):
    for p in itertools.product(S.posizioni(a), S.posizioni(b), S.posizioni(c)):
        if len({x[0] for x in p}) < 3:
            continue
        tasti = [x[1] for x in p if x[1] > 0]
        if not tasti or max(tasti) - min(tasti) <= 4:
            return True
    return False


def controlla(canto, interna, basso):
    t, _ = S.parse(pulita(canto)); i, tot = S.parse(pulita(interna)); b, _ = S.parse(pulita(basso))
    P = []
    if tot != 1:
        P.append("la battuta dell'interna dura %s e non 1" % tot)
    P += ["canto/interna, istante %s: %s (%s)" % p for p in S.problemi(t, i)]
    P += ["interna/basso, istante %s: %s (%s)" % p for p in S.problemi(i, b)]
    for ist in sorted({e[0] for e in t + b + i}):
        v = []
        for voce in (t, i, b):
            x = [e for e in voce if e[0] <= ist < e[0] + e[1] and e[2] is not None]
            v.append(x[0][2] if x else None)
        if None not in v and len(set(v)) == 3 and not tripla(*v):
            P.append("le tre voci insieme, istante %s: nessuna diteggiatura possibile" % ist)
    return P


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("file"); ap.add_argument("canto"); ap.add_argument("interna"); ap.add_argument("basso")
    ap.add_argument("--da", type=int, required=True); ap.add_argument("--a", type=int, required=True)
    a = ap.parse_args()
    testo = open(a.file, encoding="utf-8").read()
    C, I, B = battute(testo, a.canto), battute(testo, a.interna), battute(testo, a.basso)
    male = 0
    for n in range(a.da, a.a + 1):
        if n not in I:
            print(n, "MANCA: nella voce interna non c'e' la battuta %d (commento %%%d e riga)" % (n, n)); male += 1
            continue
        if re.fullmatch(r"[sr]1", I[n]):
            print(n, "vuota")
            continue
        try:
            P = controlla(C[n], I[n], B[n])
        except SystemExit as e:
            P = ["riga non leggibile dal controllo (%s): servono note singole, senza accordi" % e]
        if P:
            male += 1
            print(n, "PROBLEMI")
            for p in P:
                print("    " + p)
        else:
            print(n, "OK")
    sys.exit(1 if male else 0)


if __name__ == "__main__":
    main()
