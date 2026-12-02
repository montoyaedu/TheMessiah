#!/usr/bin/env python3
"""Confronto tra il manoscritto dell'Overture del Messiah e la nostra lettura.

Uso (dalla radice):
  python3 strumenti/confronto_manoscritto.py              # versione di lavoro, con le note dei lettori
  python3 strumenti/confronto_manoscritto.py --maestro    # versione pulita, da condividere
  python3 strumenti/confronto_manoscritto.py --tre        # con la riga della riduzione per pianoforte
  python3 strumenti/confronto_manoscritto.py --solo G4    # prova veloce: solo il rigo che contiene quella
                                                          # battuta (G = Grave, A = Allegro), in build/prova-G4.png

Scrive in docs/revisione/:
  messiah-manoscritto-confronto.pdf        (di lavoro)
  messiah-manoscritto-per-il-maestro.pdf   (--maestro)

Per ogni rigo del manoscritto: sopra il ritaglio della pagina, sotto le stesse
battute incise dalla nostra lettura, ALL'ALTEZZA SCRITTA, con il layer delle
diteggiature e delle annotazioni (dita/manoscritto.ly). Ogni battuta incisa e'
larga quanto la battuta nella foto e sta esattamente sotto di lei: le posizioni
di righi e stanghette sono in fonti/manoscritto/geometria.json (misurate sulle
pagine rese a 220 dpi; frazioni della larghezza e dell'altezza).
Nella versione di lavoro seguono, battuta per battuta, le note dei lettori.
Richiede poppler (pdftoppm), LilyPond e Pillow.
"""
import json, os, re, subprocess, sys, tempfile, textwrap
from PIL import Image, ImageChops, ImageDraw, ImageFont, ImageOps

BRANO = "brani/messiah-overture"
MS = BRANO + "/fonti/manoscritto/"
LY = BRANO + "/music/manoscritto.ly"
DITA = BRANO + "/dita/manoscritto.ly"
GEO = MS + "geometria.json"
ARMONIA = BRANO + "/armonia/manoscritto.ly"
RID = BRANO + "/fonti/riduzione-pianoforte-schirmer-1912.pdf"
GEO_RID = BRANO + "/fonti/geometria-riduzione.json"
FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONTB = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
DPI = 200                      # pagine A4 del PDF
W, H, M = 1654, 2339, 70
SBORDO_PX = int(14 * DPI / 25.4)
ALT_MM = 46                    # altezza della striscia incisa
ARIA = 1.1                     # spazio in piu' sopra e sotto ogni ritaglio, in altezze di rigo
RIGO_MM = 21                   # distanza del centro del rigo dal bordo alto della striscia
SBORDO_MM = 14                 # margine ai lati di ogni battuta, per le scritte che sporgono
NOMI_PAG = ["Pagina 1, Grave", "Pagina 2, Allegro", "Pagina 3, Allegro", "Pagina 4, Allegro"]

# La battuta 61 dell'Allegro e' divisa tra due righi: le due meta', a mano.
META = {
    "A61a": dict(Alto=("fad'8 mi'8 red'4", "s8 s8 s4"), Medio=("s2", "s2"), Basso=("si4 si4", "s4 s4")),
    "A61b": dict(Alto=("si'4 la'8 sol'8", "s4^\\markup \\translate #'(-2 . 0) \\dito \"0?\" s8 s8"),
                 Medio=("mi'2", "s2\\sx 2"), Basso=("sol4 fad8 mi8", "s4\\sx 4 s8 s8")),
}


def leggi_letture():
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


def incidi_battute(lavori, voci, dita, accordi, tmp):
    """lavori: lista di (etichetta, larghezza_px, primo_del_rigo). Ritorna le immagini, alte uguali."""
    colori = {"Alto": "red", "Medio": "blue", "Basso": "darkgreen"}
    ordine = {"Alto": "\\voiceOne", "Medio": "\\voiceThree", "Basso": "\\voiceTwo"}
    mm = lambda px: px * 25.4 / DPI
    largo = max(mm(l[1]) for l in lavori) + 2 * SBORDO_MM
    ly = ['\\version "2.24.0"', '\\language "italiano"',
          '\\include "%s/lib/opzioni.ly"' % os.getcwd(), '\\include "%s/lib/chitarra.ly"' % os.getcwd(), '\\include "%s/lib/accordi.ly"' % os.getcwd(),
          "#(set-global-staff-size 15)",
          "\\paper { paper-width = %.2f\\mm paper-height = %d\\mm indent = 0 tagline = ##f" % (largo, ALT_MM),
          "  left-margin = 14\\mm right-margin = 0 top-margin = 0 bottom-margin = 0 ragged-bottom = ##t print-page-number = ##f",
          "  top-system-spacing = #'((basic-distance . %.1f) (minimum-distance . %.1f) (padding . -200) (stretchability . 0)) }"
          % ((RIGO_MM / 25.4 * 72 / (15 / 4.0),) * 2)]
    for k, (et, px, primo) in enumerate(lavori):
        sez, resto = et[0], et[1:]
        meta = et if et in META else None
        n = int(re.match(r"\d+", resto).group())
        for v in ("Alto", "Medio", "Basso"):
            if meta:
                note, segni = META[meta][v]
            else:
                note = re.sub(r"~(\s*)$", r"\1", voci[(sez, n, v)][0]).replace("~>", ">")
                segni = dita.get((sez, n, v), ("s1", ""))[0]
            ly.append("b%s%s = { \\key mi \\minor %s }" % (lettere(k), v, note))
            ly.append("b%s%sDita = { %s }" % (lettere(k), v, segni))
        vis = "" if primo else "\\omit Staff.Clef \\omit Staff.KeySignature "
        tempo = ""
        if et == "G1":
            tempo = "\\numericTimeSignature \\time 4/4 "
        elif et == "A1":
            tempo = "\\time 4/4 "
        else:
            vis += "\\omit Staff.TimeSignature "
        if meta:
            tempo += "\\set Timing.measureLength = #(ly:make-moment 2/4) "
        fine = '\\bar "|."' if et == "A85" else ('\\bar "||"' if et == "G12" else "")
        if et == "A61a":
            fine = '\\bar ""'
        sig = accordi.get((sez, n))
        if sig and meta:
            sig = meta_accordi(sig, meta[-1])
        ly.append("\\score { <<")
        if sig:
            ly.append("  \\new ChordNames \\with { \\override ChordName.font-size = #-1 } { \\lingueSigle \\chordmode { %s } }" % sig)
        ly.append("  \\new Staff \\with { %s } <<" % vis)
        for v in ("Alto", "Medio", "Basso"):
            ly.append("  \\new Voice { %s %s \\set Score.currentBarNumber = #%d "
                      "\\override NoteHead.color = #%s \\override Stem.color = #%s \\override Beam.color = #%s "
                      "\\voce \"b%s%s\" %s }" % (ordine[v], tempo, n, colori[v], colori[v], colori[v], lettere(k), v, fine))
        ly.append(">> >> \\layout { line-width = %.2f\\mm ragged-right = ##f ragged-last = ##f" % mm(px))
        ly.append("  \\context { \\Score \\omit BarNumber \\override TextScript.extra-spacing-width = #'(+inf.0 . -inf.0)"
                  " \\override SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) } } }")
        ly.append("\\pageBreak")
    f = os.path.join(tmp, "battute.ly"); open(f, "w", encoding="utf-8").write("\n".join(ly[:-1]) + "\n")
    r = subprocess.run(["lilypond", "-dno-point-and-click", "--png", "-dresolution=%d" % DPI, "-o", os.path.join(tmp, "battute"), f],
                       capture_output=True, text=True)
    if r.returncode:
        sys.exit("LilyPond:\n" + "\n".join(l for l in r.stderr.splitlines() if "error" in l.lower())[-3000:])
    out, strette = [], []
    for k, (et, px, primo) in enumerate(lavori):
        p = os.path.join(tmp, "battute-page%d.png" % (k + 1)) if len(lavori) > 1 else os.path.join(tmp, "battute.png")
        im = Image.open(p).convert("RGB")
        # se la battuta incisa e' piu' larga del suo spazio (succede con chiave, tonalita' e
        # tempo, o con battute fitte) LilyPond sfora: la si stringe in orizzontale, altrimenti
        # la stanghetta finirebbe dentro la battuta seguente
        yc = int(RIGO_MM / 25.4 * DPI)
        fascia = im.crop((SBORDO_PX, yc - 24, im.width, yc + 24)).convert("L").point(lambda q: 255 if q < 140 else 0)
        bb = fascia.getbbox()
        vero = bb[2] if bb else px
        if vero > px + 3:
            corpo = im.crop((SBORDO_PX, 0, SBORDO_PX + vero + 2, im.height)).resize((px, im.height))
            nuovo = Image.new("RGB", (px + 2 * SBORDO_PX, im.height), "white")
            nuovo.paste(im.crop((0, 0, SBORDO_PX, im.height)), (0, 0))
            nuovo.paste(corpo, (SBORDO_PX, 0))
            im = nuovo
            strette.append((et, round(vero / px, 2)))
        out.append(im.crop((0, 0, min(im.width, px + 2 * SBORDO_PX), im.height)))
    if strette:
        print("battute strette in orizzontale (rapporto):", " ".join("%s %.2f" % s for s in strette))
    return out


def battute_riduzione(tmp):
    """ritagli delle battute della riduzione per pianoforte: etichetta -> immagine."""
    geo = json.load(open(GEO_RID, encoding="utf-8"))
    out = {}
    for P in geo["pages"]:
        src = os.path.join(tmp, "rid%d" % P["page"])
        subprocess.run(["pdftoppm", "-r", "200", "-png", "-f", str(P["page"]), "-l", str(P["page"]), "-singlefile", RID, src], check=True)
        im = Image.open(src + ".png").convert("RGB")
        w, h = im.size
        for S in P["systems"]:
            for i, et in enumerate(S["bars"]):
                out[et] = im.crop((int(S["x"][i] * w) - 2, int(S["y0"] * h), int(S["x"][i + 1] * w) + 4, int(S["y1"] * h)))
    return out


def riga_riduzione(seg, xs, rid, la, font):
    """le battute della riduzione, ognuna sopra la sua battuta del manoscritto, tutte alla stessa scala."""
    pezzi = []
    for i, et in enumerate(seg):
        chiave = re.match(r"[GA]\d+", et).group()
        if et.endswith("b") or chiave not in rid:      # la seconda meta' di una battuta divisa e' gia' nel rigo sopra
            continue
        pezzi.append((i, chiave, rid[chiave]))
    if not pezzi:
        return None
    scala = min(1.0, min((xs[i + 1] - xs[i] - 6) / im.width for i, _, im in pezzi))
    scala = max(scala, 0.42)
    alt = max(int(im.height * scala) for _, _, im in pezzi) + 22
    tela = Image.new("RGB", (la, alt), "white")
    d = ImageDraw.Draw(tela)
    for i, chiave, im in pezzi:
        r = im.resize((max(1, int(im.width * scala)), max(1, int(im.height * scala))))
        x = min(xs[i], la - r.width)
        tela.paste(r, (max(0, x), 20))
        d.text((max(0, x) + 2, 0), chiave[1:], font=font, fill=(110, 110, 110))
    return tela


def leggi_accordi():
    """le sigle battuta per battuta: (sezione, numero) -> riga di \\chordmode."""
    if not os.path.exists(ARMONIA):
        return {}
    testo = open(ARMONIA, encoding="utf-8").read()
    d = {}
    for sez, nome in (("G", "msGraveAccordi"), ("A", "msAllegroAccordi")):
        i = testo.index("\n" + nome + " = "); j = testo.index("\n}", i)
        for m in re.finditer(r"\n  %(\d+)[^\n]*\n  ([^\n]*?)\s*\|", testo[i:j]):
            d[(sez, int(m.group(1)))] = m.group(2)
    return d


def meta_accordi(riga, quale):
    """prima ('a') o seconda ('b') meta' di una battuta di accordi, se si divide a meta'."""
    from fractions import Fraction
    t, a, b = Fraction(0), [], []
    for g in riga.split():
        m = re.match(r"[a-z]+?(\d+)(\.*)", g)
        if not m:
            return "s2"
        d = Fraction(1, int(m.group(1))); tot = d
        for _ in m.group(2):
            d /= 2; tot += d
        (a if t < Fraction(1, 2) else b).append(g)
        t += tot
        if t > Fraction(1, 2) and not b and a and t != tot + Fraction(0):
            pass
    somma = lambda L: sum((Fraction(1, int(re.match(r"[a-z]+?(\d+)", g).group(1))) * (Fraction(3, 2) if "." in g.split(":")[0] else 1)) for g in L)
    if somma(a) != Fraction(1, 2):
        return "s2"
    return " ".join(a if quale == "a" else b)


def lettere(k):
    return chr(97 + k // 26) + chr(97 + k % 26)


def taglia_bianco(im, margine=6):
    """toglie le fasce bianche sopra e sotto una striscia."""
    bb = ImageOps.invert(im.convert("L")).point(lambda p: 255 if p > 40 else 0).getbbox()
    if not bb:
        return im
    return im.crop((0, max(0, bb[1] - margine), im.width, min(im.height, bb[3] + margine)))


def main():
    solo = sys.argv[sys.argv.index("--solo") + 1].upper() if "--solo" in sys.argv else None
    tre = "--tre" in sys.argv or bool(solo)
    maestro = "--maestro" in sys.argv or tre
    out_pdf = "docs/revisione/messiah-%s.pdf" % ("tre-righe" if tre else ("manoscritto-per-il-maestro" if maestro else "manoscritto-confronto"))
    if solo:
        out_pdf = "build/prova-%s.pdf" % solo
    geo = json.load(open(GEO, encoding="utf-8"))
    letture, voci = leggi_letture(), leggi_ly()
    dita = leggi_ly(DITA, "Dita") if os.path.exists(DITA) else {}
    ft = ImageFont.truetype(FONTB, 34); fb = ImageFont.truetype(FONTB, 24)
    fn = ImageFont.truetype(FONT, 20); fs = ImageFont.truetype(FONT, 17); fsb = ImageFont.truetype(FONTB, 17)
    la = W - 2 * M

    with tempfile.TemporaryDirectory() as tmp:
        # 1. ritagli e posizioni delle stanghette
        righi, lavori = [], []
        for np_, P in enumerate(geo["pages"]):
            src = os.path.join(tmp, "pag%d" % np_)
            subprocess.run(["pdftoppm", "-r", "220", "-png", "-singlefile", MS + P["file"], src], check=True)
            foto = Image.open(src + ".png").convert("RGB")
            fw, fh = foto.size
            cx0, cx1 = P["crop_x0"] * fw, P["crop_x1"] * fw
            scala = la / (cx1 - cx0)
            for ns, S in enumerate(P["systems"]):
                if solo and solo not in [re.match(r"[GA]\d+", e).group() for e in S["segments"]]:
                    continue
                # piu' spazio sopra e sotto il rigo, per non perdere i segni lontani
                agg = ARIA * (S["staff_y1"] - S["staff_y0"])
                ya = S["y0"] if (np_ == 0 and ns == 0) else max(0.0, S["y0"] - agg)   # sopra il primo rigo c'e' il riquadro del titolo
                yb = min(1.0, S["y1"] + agg)
                rit = foto.crop((int(cx0), int(ya * fh), int(cx1), int(yb * fh))).convert("L").convert("RGB")   # in grigio: il contrasto forzato non lascia dominanti di colore
                # contrasto misurato sul rigo vero e proprio, poi applicato a tutto il ritaglio
                nucleo = foto.crop((int(cx0), int(S["y0"] * fh), int(cx1), int(S["y1"] * fh))).convert("L")
                ist = nucleo.histogram(); tot = sum(ist); acc = 0; lo = 0; hi = 255
                for k in range(256):
                    acc += ist[k]
                    if acc >= tot * 0.01:
                        lo = k; break
                acc = 0
                for k in range(255, -1, -1):
                    acc += ist[k]
                    if acc >= tot * 0.01:
                        hi = k; break
                if hi > lo + 10:
                    rit = rit.point(lambda q: max(0, min(255, int((q - lo) * 255.0 / (hi - lo)))))
                rit = rit.resize((la, int((yb - ya) * fh * scala)))
                # la parte aggiunta resta leggibile ma schiarita, cosi' si vede qual e' il rigo
                bianco = Image.new("RGB", rit.size, "white")
                velo = Image.new("L", rit.size, 0)
                dv = ImageDraw.Draw(velo)
                su = int((S["y0"] - ya) * fh * scala); giu = int((yb - S["y1"]) * fh * scala)
                if su > 0:
                    dv.rectangle([0, 0, rit.width, su], fill=110)
                if giu > 0:
                    dv.rectangle([0, rit.height - giu, rit.width, rit.height], fill=110)
                rit = Image.composite(bianco, rit, velo)
                xs = [int(round((x * fw - cx0) * scala)) for x in S["x"]]
                extra = None
                if ns == 0 and P.get("extra"):
                    e = P["extra"]
                    extra = ImageOps.autocontrast(foto.crop((int(e[0] * fw), int(e[1] * fh), int(e[2] * fw), int(e[3] * fh))), cutoff=1)
                    extra = extra.resize((int(extra.width * scala), int(extra.height * scala)))
                primo = len(lavori)
                for i, et in enumerate(S["segments"]):
                    lavori.append((et, max(60, xs[i + 1] - xs[i]), i == 0))
                righi.append(dict(pag=np_, n=ns, rit=rit, xs=xs, seg=S["segments"], primo=primo, extra=extra))
        rid = battute_riduzione(tmp) if tre else {}
        # 2. tutte le battute in una sola passata di LilyPond
        strisce = incidi_battute(lavori, voci, dita, leggi_accordi(), tmp)

        # 3. impaginazione
        pagine = []
        def nuova():
            p = Image.new("RGB", (W, H), "white")
            return p, ImageDraw.Draw(p), M
        pag, d, y = nuova()
        d.text((M, y), "Messiah, Overture: il manoscritto e l'incisione", font=ft, fill="black"); y += 54
        if tre:
            intro = ["Tre righe per ogni rigo del manoscritto: la riduzione per pianoforte da cui e' partita la trascrizione (Schirmer 1912),",
                     "il manoscritto del maestro M. Vercesi, e la stessa musica incisa. Manoscritto e incisione sono allineati battuta",
                     "sotto battuta; ogni battuta della riduzione comincia sopra la sua, a scala ridotta. Bozza da correggere: «?» = lettura",
                     "incerta, segni non capiti tra parentesi. Colori: voce alta rossa, voce di mezzo blu, basso verde."]
        elif maestro:
            intro = ["Trascrizione per chitarra del maestro M. Vercesi. Per ogni rigo: sopra il manoscritto, sotto la stessa musica incisa,",
                     "battuta sotto battuta, con le diteggiature e i segni come sono stati letti. E' una bozza da correggere: dove la",
                     "lettura e' incerta c'e' un «?», e i segni non capiti sono descritti tra parentesi. Colori: voce alta rossa, voce",
                     "di mezzo blu, basso verde. Nel Grave manca la seconda volta; la battuta 74 dell'Allegro ha un solo accordo.",
                     "Di ogni rigo si vede anche un po' di quello sopra e di quello sotto, schiariti, per non perdere i segni lontani."]
        else:
            intro = ["Per ogni rigo: sopra il manoscritto del maestro M. Vercesi, sotto le stesse battute come le abbiamo lette, ognuna",
                     "larga quanto nella foto (alto rosso, medio blu, basso verde), con il layer di dita e annotazioni (un lettore, non",
                     "controllato; «?» = incerto). Poi battuta per battuta: «dita» e «lettore 1» sono le note del primo lettore, in inglese;",
                     "«CORRETTO» e' il secondo lettore. Nessuno ha ancora suonato niente."]
        for r in intro:
            d.text((M, y), r, font=fn, fill=(40, 40, 40)); y += 28
        y += 16
        for R in righi:
            sez = R["seg"][0][0]
            num = [int(re.match(r"\d+", s[1:]).group()) for s in R["seg"]]
            # striscia incisa: le battute affiancate sotto le loro stanghette
            alt = strisce[R["primo"]].height
            tela = Image.new("RGB", (la + 2 * SBORDO_PX, alt), "white")
            for i in range(len(R["seg"])):
                b = strisce[R["primo"] + i]
                pezzo = Image.new("RGB", tela.size, "white")
                pezzo.paste(b, (R["xs"][i], 0))          # la battuta comincia SBORDO_PX dentro l'immagine
                tela = ImageChops.darker(tela, pezzo)
            bb = ImageOps.invert(tela.convert("L")).point(lambda q: 255 if q > 40 else 0).getbbox()
            alto_y = max(0, (bb[1] if bb else 0) - 24)
            dn = ImageDraw.Draw(tela)
            for i, et in enumerate(R["seg"]):
                dn.text((SBORDO_PX + R["xs"][i] + 4, alto_y), et[1:], font=fsb, fill=(110, 110, 110))
            striscia = taglia_bianco(tela.crop((SBORDO_PX - min(SBORDO_PX, M - 10), 0, tela.width - SBORDO_PX + min(SBORDO_PX, M - 10), alt)))
            righe = []
            if not maestro:
                for n in sorted(set(num)):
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
            ex = R["extra"]
            rr = riga_riduzione(R["seg"], R["xs"], rid, la, fsb) if tre else None
            blocco = (rr.height + 30 if rr else 0) + 36 + R["rit"].height + 6 + striscia.height + (23 * min(len(righe), 12) if righe else 0) + 30 + ((ex.height + 36) if ex else 0)
            if y + blocco > H - M and y > M + 10:
                pagine.append(pag); pag, d, y = nuova()
            nome = "%s, rigo %d: %s %d-%d" % (NOMI_PAG[R["pag"]], R["n"] + 1, "Grave" if sez == "G" else "Allegro", min(num), max(num))
            d.text((M, y), nome, font=fb, fill=(0, 70, 140)); y += 36
            if ex:
                d.text((M, y), "In alto a destra, sopra il primo rigo:", font=fs, fill=(40, 40, 40)); y += 24
                pag.paste(ex, (M, y)); y += ex.height + 12
            if rr:
                d.text((M, y), "Riduzione per pianoforte (Schirmer 1912)", font=fs, fill=(90, 90, 90)); y += 22
                pag.paste(rr, (M, y)); y += rr.height + 6
                d.text((M, y), "Manoscritto", font=fs, fill=(90, 90, 90)); y += 22
            pag.paste(R["rit"], (M, y))
            y += R["rit"].height + 6
            pag.paste(striscia, (M - min(SBORDO_PX, M - 10), y)); y += striscia.height + 8
            for font, col, t in righe:
                if y + 23 > H - M:
                    pagine.append(pag); pag, d, y = nuova()
                d.text((M, y), t, font=font, fill=col); y += 23
            y += 8
            d.line([M, y, W - M, y], fill=(190, 190, 190), width=2); y += 22
        pagine.append(pag)
    os.makedirs(os.path.dirname(out_pdf), exist_ok=True)
    pagine[0].save(out_pdf, save_all=True, append_images=pagine[1:], resolution=DPI, quality=82)
    if solo:
        if not righi:
            sys.exit("battuta non trovata: %s (esempi: G4, A23)" % solo)
        bb = ImageOps.invert(pagine[0].convert("L")).getbbox()
        pagine[0].crop((0, 0, W, min(H, bb[3] + 40))).save(out_pdf[:-4] + ".png")
        print("scritto", out_pdf[:-4] + ".png")
    print("scritto", out_pdf, "pagine", len(pagine), "righi", len(righi), "battute", len(lavori))
    anteprime = [a for a in sys.argv[1:] if a.isdigit()]
    cart = [a for a in sys.argv[1:] if os.path.isdir(a)]
    if cart:
        for n in anteprime:
            pagine[int(n) - 1].resize((W // 2, H // 2)).save(os.path.join(cart[0], "cfr-%s%s.png" % ("m" if maestro else "", n)))


if __name__ == "__main__":
    main()
