# Segni della chitarra classica in LilyPond

Che cosa usiamo per incidere i segni che un chitarrista scrive a matita, e da
dove viene. I comandi «nostri» sono in [`lib/opzioni.ly`](../lib/opzioni.ly) e
[`lib/chitarra.ly`](../lib/chitarra.ly); gli altri sono di LilyPond 2.24.

Nei layer di diteggiatura (`brani/<brano>/dita/`) ogni segno si scrive su uno
spazio (`s4`, `s8`...) che cade nello stesso istante della nota.

| Segno | Come si scrive | Di chi è |
|---|---|---|
| Dito della sinistra, sopra o sotto la nota | `s4^3`, `s4_3` (neutro: `s4-3`) | LilyPond |
| Dito a sinistra o a destra della nota | `s4\sx 3`, `s4\dx 3` | nostro |
| Dita di un accordo, dal basso all'alto | `s4-1-2-4`; lato di tutto l'accordo con `\ditaSx`, `\ditaDx`, `\ditaSuGiu` prima dello spazio | LilyPond (`fingeringOrientations`) |
| Corda (numero cerchiato) | `s4\2` | LilyPond |
| Mano destra (p i m a) | `\rightHandFinger #1`…`#4`; come testo `\markup \destra "p"` | LilyPond / nostro |
| Corda a vuoto | dito `0` | LilyPond |
| Trillo | `s4\trill`; come testo `\markup \trillo ""` | LilyPond / nostro |
| Barré: parentesi quadra accanto all'accordo | `\barre #2 ^\markup "II"` prima dello spazio | nostro (parentesi dell'arpeggio di LilyPond) |
| Barré o posizione con la linea fin dove vale (VII ——┐) | `\barreDa "VII"` … `\barreA` | nostro (`TextSpanner`) |
| Dito guida (trattino tra due note con lo stesso dito) | `s4-1\glide s4-1` | LilyPond |
| Legatura di fraseggio, sopra o sotto | `s8^( s8 s8)`, `s8_( …)` | LilyPond |
| Gambo in su o in giù | `\stemUp`, `\stemDown` | LilyPond |
| Nota cerchiata | `\cerchia` prima dello spazio | nostro |
| Nota tra parentesi tonde | `\traParentesi` prima dello spazio (nelle note: `\parenthesize`) | nostro / LilyPond |
| Armonico | nelle note: `\harmonic` (naturale), `\flageolet` (cerchietto) | LilyPond |
| Asterisco | `^\markup \asterisco` | nostro |
| Parole (posizioni, avvertenze) | `^\markup "IV POS"`; inclinate con `\rotate #15` | LilyPond |
| Cifra incerta | `\markup \dito "3?"` | nostro |

## Limiti noti

- A sinistra o a destra, negli **accordi**, il lato vale per tutto l'accordo:
  non si possono mettere due dita dello stesso accordo su lati diversi.
- Un dito «sotto» finisce sotto tutto il rigo, non subito sotto la testa.
- La parentesi di `\barre` abbraccia tutte le note che suonano in quell'istante
  nella voce, non una parte scelta dell'accordo.
- Non è un facsimile: frecce, linee di collegamento, cancellature e cerchi
  attorno a parole restano descrizioni a parole.

## Dove guardare

- LilyPond, *Notation Reference*, «Fretted string instruments»: numeri di
  corda, dita della mano destra, posizioni e barré, armonici.
  <https://lilypond.org/doc/v2.24/Documentation/notation/common-notation-for-fretted-strings>
  e <https://lilypond.org/doc/v2.24/Documentation/notation/guitar>
- LilyPond, *Snippets*, «Fretted strings»: esempi pronti (barré, dita,
  orientamento). <https://lilypond.org/doc/v2.24/Documentation/snippets/fretted-strings>
- LilyPond Snippet Repository, «Guitar barre» (LSR 952): tre modi di scrivere
  barré e mezzo barré. <https://wiki.lilypond.community/wiki/LSR_952>
- Partiture per chitarra classica incise in LilyPond, da studiare come esempi:
  <https://github.com/yawnoc/guitar>

*Elenco da completare: questi riferimenti sono stati trovati con una ricerca e
solo in parte letti; i comandi «nostri» sono provati su esempi brevi.*
