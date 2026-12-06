**Italiano** · [English](README.en.md)

# Trascrizioni per chitarra classica con LilyPond e un assistente AI

**Benvenuto a chiunque voglia contribuire**: chitarristi che provano una pagina e
dicono cosa non funziona, chi sa leggere una fonte meglio di noi, chi conosce
LilyPond. Vedi [Come contribuire](#come-contribuire).

> **Stato del lavoro: bozze, da verificare suonando.** La trascrizione del
> maestro M. Vercesi dell'Overture del Messiah è ora incisa **per intero** dal
> manoscritto (Grave e 85 battute di Allegro), con diteggiature e segni: è
> stata letta tre volte dall'AI, la terza col confronto della riduzione per
> pianoforte, ma **non è ancora stata suonata per intero né confermata dal
> maestro**; la revisione sullo strumento è appena cominciata. Gli altri brani
> sono riduzioni scritte con l'AI, mai provate sullo strumento. Tutte le
> partiture sono **bozze di lavoro**, non edizioni da cui studiare o suonare in
> pubblico.

## Manuale: cambiare una nota, un dito, una sigla

Tutto è testo, una battuta per riga. La guida completa è
**[docs/modificare-i-layer.md](docs/modificare-i-layer.md)**; in breve:

1. **Trova la riga.** Nella cartella del brano (`brani/<brano>/`) le note sono
   in `music/`, dita e segni in `dita/`, le sigle in `armonia/`. Dentro il file
   cerca `%` e il numero della battuta: la riga sotto è quella battuta.
2. **Cambiala.** `fad'4.` è un fa diesis di un quarto col punto, `<...>` un
   accordo; nei segni `s4-3` è il dito 3 sulla nota di quel quarto, `s4\sx 3` lo
   mette a sinistra. I segni della chitarra sono in
   [docs/segni-chitarra.md](docs/segni-chitarra.md).
3. **Provala.** `make prova BATTUTA=G4` incide in pochi secondi solo il rigo
   che contiene quella battuta (G = Grave, A = Allegro), in `build/`.
4. **Verifica.** `make verifica` dice se una battuta non torna o se un segno è
   rimasto senza nota.
5. **Dichiara la fonte** in un commento accanto alla riga, e aggiungi una voce
   qui sotto, in «Ultimi lavori».

**Senza installare LilyPond**: basta [Docker](https://www.docker.com/products/docker-desktop/)
(su Mac: Docker Desktop, acceso) e lo script `./musica`, che fa girare gli
stessi comandi dentro un contenitore già pronto:

    ./musica prova G4      # al posto di: make prova BATTUTA=G4
    ./musica               # al posto di: make verifica
    ./musica pubblica      # ricompila tutto e aggiorna i PDF

Chi preferisce installare: [LilyPond](https://lilypond.org) 2.24, `make`,
Python con Pillow e numpy, poppler. Prova e verifica oggi valgono per
l'Overture del Messiah dal manoscritto; per gli altri brani si usa
`./musica make build/<brano>/<edizione>.pdf`.

## Perché questo repository

Per incidere musica esistono soprattutto programmi proprietari, spesso a un
costo proibitivo, e senza una vera alternativa. Il manoscritto resta l'opzione
migliore, ma molti vogliono anche una versione incisa, e l'incisione è un'arte
difficile da padroneggiare. [LilyPond](https://lilypond.org) è un'alternativa
valida e libera: il risultato è bello, ma il linguaggio è contorto e lungo da
imparare. Qui l'AI ci aiuta a scriverlo; **il suo lavoro va comunque
controllato**, nota per nota, sulla fonte e sullo strumento.

Il bello è che con git e LilyPond tutto è testo: ogni scelta può essere
tracciata, abbandonata, ripresa, anche da altri, come si fa con il software
open source.

## Ringraziamento

Nulla di tutto questo sarebbe stato possibile senza il **maestro M. Vercesi**,
che con molta pazienza ha guidato la trascrizione e ha condiviso il metodo, la
tecnica, le scelte, il buon gusto, il rispetto del comportamento delle voci e i
compromessi a cui obbliga la chitarra stessa.

## Ultimi lavori

Il più recente in alto. **Ogni passo di lavoro aggiunge qui una voce**: che cosa
è cambiato, perché, e che cosa resta non verificato. Vale per tutti, assistente
AI compreso (vedi [Come contribuire](#come-contribuire)). Le voci più vecchie
scendono in [docs/diario.md](docs/diario.md). L'ultima voce ha una tabellina
con i file toccati: sorgente, strumenti usati, PDF generato.

<!-- DIARIO:inizio -->
- **2026-12-06 · Codette coperte: esito dei lettori, altre quattro battute corrette.**
  Seguito della voce qui sotto. Tre lettori indipendenti hanno guardato sui
  PDF i dieci punti segnalati dal nuovo conteggio e scorso tutte le pagine di
  sette edizioni (`elijah`, `overture-classica`, `overture-manoscritto-bozza`,
  `allegro-bozza`, `comfort-ye-chitarra`, `rv93-primo-chitarra`,
  `moldava-due-voci`); ogni difetto dichiarato è stato poi riguardato da un
  secondo lettore incaricato di smentirlo. **Corretti** (solo grafica, note e
  durate non cambiano; scelte non lette dalla stampa, dichiarate nei commenti
  accanto alle righe):
  - *Elijah, Overture batt. 9* (due volte): la codetta del re del basso
    cadeva sul gambo travato del fa♯ del soggetto. Il re non ha più codetta
    propria e sta sulla travatura, come un bicordo.
  - *Elijah, Overture batt. 12*: lo stesso per il sol in croma sotto la
    travatura della voce sopra.
  - *Elijah, Overture batt. 22*: il primo sol (croma) aveva la codetta
    dentro il do puntato del basso; ora è spostato a destra e la codetta si
    vede. Il la sopra il do♯ non ha più una seconda codetta.
  - *Messiah, Allegro batt. 25* (battuta 38 nella numerazione continua
    dell'Overture): due codette di due voci sullo stesso gambo sembravano una
    semicroma; ne resta una.

  Per lo spostamento della battuta 22 c'è un comando nuovo in
  `lib/opzioni.ly`, `\spostaNota #2.0` (sposta di lato una sola nota); gli
  spostamenti scritti nel vecchio modo si comportano come prima.
  **Verificato**: guardate da me le cinque battute corrette nei PDF
  ricompilati (`elijah` e `allegro-bozza`); le 36 edizioni hanno le stesse
  pagine di prima; `make verifica` e `make prova BATTUTA=G4` passano; nessun
  avvertimento nuovo; `make urti` conta 3 codette coperte invece di 11, e le
  tre rimaste (Overture batt. 25, Allegro batt. 12, Vivaldi batt. 40) sono
  state giudicate falsi allarmi dai lettori. **Non verificato**: le battute
  corrette non sono state riguardate da un lettore indipendente dopo la
  correzione, né guardate nelle altre edizioni degli stessi brani.
  **Resta aperto, non toccato**: i lettori hanno confermato un altro tipo di
  difetto, già contato da `make urti` come `trave-trave` (34 punti): due
  travature di due voci impilate o incrociate, che fanno sembrare semicrome
  delle crome. Punti confermati: Elijah, Overture batt. 58, 59, 68;
  Overture del Messiah batt. 30, 31, 33, 40, 41, 49 (numerazione continua) e
  le stesse nell'Allegro in bozza (27, 28 e altre), più le semiminime puntate
  attaccate alla travatura del basso (Allegro batt. 12); bozza dal
  manoscritto, Allegro batt. 73; Vivaldi batt. 3, 42, 51; Moldava batt. 73
  (la corona del basso sopra la testa della nota). Correggerli vuol dire
  decidere, battuta per battuta, quali voci scrivere insieme su un solo
  gambo: è una scelta di chi suona, non l'ho fatta io.

  | Che cosa | Dove |
  |---|---|
  | Le righe cambiate | [`brani/mendelssohn-elijah/music/overture.ly`](brani/mendelssohn-elijah/music/overture.ly) (batt. 9, 12, 22), [`brani/messiah-overture/music/allegro.ly`](brani/messiah-overture/music/allegro.ly) (batt. 25) |
  | Il comando nuovo | [`lib/opzioni.ly`](lib/opzioni.ly) (`\spostaNota`) |
  | PDF | [`pdf/`](pdf/) |
- **2026-12-06 · Elijah, Overture batt. 4: la croma nascosta dentro la travatura del basso; nuovo conteggio in `make urti`.**
  Osservazione di chi suona: all'ultimo ottavo della battuta 4 il gambo e la
  codetta del re del soggetto sparivano dentro la travatura del basso (re do
  si♭ la), e i controlli dei giorni scorsi non l'avevano visto. È vero: né i
  lettori né il contatore cercavano questo tipo di difetto (una codetta
  coperta dalla travatura di un'altra voce); guardavano pause, teste e
  travature tra loro. **Che cosa è cambiato**: in quella battuta il re ha il
  gambo in su e le due pause prima (un quarto e una croma) stanno sopra il
  rigo, come proposto da chi suona. Solo grafica: note e durate non cambiano;
  la scelta non viene dalla stampa ed è dichiarata nel commento accanto alla
  riga come indicazione di chi suona. `make urti` conta ora anche le
  **codette coperte** (`codetta-coperta`).
  **Verificato**: guardata la battuta 4 nell'edizione `elijah` ricompilata
  (codetta visibile, pause sopra il rigo); le cinque edizioni di Elijah hanno
  le stesse pagine di prima (7, 7, 8, 8, 10); `make verifica` e
  `make prova BATTUTA=G4` passano. **Non verificato**: il nuovo conteggio
  segnala altri dieci punti (Elijah Overture batt. 22; Overture del Messiah
  batt. 25 e 38; Allegro in bozza batt. 12 e 25; Vivaldi batt. 40): non li ho
  ancora guardati, possono essere difetti veri o falsi allarmi. L'esito del
  controllo dei lettori è nella voce qui sopra.
- **2026-12-06 · Elijah, Overture batt. 1: pausa di croma prima del la del soggetto.**
  Osservazione di chi suona: al quarto tempo della battuta 1 si legge una
  pausa di un quarto e subito dopo un la di croma, e i conti non tornano. La
  musica era giusta ma scritta in modo ambiguo: la pausa di un quarto è del
  **basso** (la–si♭, pausa, la–si♭, pausa), il la di croma è l'attacco del
  **soggetto**, un'altra voce, le cui pause precedenti erano nascoste. Ora
  prima di quel la c'è una pausa di croma, sotto la pausa di un quarto, dove
  l'ha disegnata chi suona. **Fonte**: la pausa non è letta dalla stampa; è
  un'aggiunta editoriale su indicazione di chi suona, dichiarata nel commento
  accanto alla riga (`music/overture.ly`, battuta 1 del soggetto). Le note
  non cambiano. L'altezza della pausa è data a mano: lasciata a LilyPond si
  stampava sopra la pausa di un quarto, e scritta come `fa,8\rest` costava
  una pagina all'edizione con intavolatura (da 10 a 11).
  **Verificato**: guardata la battuta nell'edizione `elijah` ricompilata; le
  36 edizioni hanno lo stesso numero di pagine di prima; `make verifica` e
  `make prova BATTUTA=G4` passano. **Non verificato**: c'è un avvertimento
  nuovo in compilazione, «too many colliding rests», in quel punto (sei
  volte, una per edizione di Elijah): le due pause sono messe a mano e non si
  toccano, ma l'avvertimento resta. Non ho guardato la battuta nelle altre
  quattro edizioni di Elijah né controllato sulla stampa come sono scritte lì
  le pause.
- **2026-12-05 · PDF di confronto rigenerati con le nuove regole.**
  Domanda di chi suona: i PDF da scaricare vanno rifatti con le nuove regole
  su pause e travature? I 36 PDF delle edizioni in `pdf/` erano già stati
  ricompilati (`make pubblica`) con la versione finale delle regole. Mancavano
  i quattro PDF di confronto in `docs/revisione/`, fermi a prima
  dell'intervento: ora sono rigenerati con gli stessi comandi di sempre
  (`strumenti/confronto_manoscritto.py`, con `--tre`, `--maestro` e senza
  opzioni; `strumenti/scheda_revisione.py` per Elijah).
  **Verificato**: i quattro comandi finiscono senza errori e ogni PDF ha lo
  stesso numero di pagine di prima (16, 11, 17 e 3). **Non verificato**: non
  li ho riguardati pagina per pagina. I PDF nelle cartelle `fonti/` e i tre
  del 2023 nella radice sono fonti e documenti storici: non si rigenerano.
- **2026-12-05 · Pause e travature, terzo passo: secondo controllo dei lettori, margini distinti.**
  I sei lettori hanno ricontrollato pagina per pagina la versione del secondo
  passo. **Esito**: tutti e sei i gruppi la giudicano migliore dello stato
  originale (spesso «di poco»); le pause stampate sopra le note sono risolte
  (Elijah, Overture batt. 13; Vivaldi batt. 31, 34, 37) e i peggioramenti
  della prima versione sono rientrati. **Ma** hanno trovato tre cose:
  (a) una quindicina di pause che stavano già fuori dal rigo e non toccavano
  nulla erano state spinte un altro spazio più lontano dalla loro voce
  (il caso più brutto: Comfort ye batt. 11, finita in mezzo al testo; poi
  Elijah, Overture batt. 4, 5, 9, 10, 13, 57, 59, 73 e Vivaldi batt. 18, 19,
  34); (b) la pausa di battuta intera di Elijah, Introduzione batt. 6, senza
  trattino; (c) nel Vivaldi le travature della voce interna sono più vicine
  a quelle del basso (batt. 1–2, 11, 41–42, 49–50: il bianco scende da 0,85
  a 0,55 spazi), anche se nelle stesse battute i tagli addizionali del la
  basso sono tornati visibili.
  **Che cosa è cambiato** (`lib/opzioni.ly`): **(1)** la regola ora sposta una
  pausa solo in due casi: se ha una testa, un'alterazione o un punto di
  un'altra voce **proprio sopra o sotto** (entro 0,3 spazi in orizzontale) a
  meno di 0,9 spazi, oppure un gambo, una codetta o una travatura a meno di
  0,5; prima bastava un segno «di lato» entro 1,2 spazi, e 0,9 anche dai
  gambi; **(2)** il trattino della pausa di battuta intera spostata viene
  sempre ridisegnato; **(3)** per le travature ho confrontato quattro
  distanze (0,35 di LilyPond, 0,42, 0,46, 0,5) e ho tenuto 0,5: dimezza le
  travature a meno di mezzo spazio da una testa di un'altra voce (97 → 43) e
  libera dieci tagli addizionali, al prezzo di sei coppie di travature
  «affiancate» in più, quasi tutte nel Vivaldi — è il difetto (c), che resta;
  **(4)** lo strumento `make urti` ora dice la battuta, conta anche le
  travature affiancate (fra 0,25 e 0,7 spazi), accetta un'altra soglia
  (`--soglia=0.45`) e non perde più righe (i messaggi di LilyPond gliele
  spezzavano).
  **Verifica finale** (tre lettori indipendenti, su una versione con il
  margine orizzontale ancora a 1,2): il conto meccanico è **confermato** —
  ogni pausa spostata è dove dice lo strumento, quelle di (a) sono
  esattamente al posto di prima, nessuna pausa tocca o sfiora più un altro
  segno, le pause di battuta intera e di metà battuta fuori dal rigo hanno
  tutte il trattino (Elijah, Introduzione batt. 1 e 6; Overture batt. 73).
  Giudizio: due gruppi «meglio di prima», uno «uguale» (bozza dal
  manoscritto, Allegro, Moldava). **Però** hanno detto che la regola spostava
  ancora troppo: nove pause accanto all'alterazione della nota vicina (a 0,85
  spazi circa, senza toccarla) finivano uno spazio più lontano dalla loro
  voce o sfalsate rispetto alla pausa gemella. Da qui il margine orizzontale
  stretto del punto (1): quelle nove sono tornate dov'erano (Elijah, Overture
  batt. 8, 12, 18, 25, 27, 39, 47, 58; bozza dal manoscritto batt. 49).
  Quest'ultimo ritocco **non** è stato riguardato dai lettori: è verificato
  solo col confronto meccanico (le pause spostate ora sono un sottoinsieme di
  quelle che hanno visto; tutte le altre stanno alla stessa altezza
  dell'originale).
  **Numeri definitivi** su sette edizioni, prima → dopo: pause stampate sopra
  un altro segno 5 → 0; pause a meno di mezzo spazio da un altro segno 7 → 6
  (le sei rimaste sono in Elijah, accanto a un'alterazione: misura sui
  rettangoli che contengono i segni; i lettori hanno misurato 0,85–1 spazio
  d'inchiostro); travature a ridosso di una testa 20 → 5; a ridosso di un
  taglio addizionale 39 → 29; travatura contro travatura 34 → 34; travature
  affiancate 22 → 28; pause a più di quattro spazi dal rigo 18 → 18. Su 310
  pause la regola ne sposta 16: le due di battuta intera di Elijah
  (Introduzione batt. 1 e 6); Elijah, Overture batt. 6, 12, 13 (due), 41;
  bozza dal manoscritto batt. 43, 46, 50; Comfort ye batt. 4, 12, 13; Vivaldi
  batt. 31, 34, 37. È sempre un conto meccanico: dice dove guardare.
  **Verificato**: le 36 edizioni ricompilano senza errori, con lo stesso
  numero di pagine e gli stessi avvertimenti di prima dell'intervento;
  `make verifica` e `make prova BATTUTA=G4` passano.
  **Resta stretto / non verificato**: le travature di due voci con i gambi
  dalla stessa parte (34 punti a contatto, 28 affiancate: Elijah batt. 30, 36,
  58, 59, 68, 71; Allegro batt. 17–18, 20, 28, 36; Vivaldi batt. 1–2, 11,
  24–26, 41–42, 49–50): lì il rimedio è nella scrittura delle voci, non nelle
  distanze. Fra le 16 pause spostate i lettori ne giudicano sei nettamente
  migliori (quelle che stavano sopra un altro segno e la batt. 1
  dell'Introduzione), le altre uguali o di poco peggio perché prima non
  toccavano nulla (0,85–0,9 spazi dalla nota sopra): chi le preferisce com'erano
  mette `#(set! aria-pause-y 0.6)` dopo aver incluso la libreria. Non so
  ancora quali battute avesse in mente chi suona. I PDF di confronto in
  `docs/revisione/` sono stati rigenerati dopo: vedi la voce qui sopra.
- **2026-12-05 · Pause e travature, secondo passo: che cosa hanno trovato i lettori.**
  Sei lettori indipendenti hanno confrontato pagina per pagina, prima e dopo,
  otto edizioni (Elijah; Messiah: Overture classica, bozza dal manoscritto,
  Allegro in bozza e a voci separate, Comfort ye; Moldava a due voci; Vivaldi).
  **Che cosa hanno trovato nella prima versione.** Miglioramenti veri (Elijah,
  Introduzione batt. 1 e Overture batt. 41 e 59; Overture classica batt. 37–38;
  Moldava batt. 23, 26, 44; Vivaldi batt. 30–33), ma anche tre difetti:
  (a) i gambi allungati portavano alcune travature **sopra** tagli
  addizionali, legature e diteggiature (Elijah batt. 34 e 58; bozza dal
  manoscritto batt. 14 e Allegro batt. 9–10; Vivaldi batt. 3 e 42);
  (b) pause già fuori dal rigo allontanate ancora (Comfort ye batt. 11,
  Allegro batt. 17, bozza batt. 42–46); (c) la pausa di battuta intera di
  Elijah, Introduzione batt. 6, scesa di due spazi e rimasta **senza
  trattino**. E i casi peggiori non erano stati toccati: pause stampate
  **sopra** le note in Elijah, Overture batt. 13 e in Vivaldi batt. 31, 34, 37.
  **Che cosa è cambiato** (`lib/opzioni.ly`): **(1)** quelle pause erano
  «fuse» — due voci che tacciono insieme e che LilyPond stampa come una pausa
  sola al centro del rigo, anche se lì c'è la nota di una terza voce — e la
  regola le saltava: ora la pausa fusa si sposta tutta insieme verso il primo
  posto libero, prima in giù e poi in su; **(2)** tolti i gambi allungati e la
  distanza maggiore fra pause di voci diverse: restano la regola sulle pause e
  la travatura tenuta un po' più lontana dalle note delle altre voci;
  **(3)** soglia verticale a 0,9 spazi invece di 1 (la pausa della batt. 6
  scende di uno spazio, non di due) e trattino della pausa di battuta intera
  ridisegnato sempre (verificato a 600 dpi su Elijah, Introduzione batt. 1 e
  6); **(4)** per non decidere a occhio c'è un nuovo strumento, `make urti`
  ([`strumenti/conta_urti.py`](strumenti/conta_urti.py),
  [`strumenti/urti.ly`](strumenti/urti.ly)): a impaginazione fatta conta i
  punti in cui pause e travature toccano o sfiorano segni di un'altra voce e
  dice in che battuta. Otto regolazioni sono state confrontate con quei
  numeri. Su sette edizioni, **prima → dopo**: pause stampate sopra un altro
  segno 5 → 0; pause a meno di mezzo spazio da un altro segno 7 → 0;
  travature a ridosso di una testa 20 → 5; a ridosso di un taglio addizionale
  39 → 29; travatura contro travatura 34 → 34; pause a più di quattro spazi
  dal rigo 18 → 23. È un conto meccanico: dice dove guardare, non se la
  pagina si legge bene.
  **Verificato**: le 36 edizioni ricompilano senza errori, con lo stesso
  numero di pagine di prima dell'intervento e gli stessi avvertimenti di
  allora (due legature non chiuse e una pagina compressa di 0,2 spazi nella
  bozza dal manoscritto); `make verifica` e `make prova BATTUTA=G4` passano.
  Il **secondo controllo** dei sei lettori su questa versione è arrivato dopo e ha portato a un altro ritocco: vedi la voce qui sopra, che ha anche i numeri definitivi.
  **Resta stretto / non verificato**: dove due voci hanno i gambi dalla stessa
  parte le travature continuano a sfiorarsi (34 punti, per esempio Elijah
  batt. 30, 36, 58, 68, 71; Allegro batt. 17–18, 20, 28, 36; Vivaldi batt.
  24–26): lì il rimedio è nella scrittura delle voci, non nelle distanze.
  Cinque pause sono finite a più di quattro spazi dal rigo per trovare posto
  (Elijah batt. 5, 13 e 59; Vivaldi batt. 18 e 34): si leggono, ma stanno
  lontane dalla loro voce. Non so ancora quali battute avesse in mente chi
  suona. I PDF di confronto in `docs/revisione/` non sono stati rigenerati.
- **2026-12-05 · Più aria attorno alle pause e alle travature (tutte le partiture).**
  Segnalazione di chi suona: le pause e alcune travature stanno troppo vicine
  alle note e alle righe e si leggono male. Nella libreria comune
  (`lib/opzioni.ly`, blocco «Aria attorno a pause e travature») ora:
  **(1)** ogni pausa che cade a meno di uno spazio di rigo da una testa, un
  gambo, una codetta o una travatura di un'**altra** voce viene spostata di
  spazi interi dalla parte della propria voce (in su le voci con i gambi in
  su, in giù le altre), al massimo di quattro; vale anche per la pausa di
  battuta intera, che se esce dal rigo prende la sua riga aggiuntiva e si fa
  evitare dall'indicazione di tempo; **(2)** due pause di voci diverse sullo
  stesso tempo stanno più lontane fra loro; **(3)** i gambi uniti da una
  travatura sono un po' più lunghi e la travatura tiene un po' più distanza
  dalle note delle altre voci. Esempi in Elijah, Introduzione: battuta 1 (la
  pausa del canto era nascosta dentro l'accordo, ora sta sopra il rigo) e
  battuta 6 (stava incollata a fa e sol, ora sta sotto il rigo).
  Due regolazioni più forti sono state **provate e scartate**: senza
  l'accorciamento che LilyPond dà ai gambi «forzati» due edizioni della
  Moldava passano da 4 a 5 pagine; con le travature tenute ancora più lontane
  nel concerto di Vivaldi le travature interne finivano sotto il rigo. Le
  distanze si cambiano in un punto solo (`aria-pause-x`, `aria-pause-y`) e la
  regola si spegne rigo per rigo (`\remove #segna-voci`).
  **Verificato**: le 36 edizioni ricompilano senza errori, con lo stesso
  numero di pagine di prima e nessun avvertimento nuovo; `make verifica` e
  `make prova BATTUTA=G4` passano. Il controllo visivo dei lettori indipendenti è arrivato dopo e ha fatto correggere questa versione (tolti i punti 2 e, per i gambi, 3): vedi la voce qui sopra.
  **Non verificato**: non so quali battute avesse in mente chi suona;
  l'effetto generale è moderato, e dove tre voci si incrociano dentro il rigo
  (per esempio Messiah, bozza dal manoscritto, battute 17–18) la pagina resta
  fitta perché lì sono le note stesse a toccarsi. I PDF di confronto in
  `docs/revisione/` non sono stati rigenerati.
- **2026-12-05 · Elijah, Introduzione: doppio pedale di re nei primi quattro accordi.**
  Osservazione di chi suona, a memoria: prima del recitativo il re sta fermo
  in alto e in basso e il canto si muove in mezzo. Le due riduzioni lo
  confermano (Novello, pagina 9 del PDF; Peters, pagina 3): re' ribattuto
  sopra, re grave sotto, e in mezzo la triade re fa la – mi sol si♭ (due
  volte) – re fa la. **Letto** dall'assistente su entrambe le edizioni e poi, separatamente, da due lettori indipendenti, uno per edizione: le tre letture concordano su tutte le note delle battute 1–3.
  Lo schizzo di prima portava la triade intera sopra il basso e **perdeva il
  re fermo in alto**. Ora le battute 1–2 hanno due versioni a scelta
  (`elijahRecDoppioPedale`): quella **predefinita** è la proposta di chi
  suona, tre note sole: i due re e in mezzo la – si♭ – sol – la, tutte sulla
  terza corda. Il sol del terzo accordo è una *scelta* fra le note stampate
  (la stampa lì ripete mi sol si♭). L'altra versione è la triade di prima.
  Dalla battuta 3 non è cambiato niente. **Non verificato**: mai suonata;
  quali strumenti abbiano questi accordi in orchestra dalle riduzioni non si
  vede (manca la partitura); la battuta 3, dove la stampa tiene ancora il re'
  in cima, resta com'era.
<!-- DIARIO:fine -->

## Le partiture, da scaricare

Tutti i PDF prodotti finora, in ordine cronologico. Sono **bozze di lavoro**, non
edizioni: leggi [lo stato di ogni brano](#i-brani-in-corso) prima di fidarti di una nota.

<!-- TABELLA-PDF:inizio -->
| Data | Brano | PDF | Caratteristiche | Per rigenerarlo |
|---|---|---|---|---|
| 2026-11-29 | Händel, Messiah, Overture | [overture-manoscritto-bozza](pdf/messiah-overture/overture-manoscritto-bozza.pdf) | Il manoscritto del maestro M. Vercesi come letto, tutte le battute, numerate (bozza: letta e controllata, non ancora suonata). | `make build/messiah-overture/overture-manoscritto-bozza.pdf` |
| 2026-11-29 | Händel, Messiah, Overture | [overture-manoscritto-bozza-voci](pdf/messiah-overture/overture-manoscritto-bozza-voci.pdf) | Come overture-manoscritto-bozza, con le tre voci colorate (alto rosso, medio blu, basso verde). | `make build/messiah-overture/overture-manoscritto-bozza-voci.pdf` |
| 2026-11-27 | Vivaldi, Concerto RV 93 | [rv93-primo-chitarra](pdf/vivaldi-rv93/rv93-primo-chitarra.pdf) | Primo movimento, chitarra sola: tutte le voci dell'autografo su un rigo (non ancora chitarristico), tempo ridotto. | `make build/vivaldi-rv93/rv93-primo-chitarra.pdf` |
| 2026-11-27 | Vivaldi, Concerto RV 93 | [rv93-primo-chitarra-voci](pdf/vivaldi-rv93/rv93-primo-chitarra-voci.pdf) | Come sopra, con le voci colorate: liuto rosso, violino I arancio, violino II blu, basso verde. | `make build/vivaldi-rv93/rv93-primo-chitarra-voci.pdf` |
| 2026-11-27 | Vivaldi, Concerto RV 93 | [rv93-primo-liuto-basso](pdf/vivaldi-rv93/rv93-primo-liuto-basso.pdf) | Primo movimento, chitarra sola: solo liuto e basso (tolti i layer dei violini). | `make build/vivaldi-rv93/rv93-primo-liuto-basso.pdf` |
| 2026-11-27 | Vivaldi, Concerto RV 93 | [rv93-primo-partitura](pdf/vivaldi-rv93/rv93-primo-partitura.pdf) | Primo movimento: le quattro parti come lette dall'autografo, per il confronto con la fonte. | `make build/vivaldi-rv93/rv93-primo-partitura.pdf` |
| 2026-11-20 | Mendelssohn, Elijah | [elijah](pdf/mendelssohn-elijah/elijah.pdf) | Introduzione e Overture, notazione classica. | `make build/mendelssohn-elijah/elijah.pdf` |
| 2026-11-20 | Mendelssohn, Elijah | [elijah-accordi](pdf/mendelssohn-elijah/elijah-accordi.pdf) | Sigle in stile jazz sopra il rigo e note strutturali dell'accordo colorate. Gli accordi sono dedotti dalle voci trascritte (vedi armonia/accordi.ly). | `make build/mendelssohn-elijah/elijah-accordi.pdf` |
| 2026-11-20 | Mendelssohn, Elijah | [elijah-sigle](pdf/mendelssohn-elijah/elijah-sigle.pdf) | Solo le sigle in stile jazz sopra il rigo, note in nero. | `make build/mendelssohn-elijah/elijah-sigle.pdf` |
| 2026-11-20 | Mendelssohn, Elijah | [elijah-tab](pdf/mendelssohn-elijah/elijah-tab.pdf) | Come sopra, con intavolatura. | `make build/mendelssohn-elijah/elijah-tab.pdf` |
| 2026-11-20 | Mendelssohn, Elijah | [elijah-voci](pdf/mendelssohn-elijah/elijah-voci.pdf) | Come sopra, con le voci in colori diversi (la voce di Elia in rosso). | `make build/mendelssohn-elijah/elijah-voci.pdf` |
| 2026-11-19 | Smetana, Vltava (La Moldava) | [moldava-due-voci](pdf/smetana-moldava/moldava-due-voci.pdf) | Come moldava-voci, con la seconda voce dell'introduzione: i clarinetti (battute 17-27) e la sesta inferiore dei flauti (28-35), in viola. Per studiare la partitura o per due chitarre: su una sola e' al limite. | `make build/smetana-moldava/moldava-due-voci.pdf` |
| 2026-11-19 | Smetana, Vltava (La Moldava) | [moldava-onda](pdf/smetana-moldava/moldava-onda.pdf) | Il tema con l'onda di semicrome sotto, al posto degli accordi. | `make build/smetana-moldava/moldava-onda.pdf` |
| 2026-11-18 | Händel, Messiah, «Comfort ye» | [comfort-ye-chitarra](pdf/messiah-comfort-ye/comfort-ye-chitarra.pdf) | Chitarra sola, con il testo sotto il canto. | `make build/messiah-comfort-ye/comfort-ye-chitarra.pdf` |
| 2026-11-18 | Händel, Messiah, «Comfort ye» | [comfort-ye-chitarra-accordi](pdf/messiah-comfort-ye/comfort-ye-chitarra-accordi.pdf) | Con sigle e note strutturali dell'accordo colorate. | `make build/messiah-comfort-ye/comfort-ye-chitarra-accordi.pdf` |
| 2026-11-18 | Händel, Messiah, «Comfort ye» | [comfort-ye-chitarra-tab](pdf/messiah-comfort-ye/comfort-ye-chitarra-tab.pdf) | Con intavolatura. | `make build/messiah-comfort-ye/comfort-ye-chitarra-tab.pdf` |
| 2026-11-18 | Händel, Messiah, «Comfort ye» | [comfort-ye-chitarra-voci](pdf/messiah-comfort-ye/comfort-ye-chitarra-voci.pdf) | Come sopra, con le quattro voci in colori diversi (canto in rosso). | `make build/messiah-comfort-ye/comfort-ye-chitarra-voci.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [allegro-bozza](pdf/messiah-overture/allegro-bozza.pdf) | Bozza di lavoro dell'Allegro: numero su ogni battuta, contato dall'inizio dell'Allegro come nel manoscritto. | `make build/messiah-overture/allegro-bozza.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [allegro-finale-bozza](pdf/messiah-overture/allegro-finale-bozza.pdf) | Bozza di lavoro: ultime 11 battute dell'Allegro, dal manoscritto. Un numero su ogni battuta, per il confronto. | `make build/messiah-overture/allegro-finale-bozza.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [allegro-shorts](pdf/messiah-overture/allegro-shorts.pdf) | Video verticali: due sistemi per pagina, voci colorate, intavolatura. | `make build/messiah-overture/allegro-shorts.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [allegro-voci-separate](pdf/messiah-overture/allegro-voci-separate.pdf) | Le quattro parti d'arco su righi separati (per studiare le voci). | `make build/messiah-overture/allegro-voci-separate.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-ariosa](pdf/messiah-overture/overture-ariosa.pdf) | Note grandi e larghe, per lo studio e la prima vista. | `make build/messiah-overture/overture-ariosa.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica](pdf/messiah-overture/overture-classica.pdf) | Edizione di riferimento: sola notazione con diteggiature, impaginazione da leggio. | `make build/messiah-overture/overture-classica.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-accordi](pdf/messiah-overture/overture-classica-accordi.pdf) | Sigle jazz sopra il rigo e note strutturali dell'accordo colorate. | `make build/messiah-overture/overture-classica-accordi.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-armonia](pdf/messiah-overture/overture-classica-armonia.pdf) | Come overture-classica, con le tre scritture dell'armonia: sigle jazz sopra il rigo, gradi e funzioni (in grassetto) sotto. | `make build/messiah-overture/overture-classica-armonia.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-armonia-la-minore](pdf/messiah-overture/overture-classica-armonia-la-minore.pdf) | La stessa Overture trasportata in la minore: le note cambiano, l'armonia scritta sotto resta identica. Senza diteggiature. | `make build/messiah-overture/overture-classica-armonia-la-minore.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-colori](pdf/messiah-overture/overture-classica-colori.pdf) | Come overture-classica, una voce per colore. | `make build/messiah-overture/overture-classica-colori.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-doppio-rigo](pdf/messiah-overture/overture-classica-doppio-rigo.pdf) | Doppio rigo (violino + basso) ad altezze reali. | `make build/messiah-overture/overture-classica-doppio-rigo.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-provenienza](pdf/messiah-overture/overture-classica-provenienza.pdf) | Colora le note che vengono dalle edizioni di riferimento. | `make build/messiah-overture/overture-classica-provenienza.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-senza-dita](pdf/messiah-overture/overture-classica-senza-dita.pdf) | Come overture-classica, senza diteggiature, corde e barre'. | `make build/messiah-overture/overture-classica-senza-dita.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-classica-tab](pdf/messiah-overture/overture-classica-tab.pdf) | Come overture-classica, con il rigo di intavolatura. | `make build/messiah-overture/overture-classica-tab.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-compatta](pdf/messiah-overture/overture-compatta.pdf) | Tutto in una pagina, spaziatura stretta. | `make build/messiah-overture/overture-compatta.pdf` |
| 2026-11-18 | Händel, Messiah, Overture | [overture-telefono](pdf/messiah-overture/overture-telefono.pdf) | Schermo del cellulare, voci colorate. | `make build/messiah-overture/overture-telefono.pdf` |
| 2026-11-18 | Smetana, Vltava (La Moldava) | [moldava](pdf/smetana-moldava/moldava.pdf) | Notazione classica. | `make build/smetana-moldava/moldava.pdf` |
| 2026-11-18 | Smetana, Vltava (La Moldava) | [moldava-accordi](pdf/smetana-moldava/moldava-accordi.pdf) | Sigle e note strutturali dell'accordo colorate. | `make build/smetana-moldava/moldava-accordi.pdf` |
| 2026-11-18 | Smetana, Vltava (La Moldava) | [moldava-voci](pdf/smetana-moldava/moldava-voci.pdf) | Le tre voci in colori diversi: canto rosso, onda e accordi blu, bassi e armonici verdi. | `make build/smetana-moldava/moldava-voci.pdf` |
<!-- TABELLA-PDF:fine -->

### Come rigenerarle

Servono [LilyPond](https://lilypond.org) 2.24 e `make`.

    make                               # tutte le edizioni, in build/<brano>/
    make BRANO=mendelssohn-elijah      # un solo brano
    make build/smetana-moldava/moldava.pdf    # una sola edizione
    make pubblica                      # ricompila, copia in pdf/ e aggiorna questa tabella

### Quali file modificare

Ogni brano è una cartella `brani/<brano>/`, divisa in strati indipendenti:

| Voglio cambiare… | File da modificare |
|---|---|
| una nota, un ritmo, una pausa | `brani/<brano>/music/*.ly`: una variabile per voce, una battuta per riga, preceduta dal suo numero (`%12`) e chiusa dal controllo di battuta |
| una diteggiatura, una corda, un barré | `brani/<brano>/dita/*.ly`: stesso ritmo delle note, scritto a spazi (`s4-3` = dito 3 sulla nota di quel quarto) |
| un accordo in sigla, un grado, una funzione | `brani/<brano>/armonia/*.ly` |
| quali voci stanno sul rigo, i colori, le dinamiche | `brani/<brano>/layers/*.ly` |
| il formato della pagina, la densità | `impaginazioni/*.ly` (comuni a tutti i brani) |
| che cosa stampa un PDF (impaginazione + opzioni) | `brani/<brano>/editions/<nome>.ly`: poche righe; copiarne una per fare una nuova edizione |
| una funzione o un'opzione comune | `lib/*.ly` (le opzioni sono elencate in `lib/opzioni.ly`) |

Le note sono in italiano (`do re mi`, `dod` = do diesis, `sib` = si bemolle;
`'` e `,` spostano l'ottava). Dopo ogni modifica si lancia `make`: se una battuta
non torna, LilyPond dice la riga. Dettagli in [brani/README.md](brani/README.md)
e più sotto in [Come si compila](#come-si-compila).

### Come contribuire

- **Suonare e riferire.** È il contributo più utile: apri un PDF, prova un
  passaggio, e scrivi in una *issue* la battuta e cosa non va (nota sbagliata,
  non sta sotto le dita, non rende l'effetto). Non serve conoscere LilyPond.
- **Rivedere con la scheda.** In [docs/revisione/](docs/revisione/) ci sono
  schede con la fonte sopra e la trascrizione sotto: si stampano, si spuntano,
  si fotografano.
- **Correggere i sorgenti.** Una battuta per riga: una *pull request* con la
  riga corretta e la fonte da cui viene è benvenuta.
- **Proporre un'altra soluzione.** Diteggiature e scelte di riduzione sono
  strati separati: si può aggiungere la propria senza cancellare quella che c'è.
- **Proporre un brano** di pubblico dominio, con la fonte.

**Tre regole per ogni contributo**, di una persona o di un assistente AI:

1. **Aggiorna [Ultimi lavori](#ultimi-lavori)** in testa a questo file con una
   voce datata: che cosa hai cambiato, perché, e che cosa non hai verificato.
   Deve bastare quella voce per capire l'ultimo lavoro fatto.
2. Di' se ogni nota è *letta* (da quale fonte), *dedotta* o *non verificata*.
3. Usa solo fonti di pubblico dominio o con licenza compatibile, e citale.

Se hai rigenerato i PDF, lancia `make pubblica` così la tabella resta allineata.

---

Un laboratorio: ridurre per **chitarra sola** musica nata per orchestra, coro o
ensemble (Händel, Mendelssohn, Vivaldi, Smetana), scrivendo le partiture in
LilyPond con l'aiuto di un assistente AI, e capire **quanto di questo lavoro si
può davvero affidare all'AI** e quanto va riletto, corretto e ascoltato da un
chitarrista.

È un cantiere aperto. Quasi tutto quello che c'è qui è una **bozza da
verificare**, non un'edizione.

## Il processo che stiamo seguendo

1. **Fonte.** Si parte da edizioni di pubblico dominio (IMSLP) o dal manoscritto;
   i PDF stanno in `brani/<brano>/fonti/`.
2. **Lettura.** L'AI legge la scansione battuta per battuta, con una griglia dei
   nomi delle note sovrapposta al rigo, e scrive le note in LilyPond.
3. **Strati.** Note, diteggiature, armonia, impaginazione stanno in file
   separati, così ogni scelta si può cambiare senza toccare le altre.
4. **Verifica avversariale.** Un secondo lettore, che non ha visto il lavoro del
   primo, confronta la trascrizione con la stampa partendo dal presupposto che
   sia sbagliata: prima i ritmi, poi le altezze. Dove esistono due edizioni si
   incrociano.
5. **Controllo automatico.** Uno script verifica che il basso stia sotto il
   canto e che le note stiano sotto le dita.
6. **Revisione umana.** Si stampa una *scheda di revisione* (fonte sopra,
   trascrizione sotto), si suona, si ascolta, si annota. È il passo che decide.

![Scheda di revisione: la fonte sopra, la trascrizione sotto](docs/img/scheda-revisione-elijah.png)

La scheda si genera con `strumenti/scheda_revisione.py`; un esempio completo è
[docs/revisione/elijah-overture-57-77.pdf](docs/revisione/elijah-overture-57-77.pdf).

## I tre criteri (e dove l'AI aiuta davvero)

Ogni battuta va giudicata tre volte, e sono tre giudizi diversi:

| Criterio | Domanda | Che cosa può fare l'AI | Che cosa resta al chitarrista |
|---|---|---|---|
| **Concordanza** con l'originale | Le note e i ritmi sono quelli della fonte? | Leggere, confrontare, far controllare da un secondo lettore. Funziona, ma sbaglia: vedi sotto. | Decidere i casi dubbi, soprattutto dove le edizioni non coincidono. |
| **Idiomaticità** ("chitarrabilità") | Sta sotto le dita? Suona naturale sullo strumento? | Controlli meccanici: estensione, apertura della mano, incroci delle voci. | Tutto il resto: diteggiatura, posizione, fatica, velocità. Si capisce solo suonando. |
| **Effetto** | Dà l'illusione dell'originale? | Proporre soluzioni (ottave, armonici, arpeggi al posto di accordi tenuti, dinamiche per voce). | Giudicare all'ascolto, e avere il coraggio di cambiare le note, come fa Villa-Lobos, quando l'effetto lo chiede. |

Per "chitarrabilità" il termine in uso è **idiomaticità**: una scrittura è
*idiomatica* quando sfrutta ciò che lo strumento fa bene (corde a vuoto,
posizioni fisse, armonici, campanelas). *Suonabilità* indica solo il livello
minimo: che il passo si possa eseguire.

### Perplessità, dichiarate

- **L'AI legge male più spesso di quanto sembri.** Nell'Overture di Elijah i
  controlli indipendenti hanno trovato 14 errori in battute già date per
  buone: ritmi invertiti, alterazioni mancanti, una nota legata che era
  ribattuta, accordi sbagliati. Senza il secondo lettore sarebbero rimasti.
- **L'AI non sente e non suona.** Tutto ciò che riguarda idiomaticità ed effetto
  è scritto "a tavolino": plausibile, mai provato. Tre errori li ha trovati
  l'orecchio del chitarrista prima dei controlli.
- **L'AI dichiara le incertezze, ma non sempre.** Più volte una lettura
  "dedotta" si è rivelata sbagliata. Regola adottata: ogni nota è *letta*,
  *dedotta* o *non verificata*, e va scritto quale.
- **Il costo della verifica è alto.** Controllare richiede più lavoro che
  scrivere. Resta da capire se, sommando tutto, si risparmia tempo rispetto a
  trascrivere a mano, o se il vantaggio è un altro: poter generare dalla stessa
  musica versioni, livelli e materiali di studio diversi.
- **Quanta libertà?** Una riduzione fedele nota per nota spesso non è
  chitarristica. Dove finisce la trascrizione e dove comincia una nuova
  scrittura è una decisione musicale, non tecnica.

## Il tempo, il sacrificio e la fermata

Godere delle note della chitarra richiede suonare, fermarsi, ascoltare e
contemplare ogni onda che un suono propaga. La «fermata» musicale, sulla
chitarra classica, è quasi il comportamento normale, e un obbligo: una
riduzione che non lascia il tempo di ascoltare non funziona, per quanto sia
fedele.

Ne seguono tre scelte, da tenere presenti in ogni brano:

- **abbassare il tempo**, anche di molto. Vale soprattutto per il primo
  movimento dell'RV 93 e per l'Overture dell'Elijah;
- **sacrificare note**: non tutto quello che è nella partitura può stare sotto
  le dita, e non tutto serve a far sentire l'orchestra;
- **cercare un effetto** che suggerisca quello che non si può suonare, invece
  di ammucchiare voci.

Il Concerto RV 93, paradossalmente, è uno dei più difficili da rendere
completo sulla chitarra. Non è questione di estensione: le voci si pestano i
piedi, anche visivamente sul rigo. Il nodo è la manualità, soprattutto i bassi
veloci da fare con il pollice, molto difficili mentre le altre dita portano il
resto. La versione «tutte le voci su un rigo» serve a vedere che cosa c'è, non
a essere suonata così.

Le trascrizioni non sono testi sacri. Il manoscritto fissa le scelte nate a
lezione; diteggiature e modi di suonare possono cambiare, e ogni chitarrista
decide secondo l'effetto che vuole trasmettere. Per questo le diteggiature sono
layer separati: quella del manoscritto è una, le osservazioni di chi suona ne
faranno altre, senza cancellarla.

### Come lavora il maestro

Dalla riduzione per pianoforte alla chitarra non si copia: si sceglie. Il
maestro M. Vercesi **sceglie il voicing** di ogni accordo, **sacrifica la
quinta** quando serve, cerca di **non sbilanciare le voci**, **sposta le
ottave** dove occorre, e vuole che la disposizione sia adatta allo strumento e
che **le voci si comportino correttamente**, anche quando per questo si
incrociano. *(Descrizione del chitarrista che ha preso le lezioni.)* È il
criterio con cui vanno lette le differenze tra la riduzione e il manoscritto, e
quello a cui dovrebbero tendere le riduzioni scritte qui.

## Da fare: imparare da chi l'ha già fatto

La struttura di questi sorgenti (note, diteggiature, armonia, impaginazioni ed
edizioni in file separati) è nata strada facendo. **Non è ancora stata
confrontata con le buone pratiche** di chi pubblica con LilyPond da anni, e va
fatto, per due scopi: rendere i sorgenti più manutenibili, componibili e a
strati, in modo che ognuno incida la versione che vuole; e dare ai modelli
esempi e regole da cui imparare gli schemi giusti, invece di reinventarli.

Da dove partire (elenco da verificare e completare, non ancora studiato):

- i manuali di LilyPond: *Learning Manual* e *Notation Reference*, in
  particolare i consigli su come organizzare i file, le variabili, i `\tag` e
  le parti estratte da una stessa musica;
- [openLilyLib](https://github.com/openlilylib) e il suo *edition-engraver*,
  che applica correzioni e ritocchi a una partitura senza toccare le note: è
  la stessa idea dei nostri layer, fatta da chi la usa per edizioni vere;
- i sorgenti pubblicati su [Mutopia](https://www.mutopiaproject.org) e i
  progetti di edizione che tengono la musica sotto git, per vedere come
  nominano le voci, dividono i file e segnano le fonti;
- le edizioni di manoscritti (segni editoriali, note critiche, che cosa è
  letto e che cosa è congettura), per dare una forma a quello che qui
  scriviamo nei commenti.

Il risultato atteso è un documento di regole (`docs/`), da applicare ai brani
esistenti e da far leggere all'assistente prima di ogni lavoro.

## I brani in corso

| Brano | Stato | Da risolvere |
|---|---|---|
| **Händel, Messiah, Overture** (`messiah-overture`), trascrizione di M. Vercesi | Manoscritto completo nelle fonti e letto tre volte (Grave 1–12, Allegro 1–85), la terza col confronto della riduzione per pianoforte; diteggiature, sigle e confronto a tre righe; le altre edizioni sono ancora le bozze dalle parti d'arco | Terzo sguardo dove i due lettori non concordano; prova sullo strumento; poi sostituire le bozze con il testo del manoscritto e riportare le diteggiature; diteggiature del maestro M. Vercesi |
| **Händel, Messiah n. 2, «Comfort ye»** (`messiah-comfort-ye`) | Battute 1–13 | Battute 14–37 |
| **Mendelssohn, Elijah, Introduzione e Overture** (`mendelssohn-elijah`) | Recitativo completo; Overture intera, 77 battute; ritmi e altezze verificati; fine confrontata su due edizioni | Voci interne delle battute 39–56; secondo controllo delle 57–77; battuta 71 (sol o sol♯: le edizioni non coincidono); mai provata sullo strumento |
| **Vivaldi, Concerto RV 93** (`vivaldi-rv93`) | Primo movimento (51 battute) riletto dall'autografo e controllato da un secondo lettore, tutte le voci su un rigo; la prima versione, da un arrangiamento moderno, è stata tolta | Renderlo chitarristico (tempo, note da sacrificare); Largo e terzo movimento |
| **Smetana, Vltava** (`smetana-moldava`) | Esperimento: 74 battute, i flauti dell'introduzione in una sola linea, tema sulla quarta corda | In pausa: revisione dell'effetto da parte del chitarrista |

### Come appaiono oggi

**Messiah, Overture**: in nero ciò che viene dalla trascrizione, in viola le
bozze prese dalle edizioni di riferimento.

![Messiah, Overture: provenienza delle note](docs/img/messiah-provenienza.png)

**Elijah**: il recitativo con la voce (rosso), gli accordi degli ottoni (blu) e
il basso (verde), poi l'inizio della fuga.

![Elijah: recitativo e inizio dell'Overture](docs/img/elijah-voci.png)

Lo stesso con le sigle degli accordi e le note strutturali colorate
(fondamentale, terza, quinta, settima):

![Elijah: sigle e note dell'accordo](docs/img/elijah-accordi.png)

**La Moldava**: l'introduzione dei due flauti e il tema, alla maniera del
Preludio n. 1 di Villa-Lobos.

![La Moldava](docs/img/moldava-voci.png)

**«Comfort ye»**: il canto col testo, da cantare o da suonare.

![Comfort ye](docs/img/comfort-ye.png)

## Dove leggere il resto

- [IDEE.md](IDEE.md): idee, piano di lavoro, cose da decidere, stato di ogni brano.
- [docs/cronologia-chat.md](docs/cronologia-chat.md): la conversazione con
  l'assistente, per risalire alle scelte (istantanea, solo testo).
- [brani/README.md](brani/README.md): come è fatta la cartella di un brano.
- [docs/modificare-i-layer.md](docs/modificare-i-layer.md): come cambiare a mano una nota, un dito o una sigla, e come provarlo.
- [docs/segni-chitarra.md](docs/segni-chitarra.md): come si incidono i segni della chitarra classica.
- [LICENZE.md](LICENZE.md): le licenze. In breve: codice MIT; riduzioni scritte qui e testi CC BY-SA 4.0;
  fonti di pubblico dominio; l'Overture del Messiah a diritti riservati del
  maestro M. Vercesi.
- [README.en.md](README.en.md): questo file in inglese. L'italiano fa fede; la
  traduzione si rigenera, non si corregge a mano.

## Come si compila

    make                                                # tutte le edizioni di tutti i brani, in build/<brano>/
    make BRANO=messiah-overture                         # un solo brano
    make build/messiah-overture/overture-classica.pdf   # una sola edizione
    make stampa BRANO=messiah-overture IMPAGINAZIONE=ariosa DITA=nessuna TAB=si COLORI=si   # combinazione a scelta

Ogni brano ha la sua cartella in `brani/`; funzioni e impaginazioni sono in
comune. La musica è divisa in strati indipendenti:

| Cartella                   | Contenuto                                                      |
|----------------------------|----------------------------------------------------------------|
| `brani/<brano>/music/`     | solo note e durate, una variabile per voce, una battuta per riga |
| `brani/<brano>/dita/`      | diteggiature, corde e barré: un file per diteggiatura          |
| `brani/<brano>/armonia/`   | l'armonia battuta per battuta: accordi, gradi e funzioni       |
| `brani/<brano>/layers/`    | assemblaggio delle voci, dinamiche, provenienza, ritocchi      |
| `brani/<brano>/editions/`  | ricette: impaginazione + diteggiatura + opzioni + partitura    |
| `brani/<brano>/fonti/`     | foto del manoscritto e altre fonti                             |
| `brani/<brano>/brano.ly`   | l'unico file che un'edizione include per avere tutto il brano  |
| `impaginazioni/`           | formato pagina, grandezza e densità delle note (comuni)        |
| `lib/`                     | funzioni e opzioni comuni a tutti i brani                      |

Brani:

- `messiah-overture`: Händel, Overture del Messiah, trascrizione di M. Vercesi.
- `messiah-comfort-ye`: Händel, Messiah n. 2, recitativo «Comfort ye my people», riduzione per chitarra sola (battute 1–13, in bozza).
- `mendelssohn-elijah`: Mendelssohn, Elijah: il recitativo iniziale con un basso e l'Overture intera (77 battute), schizzo per chitarra sola.
- `smetana-moldava`: Smetana, Vltava: esperimento per chitarra sola (74 battute): i due flauti intrecciati dell'introduzione e il tema alla maniera di Villa-Lobos.
- `vivaldi-rv93`: Vivaldi, Concerto in re maggiore RV 93: primo movimento dall'autografo, controllato da un secondo lettore.

| Impaginazione | Aspetto                                                              |
|---------------|----------------------------------------------------------------------|
| `classica`    | A4 da leggio, circa quattro battute per rigo, margini ampi           |
| `ariosa`      | A4, note grandi e larghe, per lo studio e la prima vista             |
| `compatta`    | A4, spaziatura stretta: tutto in una pagina                          |
| `telefono`    | pagina stretta e alta per lo schermo del cellulare                   |
| `shorts`      | A6 per video verticali, due sistemi per pagina                       |

| Edizione                        | Cosa stampa                                              |
|---------------------------------|----------------------------------------------------------|
| `overture-classica`             | Grave + Allegro, sola notazione con diteggiature         |
| `overture-classica-tab`         | come sopra, con il rigo di intavolatura                  |
| `overture-classica-colori`      | come sopra, una voce per colore                          |
| `overture-classica-senza-dita`  | senza diteggiature, corde e barré                        |
| `overture-classica-doppio-rigo` | doppio rigo (violino + basso) ad altezze reali           |
| `overture-classica-armonia`     | sigle jazz sopra, gradi e funzioni sotto il rigo         |
| `overture-classica-accordi`     | sigle jazz e note strutturali dell'accordo colorate      |
| `overture-classica-provenienza` | in colore le note prese dalle edizioni di riferimento    |
| `overture-classica-armonia-la-minore` | la stessa, trasportata in la minore                |
| `overture-ariosa`               | note grandi e larghe                                     |
| `overture-compatta`             | tutto in una pagina                                      |
| `overture-telefono`             | per il cellulare, voci colorate                          |
| `allegro-voci-separate`         | le quattro parti d'arco dell'Allegro su righi separati   |
| `allegro-bozza`                 | l'Allegro da solo, con il numero su ogni battuta         |
| `allegro-finale-bozza`          | ultime 11 battute dell'Allegro, dal manoscritto (bozza)  |
| `allegro-shorts`                | video verticali, voci colorate, intavolatura             |

Le opzioni di un'edizione (`intavolatura`, `coloriVoci`, `sigle`, ...) sono
elencate in `lib/opzioni.ly`. Per aggiungere un brano: vedi
[brani/README.md](brani/README.md).

## Crediti e fonti

Vedi anche il [ringraziamento](#ringraziamento) in testa.

La trascrizione per chitarra è di **M. Vercesi**; questo repository la
incide con LilyPond a partire dal suo manoscritto. Dove il manoscritto non
è ancora stato letto, le battute sono bozze segnate come tali nei file di
`music/`.

Per le note di Händel (dominio pubblico) si confrontano:

- l'edizione di riferimento: la riduzione per pianoforte di T. Tertius Noble
  e Max Spicker, G. Schirmer 1912 (dominio pubblico, IMSLP #11870), ora in
  `brani/messiah-overture/fonti/`;
- la partitura orchestrale in LilyPond delle Éditions Nicolas Sceaux
  (<https://github.com/nsceaux/nenuvar>, CC BY-SA 4.0), usata solo per
  confronto: nessun suo file è copiato in questo repository.

## La prima versione (2023)

Le immagini della prima incisione dell'Overture del Messiah, prima di questo lavoro:

![handels-messiah-overture-classical-guitar-1](https://user-images.githubusercontent.com/1033682/234232971-55f6bd90-d719-4058-944b-e0f909e71b0a.svg)
![handels-messiah-overture-classical-guitar-2](https://user-images.githubusercontent.com/1033682/234232975-840bd671-ea86-4726-a90b-08a999295f38.svg)
![handels-messiah-overture-classical-guitar-3](https://user-images.githubusercontent.com/1033682/234232978-c58dcacf-fe17-4ff9-aa67-bd7e1f981bb3.svg)
![handels-messiah-overture-classical-guitar-4](https://user-images.githubusercontent.com/1033682/234232981-4bc105c3-a713-4ffe-9c95-431ce8b13b97.svg)
![handels-messiah-overture-classical-guitar-5](https://user-images.githubusercontent.com/1033682/234232984-5604352d-f330-46ac-968b-3563e0bfd7b7.svg)
![handels-messiah-overture-classical-guitar-6](https://user-images.githubusercontent.com/1033682/234232988-8781caeb-fcb0-40c6-811c-129388cb474d.svg)
![handels-messiah-overture-classical-guitar-7](https://user-images.githubusercontent.com/1033682/234232990-b480c772-b0ad-4036-8690-35eb4040d884.svg)

![TheMessiah-1](https://user-images.githubusercontent.com/1033682/231300989-e09c048a-1281-4226-b93b-a779d9733a79.svg)
![TheMessiah-2](https://user-images.githubusercontent.com/1033682/231300991-9fb03c67-d6a5-42e7-adbe-8379de6ccc38.svg)
![TheMessiah-3](https://user-images.githubusercontent.com/1033682/231300997-70f13292-0ef7-42d8-9539-0756c4f303b5.svg)
![TheMessiah-4](https://user-images.githubusercontent.com/1033682/231301000-028f501a-40c7-4a4b-beab-0958c6a0852f.svg)

[TheMessiah.pdf](https://github.com/montoyaedu/TheMessiah/files/11205354/TheMessiah.pdf)
