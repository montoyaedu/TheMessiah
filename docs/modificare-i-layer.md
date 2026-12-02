# Modificare a mano note, diteggiature e sigle

Tutto è testo. Ogni cosa che si vede in partitura sta in **un file**, **una
battuta per riga**, e la riga è preceduta dal numero della battuta (`%12`).
Si cambia la riga, si lancia una prova, si guarda il risultato.

I file in `brani/` sono **la fonte**: si modificano direttamente quelli. Non
c'è niente da rigenerare da altre parti.

## 1. Trovare la riga

Per l'Overture del Messiah dal manoscritto (cartella `brani/messiah-overture/`):

| Voglio cambiare… | File | Variabile |
|---|---|---|
| una nota, un ritmo, una legatura di valore | `music/manoscritto.ly` | `msGraveAlto`, `msGraveMedio`, `msGraveBasso`, `msAllegroAlto`, `msAllegroMedio`, `msAllegroBasso` |
| un dito, una corda, un barré, una scritta, un arco, un gambo | `dita/manoscritto.ly` | le stesse con `Dita` in fondo (`msGraveAltoDita`…) |
| una sigla d'accordo | `armonia/manoscritto.ly` | `msGraveAccordi`, `msAllegroAccordi` |

Dentro la variabile si cerca `%` più il numero: `%4` è la battuta 4. La riga
sotto è la battuta. Le tre voci sono: **alto** (in rosso nei PDF a colori),
**medio** (blu), **basso** (verde).

## 2. Come si legge una riga

**Note** (`music/`): nomi italiani, altezza scritta.

    <sol' re'' sol''>4. <re' sol' si''>8 mi''4 r4 |

- `do re mi fa sol la si`; `d` = diesis (`fad`), `b` = bemolle (`sib`);
- `'` alza di un'ottava, `,` abbassa; `do'` è il do centrale;
- il numero è la durata: `1` intero, `2` metà, `4` quarto, `8` ottavo, `16`
  sedicesimo; il punto allunga (`4.`);
- `<...>` è un accordo; `r` una pausa; `s` uno spazio vuoto (la voce tace
  senza che si veda niente); `~` lega alla nota uguale che segue;
- la riga finisce con `|` e deve durare esattamente una battuta.

**Segni** (`dita/`): la stessa battuta, con ogni nota sostituita da uno spazio
`s` della stessa durata; i segni si attaccano allo spazio che cade nello
stesso istante della nota.

    s4. \ditaDx \barre #2 s8-2-3 s4.-\finger "" -3-4 \ditaSuGiu s8 |

- `s4-3` dito 3; `s4^3` sopra, `s4_3` sotto; `s4\sx 3` a sinistra della nota,
  `s4\dx 3` a destra;
- su un accordo le dita vanno **dalla nota più bassa alla più alta**:
  `s4-1-2-4`; per saltare una nota: `-\finger ""` al suo posto;
- il lato delle dita di un accordo si sceglie prima: `\ditaDx` (a destra),
  `\ditaSx` (a sinistra), `\ditaSuGiu` (sopra e sotto, il normale);
- tutti gli altri segni (barré, dito guida, nota cerchiata, asterisco, parole,
  archi, gambi) sono in [segni-chitarra.md](segni-chitarra.md).

Regola d'oro: **il ritmo della riga dei segni deve essere quello della riga
delle note** della stessa voce. Se si cambia il ritmo di una battuta in
`music/`, va cambiato allo stesso modo in `dita/`.

**Sigle** (`armonia/`): `mi2:m si2:7 |` = mi minore per due quarti, poi si
settima. `:m` minore, `:7` settima, `:dim7` diminuita, `/sol` basso sul sol.

## 3. Provare

Due modi di avere l'ambiente:

- **Con Docker (consigliato, niente da installare a parte Docker).** Su Mac:
  installare [Docker Desktop](https://www.docker.com/products/docker-desktop/),
  aprirlo, e dalla cartella del repository usare lo script `./musica`. La prima
  volta costruisce l'immagine (qualche minuto), poi parte subito. I file
  restano sul proprio computer: il contenitore lavora sulla cartella.
- **Installando** (Linux): LilyPond 2.24, `make`, Python con Pillow e numpy,
  poppler, i caratteri DejaVu (su Debian/Ubuntu: `apt install lilypond make
  python3-pil python3-numpy poppler-utils fonts-dejavu-core`). Su Mac senza
  Docker si compilano le partiture, ma gli strumenti di confronto cercano i
  caratteri in una cartella di Linux: lì conviene Docker.

Negli esempi qui sotto, chi usa Docker scrive `./musica prova G4` al posto di
`make prova BATTUTA=G4`, `./musica` al posto di `make verifica`, `./musica
pubblica` al posto di `make pubblica`, e `./musica confronto` per i tre PDF di
confronto. Qualunque altro comando si fa precedere da `./musica`
(per esempio `./musica make build/mendelssohn-elijah/elijah.pdf`).

    make prova BATTUTA=G4     # il rigo che contiene la battuta 4 del Grave
    make prova BATTUTA=A23    # … la 23 dell'Allegro

In pochi secondi scrive `build/prova-G4.png`: la riduzione per pianoforte, il
manoscritto e sotto l'incisione con la modifica appena fatta. Si guarda, si
corregge, si rilancia.

    make verifica

Compila tutta la bozza e dice solo se qualcosa non torna:

- *bar check* / *barcheck*: una riga non dura una battuta (durata sbagliata);
- *nessuna nota in questo istante*: un segno in `dita/` cade dove la voce non
  ha una nota (il ritmo delle due righe non coincide);
- un errore con il numero di riga: di solito una parentesi `<` `>` o `{` `}`
  non chiusa, o un nome di nota sbagliato.

Quando è a posto:

    make pubblica             # ricompila tutto e aggiorna i PDF in pdf/
    python3 strumenti/confronto_manoscritto.py --tre       # i PDF di confronto
    python3 strumenti/confronto_manoscritto.py --maestro

## 4. Dire che cosa si è fatto

Accanto alla riga cambiata, dopo il `|`, un commento che dice **da dove viene**
la modifica:

    si4. si8 si4. sol8 |   % letto sul manoscritto / indicazione di chi suona / dedotto dalla riduzione

e una voce datata in testa al README, in «Ultimi lavori» (vedi
[Come contribuire](../README.md#come-contribuire)).

## 5. Una diteggiatura propria, senza toccare quella del maestro

Il layer del manoscritto è **una** diteggiatura. Per la propria:

1. copiare `dita/manoscritto.ly` in un file nuovo, per esempio `dita/mia.ly`;
2. cambiare lì le righe che si vogliono;
3. copiare un'edizione (`editions/overture-manoscritto-bozza.ly`) e, nella
   copia, includere `../dita/mia.ly` al posto di `../dita/manoscritto.ly`.

Così restano tutte e due, e si stampa quella che si vuole.

## Se Docker non riesce a costruire l'immagine

- **«Hash Sum mismatch»** durante lo scaricamento dei pacchetti: la rete (un
  proxy, un antivirus, una VPN) altera i file. L'immagine riprova da sola
  cinque volte; se non basta, rilanciare `./musica ricostruisci`, magari da
  un'altra rete o con la VPN spenta.
- **«Docker non è acceso»**: aprire Docker Desktop (o `colima start`) e riprovare.
- Dopo aver cambiato `docker/Dockerfile`: `./musica ricostruisci`.

## Senza un computer

Si può modificare un file anche dal sito di GitHub (la matita in alto a
destra del file), ma lì **non si vede il risultato**: per provarlo serve un
computer con LilyPond, oppure si può chiedere all'assistente di applicare la
modifica e mandare il rigo rigenerato.
