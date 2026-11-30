#!/usr/bin/env python3
"""Confronto tra il manoscritto dell'Overture del Messiah e la nostra lettura.

Uso (dalla radice):  python3 strumenti/confronto_manoscritto.py
Scrive docs/revisione/messiah-manoscritto-confronto.pdf

Per ogni rigo del manoscritto mette, dall'alto in basso:
  1. il ritaglio della pagina (con tutto quello che c'e' scritto a matita);
  2. le stesse battute incise dalla nostra lettura, ALL'ALTEZZA SCRITTA come nel
     manoscritto, tre voci a colori (alto rosso, medio blu, basso verde), con il
     layer delle diteggiature e delle annotazioni (dita/manoscritto.ly);
  3. per ogni battuta: le diteggiature e le parole lette dal primo lettore, le
     sue osservazioni, e le correzioni del secondo lettore.
Le fasce dei righi sono misurate a mano sulle quattro pagine (vedi PAGINE).
Richiede poppler (pdftoppm), LilyPond e Pillow.
"""
import os, re, subprocess, sys, tempfile, textwrap
from PIL import Image, ImageDraw, ImageFont, ImageOps

BRANO = "brani/messiah-overture"
MS = BRANO + "/fonti/manoscritto/"
LY = BRANO + "/music/manoscritto.ly"
DITA = BRANO + "/dita/manoscritto.ly"
OUT = "docs/revisione/messiah-manoscritto-confronto.pdf"
FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONTB = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"


def bande(centri, sopra=52, sotto=50):
    return [(c - sopra, c + sotto) for c in centri]

# Per ogni pagina: file, margini orizzontali (per mille), fasce verticali dei
# righi (per mille dell'altezza), battute di ogni rigo (sezione, da, a).
PAGINE = [
    dict(file="Messiah Overture for guitar-1.pdf", x=(20, 995), nome="Pagina 1, Grave",
         righi=[(235, 445), (425, 625), (600, 890)],
         battute=[("G", 1, 4), ("G", 5, 8), ("G", 9, 12)],
         extra=dict(box=(830, 85, 995, 235), testo="In alto a destra, sopra il primo rigo (il riquadro col titolo non e' riportato):")),
    dict(file="Messiah Overture for guitar-2.pdf", x=(55, 935), nome="Pagina 2, Allegro",
         righi=[(55, 165)] + bande([185, 255, 330, 400, 470, 545, 620, 690, 760, 832, 900]),
         battute=[("A", a, b) for a, b in ((1, 4), (5, 7), (8, 10), (11, 13), (14, 16), (17, 19),
                                             (20, 23), (24, 26), (27, 29), (30, 32), (33, 36), (37, 39))]),
    dict(file="Messiah Overture for guitar-3.pdf", x=(75, 925), nome="Pagina 3, Allegro",
         righi=bande([150, 222, 292, 362, 432, 500, 570, 640, 705, 775, 845], 50, 48),
         battute=[("A", a, b) for a, b in ((40, 42), (43, 45), (46, 48), (49, 51), (52, 54), (55, 57),
                                             (58, 61), (62, 64), (65, 68), (69, 71), (72, 74))],
         avvisi={6: "La battuta 61 comincia in fondo a questo rigo e finisce all'inizio del successivo.",
                 7: "Il rigo comincia con la seconda meta' della battuta 61 (incisa nel rigo sopra)."}),
    dict(file="Messiah Overture for guitar-4.pdf", x=(100, 915), nome="Pagina 4, Allegro",
         righi=[(98, 198), (175, 272), (245, 345), (325, 405)],
         battute=[("A", 75, 77), ("A", 78, 80), ("A", 81, 84), ("A", 85, 85)]),
]


def leggi_letture():
    """dita e osservazioni del primo lettore, per battuta."""
    d = {}
    for f in ("lettura-pagine-1-2.txt", "lettura-pagine-3-4.txt"):
        cur = None
        for riga in open(MS + f, encoding="utf-8"):
            m = re.match(r"^%([GA])(\d+)\b", riga)
            if m:
                cur = (m.group(1), int(m.group(2))); d[cur] = {}
                continue
            m = re.match(r"^(dita|note):\s*(.*?)\s*$", riga)
            if m and cur:
                d[cur][m.group(1)] = m.group(2)
    return d


def leggi_ly(percorso=LY, suffisso=""):
    testo = open(percorso, encoding="utf-8").read()
    voci = {}
    for sez, pref in (("G", "msGrave"), ("A", "msAllegro")):
        for v in ("Alto", "Medio", "Basso"):
            i = testo.index("\n" + pref + v + suffisso + " = {"); j = testo.index("\n}", i)
            for m in re.finditer(r"\n    %(\d+)\n    ([^\n]*)", testo[i:j]):
                riga, _, nota = m.group(2).partition("|")
                voci[(sez, int(m.group(1)), v)] = (riga.strip(), nota.strip().lstrip("% ").strip())
    return voci


def incidi(voci, dita, sez, da, a, tmp, k):
    colori = {"Alto": "red", "Medio": "blue", "Basso": "darkgreen"}
    ordine = {"Alto": "\\voiceOne", "Medio": "\\voiceThree", "Basso": "\\voiceTwo"}
    ly = '\\version "2.24.0"\n\\language "italiano"\n\\include "%s/lib/opzioni.ly"\n\\include "%s/lib/chitarra.ly"\n' % (os.getcwd(), os.getcwd())
    ly += "\\paper { indent = 0 tagline = ##f line-width = 180\\mm ragged-right = ##f }\n"
    for v in ("Alto", "Medio", "Basso"):
        note, segni = [], []
        for n in range(da, a + 1):
            b = voci[(sez, n, v)][0]
            if n == a:
                b = re.sub(r"~(\s*)$", r"\1", b).replace("~>", ">")
            note.append(b + " |")
            segni.append(dita.get((sez, n, v), ("s1", ""))[0] + " |")
        ly += "cfr%s = { \\key mi \\minor \\time 4/4 %s }\n" % (v, "\n  ".join(note))
        ly += "cfr%sDita = { %s }\n" % (v, "\n  ".join(segni))
    ly += "\\score { \\new Staff <<\n"
    for v in ("Alto", "Medio", "Basso"):
        ly += ("  \\new Voice { %s \\set Score.currentBarNumber = #%d "
               "\\override NoteHead.color = #%s \\override Stem.color = #%s \\override Beam.color = #%s "
               "\\voce \"cfr%s\" }\n") % (ordine[v], da, colori[v], colori[v], colori[v], v)
    ly += ">> \\layout { \\context { \\Score \\override BarNumber.break-visibility = ##(#t #t #t) \\override BarNumber.font-size = #1 } } }\n"
    f = os.path.join(tmp, "s%d.ly" % k); open(f, "w", encoding="utf-8").write(ly)
    r = subprocess.run(["lilypond", "-dno-point-and-click", "--png", "-dcrop", "-dresolution=170", "-o", os.path.join(tmp, "s%d" % k), f],
                       capture_output=True, text=True)
    p = os.path.join(tmp, "s%d.cropped.png" % k)
    if r.returncode or not os.path.exists(p):
        sys.exit("LilyPond: rigo %d (%s %d-%d)\n%s" % (k, sez, da, a, r.stderr[-1500:]))
    return Image.open(p).convert("RGB")


def main():
    letture, voci = leggi_letture(), leggi_ly()
    dita = leggi_ly(DITA, "Dita") if os.path.exists(DITA) else {}
    W, H, M = 1654, 2339, 70            # A4 a 200 dpi
    ft = ImageFont.truetype(FONTB, 34); fb = ImageFont.truetype(FONTB, 24)
    fn = ImageFont.truetype(FONT, 20); fs = ImageFont.truetype(FONT, 17); fsb = ImageFont.truetype(FONTB, 17)
    pagine = []

    def nuova():
        p = Image.new("RGB", (W, H), "white")
        return p, ImageDraw.Draw(p), M

    pag, d, y = nuova()
    d.text((M, y), "Messiah, Overture: il manoscritto e la nostra lettura", font=ft, fill="black"); y += 54
    intro = [
        "Per ogni rigo: sopra il manoscritto del maestro M. Vercesi, sotto le stesse battute come le abbiamo lette, all'altezza",
        "scritta (alto rosso, medio blu, basso verde), poi battuta per battuta le diteggiature e le parole lette e i dubbi.",
        "«dita» e «lettore 1» sono le note del primo lettore, in inglese come le ha scritte; «CORRETTO» e' il secondo lettore.",
        "Dita, corde, barre' e parole a matita sono incisi sulle note (layer dita/manoscritto.ly): letti da UN solo lettore,",
        "con «?» dove incerti. Le note sono controllate da un secondo lettore; nessuno ha ancora suonato niente.",
        "Nel Grave la seconda volta (battuta 13) non e' scritta; la battuta 74 dell'Allegro e' un solo accordo.",
    ]
    for r in intro:
        d.text((M, y), r, font=fn, fill=(40, 40, 40)); y += 28
    y += 16

    with tempfile.TemporaryDirectory() as tmp:
        k = 0
        for P in PAGINE:
            src = os.path.join(tmp, "pag")
            subprocess.run(["pdftoppm", "-r", "220", "-png", "-singlefile", MS + P["file"], src], check=True)
            foto = Image.open(src + ".png").convert("RGB")
            fw, fh = foto.size
            for i, ((y0, y1), (sez, da, a)) in enumerate(zip(P["righi"], P["battute"])):
                k += 1
                rit = foto.crop((fw * P["x"][0] // 1000, fh * y0 // 1000, fw * P["x"][1] // 1000, fh * y1 // 1000))
                rit = ImageOps.autocontrast(rit, cutoff=1)
                la = W - 2 * M
                rit = rit.resize((la, int(rit.height * la / rit.width)))
                inc = incidi(voci, dita, sez, da, a, tmp, k)
                lb = min(la, int(inc.width * 0.95)); inc = inc.resize((lb, int(inc.height * lb / inc.width)))
                # testo delle battute
                righe = []
                for n in range(da, a + 1):
                    L = letture.get((sez, n), {})
                    righe.append((fsb, (0, 0, 0), "Battuta %d" % n))
                    for t in textwrap.wrap("dita: " + L.get("dita", "(niente)"), 170):
                        righe.append((fs, (0, 60, 130), "   " + t))
                    for t in textwrap.wrap("lettore 1: " + L.get("note", ""), 170):
                        righe.append((fs, (90, 90, 90), "   " + t))
                    for v in ("Alto", "Medio", "Basso"):
                        nota = voci[(sez, n, v)][1]
                        if nota:
                            for t in textwrap.wrap("CORRETTO, %s: %s" % (v.lower(), nota), 165):
                                righe.append((fsb, (170, 0, 0), "   " + t))
                avviso = P.get("avvisi", {}).get(i)
                extra = P.get("extra") if i == 0 else None
                ex = None
                if extra:
                    x0, yy0, x1, yy1 = extra["box"]
                    ex = ImageOps.autocontrast(foto.crop((fw * x0 // 1000, fh * yy0 // 1000, fw * x1 // 1000, fh * yy1 // 1000)), cutoff=1)
                    ex = ex.resize((int(ex.width * 0.6), int(ex.height * 0.6)))
                alt = 40 + rit.height + 10 + inc.height + 12 + 23 * len(righe) + 30 + (30 if avviso else 0) + ((ex.height + 40) if ex else 0)
                if y + alt > H - M and y > M + 10:
                    pagine.append(pag); pag, d, y = nuova()
                nome = "%s, rigo %d: %s %d-%d" % (P["nome"], i + 1, "Grave" if sez == "G" else "Allegro", da, a)
                d.text((M, y), nome, font=fb, fill=(0, 70, 140)); y += 36
                if ex:
                    d.text((M, y), extra["testo"], font=fs, fill=(40, 40, 40)); y += 26
                    pag.paste(ex, (M, y)); y += ex.height + 12
                if avviso:
                    d.text((M, y), avviso, font=fsb, fill=(170, 0, 0)); y += 28
                pag.paste(rit, (M, y)); y += rit.height + 10
                pag.paste(inc, (M, y)); y += inc.height + 12
                for font, col, t in righe:
                    if y + 23 > H - M:
                        pagine.append(pag); pag, d, y = nuova()
                    d.text((M, y), t, font=font, fill=col); y += 23
                y += 10
                d.line([M, y, W - M, y], fill=(190, 190, 190), width=2); y += 20
    pagine.append(pag)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    pagine[0].save(OUT, save_all=True, append_images=pagine[1:], resolution=200, quality=80)
    print("scritto", OUT, "pagine", len(pagine), "righi", k)
    if len(sys.argv) > 1:
        for n in sys.argv[2:]:
            pagine[int(n) - 1].resize((W // 2, H // 2)).save(os.path.join(sys.argv[1], "cfr-%s.png" % n))


if __name__ == "__main__":
    main()
