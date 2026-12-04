#!/usr/bin/env python3
"""Conta i token spesi dagli agenti di un lavoro a piu' agenti, dai loro registri.

Uso:
  python3 strumenti/conta_token.py CARTELLA_DEI_REGISTRI [CARTELLA...] [--json]

La cartella e' quella in cui l'assistente salva un file agent-*.jsonl per ogni
agente (con accanto un .meta.json che ne da' l'etichetta). Per ogni agente
stampa: assistente usato, velocita', numero di chiamate, strumenti usati,
minuti, token di ingresso, cache scritta, cache letta, token in uscita.
In fondo somma per ramo, cioe' per la parte dell'etichetta dopo i due punti
("lettura:ramo-b" va nel ramo "ramo-b").
Serve per gli esperimenti di confronto (vedi docs/esperimenti/).
"""
import glob, json, os, sys
from datetime import datetime

def agente(f):
    meta = {}
    m = f[:-6] + ".meta.json"
    if os.path.exists(m):
        meta = json.load(open(m))
    visti, tot = set(), dict(input=0, cache_scritta=0, cache_letta=0, output=0, pensiero=0)
    modelli, velocita, strumenti, t0, t1 = set(), set(), 0, None, None
    for riga in open(f):
        try:
            o = json.loads(riga)
        except Exception:
            continue
        ts = o.get("timestamp")
        if ts:
            try:
                t = datetime.fromisoformat(ts.replace("Z", "+00:00"))
                t0 = t if t0 is None else min(t0, t); t1 = t if t1 is None else max(t1, t)
            except Exception:
                pass
        msg = o.get("message")
        if not isinstance(msg, dict):
            continue
        if msg.get("role") == "assistant":
            for c in msg.get("content") or []:
                if isinstance(c, dict) and c.get("type") == "tool_use":
                    strumenti += 1
        u = msg.get("usage")
        if not u or msg.get("id") in visti:
            continue
        visti.add(msg.get("id"))
        tot["input"] += u.get("input_tokens", 0)
        tot["cache_scritta"] += u.get("cache_creation_input_tokens", 0)
        tot["cache_letta"] += u.get("cache_read_input_tokens", 0)
        tot["output"] += u.get("output_tokens", 0)
        tot["pensiero"] += (u.get("output_tokens_details") or {}).get("thinking_tokens", 0)
        if msg.get("model"):
            modelli.add(msg["model"])
        if u.get("speed"):
            velocita.add(u["speed"])
    durata = (t1 - t0).total_seconds() / 60 if t0 and t1 else 0
    return dict(etichetta=meta.get("description", os.path.basename(f)), modelli=sorted(modelli), velocita=sorted(velocita),
                chiamate=len(visti), strumenti=strumenti, minuti=round(durata, 1), **tot)

def main():
    righe = []
    for d in [a for a in sys.argv[1:] if not a.startswith("--")]:
        for f in sorted(glob.glob(os.path.join(d, "agent-*.jsonl"))):
            righe.append(agente(f))
    if "--json" in sys.argv:
        print(json.dumps(righe, ensure_ascii=False, indent=1)); return
    fmt = "%-28s %-22s %-9s %5s %5s %6s %9s %10s %11s %8s"
    print(fmt % ("agente", "modello", "velocita", "chiam", "strum", "min", "input", "cache scr", "cache letta", "output"))
    for r in righe:
        print(fmt % (r["etichetta"][:28], ",".join(r["modelli"])[:22], ",".join(r["velocita"]), r["chiamate"], r["strumenti"], r["minuti"],
                     r["input"], r["cache_scritta"], r["cache_letta"], r["output"]))
    rami = {}
    for r in righe:
        k = r["etichetta"].split(":")[-1]
        x = rami.setdefault(k, dict(input=0, cache_scritta=0, cache_letta=0, output=0, minuti=0, strumenti=0))
        for c in x:
            x[c] += r[c]
    print()
    for k, x in rami.items():
        print("%-12s input %8d  cache scritta %9d  cache letta %10d  output %8d  minuti %6.1f  strumenti %4d" % (
            k, x["input"], x["cache_scritta"], x["cache_letta"], x["output"], x["minuti"], x["strumenti"]))

if __name__ == "__main__":
    main()
