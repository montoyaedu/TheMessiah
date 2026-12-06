# Diario dei lavori (voci più vecchie)

Le voci recenti sono in testa al [README](../README.md#ultimi-lavori). Qui
scendono quelle più vecchie, sempre dalla più recente.

- **2026-12-04 · Esperimento: lo stesso compito a quattro assistenti diversi.**
  Quattro «rami», ognuno sul suo branch e con un assistente diverso, hanno
  scritto voce interna e sigle delle battute 39–56 dell'Ouverture di Elijah
  dalla riduzione Novello, con la stessa catena (lettore, secondo lettore,
  integratore). Tre rami hanno riempito tutte e 18 le battute; il quarto non è
  riuscito a leggere la pagina, ha lasciato le battute vuote e lo ha detto.
  Le tre letture sono state poi giudicate alla cieca, contro la scansione, da
  due giudici indipendenti, che danno la stessa graduatoria: il ramo di
  controllo non ha errori nelle note che suonano sui tempi e ha da 1 a 3 valori
  discutibili su 154 note; il ramo c ha 3 errori nei suoni e 6–8 nella voce
  interna; il ramo b 9 e 19–23. I tre rami che hanno letto hanno speso quantità
  simili di token in uscita (370–400 mila), il quarto meno della metà.
  **Su `main` non è stata portata nessuna delle quattro versioni**: le battute
  39–56 restano vuote finché non si sceglie. **Non verificato**: nessuna persona
  ha controllato le note; i giudici sono lettori anch'essi e usano due degli
  assistenti in gara; è una sola prova per ramo su un solo compito; le battute
  semplificate dal controllo di suonabilità non sono state valutate
  musicalmente né suonate. Aggiunto lo strumento che conta i token dai registri
  degli agenti.
- **2026-12-04 · Strumento: controllo delle voci interne.** Il controllo
  «questa voce interna sta sotto le dita insieme a canto e basso?», che finora
  era uno script usa e getta dell'assistente, è ora uno strumento del
  repository: battuta per battuta dice OK oppure elenca i problemi (fuori
  estensione, incroci, coppie o terne di note che non si prendono insieme).
  Provato sulle battute 57–77 di Elijah, dove conferma lo stato attuale. È un
  controllo meccanico: non dice se il passo si suona bene a tempo. Serve anche
  come base comune per un esperimento di confronto tra assistenti diversi
  sullo stesso compito (Elijah, battute 39–56), che parte adesso.
- **2026-12-02 · Docker funziona su Mac (verifica).** Collaudato dal
  chitarrista su un Mac con Colima: l'immagine si costruisce e `./musica`
  risponde «nessun errore». Per arrivarci sono serviti due ritocchi: i tentativi
  ripetuti allo scaricamento dei pacchetti, e i **percorsi completi** passati a
  LilyPond (con quelli relativi, dentro il contenitore, non trovava il file;
  il perché esatto non l'ho accertato). Gli stessi percorsi completi sono ora
  in tutte le regole del Makefile. **Provato sul Mac solo `./musica`**;
  `./musica prova`, `pubblica` e `confronto` non ancora. Aggiunto `./musica
  diagnosi`, che mostra che cosa vede il contenitore.
- **2026-12-02 · Docker: primo collaudo su Mac, fallito allo scaricamento.** Lo
  script `./musica` parte e costruisce l'immagine, ma su un Mac (Colima) la
  costruzione si è fermata con «Hash Sum mismatch» su cinque pacchetti di
  Ubuntu: file arrivati alterati dalla rete, non un errore dell'elenco. Ora
  l'immagine scarica un file per volta, senza cache intermedie, e riprova fino
  a cinque volte. **Non verificato**: dove lavora l'assistente Docker non gira;
  resta da rifare la prova sul Mac. Aggiunta alla guida una sezione sui
  problemi di costruzione.
- **2026-12-02 · Docker, avviso sullo stato, README in inglese.** (1) Un
  contenitore Docker con tutto l'ambiente (LilyPond 2.24, make, Python, poppler)
  e lo script `./musica` per usarlo da fuori: `./musica prova G4`, `./musica`,
  `./musica pubblica`. **Non provato**: dove lavora l'assistente Docker non
  gira, quindi né l'immagine né lo script sono mai stati eseguiti; è
  controllata solo la sintassi dello script, e l'elenco dei pacchetti ricalca
  l'ambiente in cui tutto funziona. Va provato su un Mac. (2) L'avviso in testa
  diceva ancora che il manoscritto era inciso solo in parte: aggiornato. (3) Il
  README in inglese è riallineato a questo (tradotto dall'assistente, non
  riletto da un madrelingua).
- **2026-12-02 · README: il manuale in alto.** Il riassunto in cinque passi di
  come cambiare a mano una nota, un dito o una sigla, e come provarlo, è ora in
  testa al README, subito dopo l'avviso sullo stato, con il rimando alla guida
  completa. *Solo testo.*
- **2026-12-02 · Modificare i layer a mano: guida e comandi di prova.** Una
  guida passo passo (trovare la riga, come si legge, provare, dichiarare la
  fonte, farsi una diteggiatura propria) e due comandi: `make prova
  BATTUTA=G4` incide in pochi secondi solo il rigo che contiene quella battuta,
  con riduzione e manoscritto sopra; `make verifica` dice se una battuta non
  torna o se un segno è rimasto senza nota. **Cambia una regola di lavoro**:
  finora note e diteggiature del manoscritto venivano rigenerate
  dall'assistente a partire da file tenuti fuori dal repository, e una modifica
  a mano sarebbe stata sovrascritta; da ora i file in `brani/` sono la fonte e
  si modificano direttamente (scritto anche in `CLAUDE.md`). Provati i due
  comandi su una battuta; la guida non è ancora stata seguita da una persona.
- **2026-12-01 · Messiah, Grave 1 e 4: diteggiature corrette dal chitarrista (suonando).**
  Battuta 1: l'1 accanto al si si confondeva col punto di valore; ora è a
  sinistra della nota. Battuta 4, secondo accordo: il 2 e il 3 stanno accanto
  alle note interne a cui si riferiscono (si e re♯), non sopra e sotto
  l'accordo. Terzo accordo: 1 al si del basso, niente sul sol, 3 al re, 4 al
  sol acuto (prima c'erano un 3 sotto e un «4?» messo sull'accordo seguente:
  tolto, era con ogni probabilità lo stesso 4). **Corrette su indicazione di
  chi suona, e verificate sul ritaglio di queste due battute.** I ritagli del
  manoscritto sono ora in grigio, senza dominanti di colore.
- **2026-12-01 · Tutti i brani: più aria attorno a diteggiature e segni.** Dita,
  numeri di corda, lettere della mano destra, scritte e segni stavano troppo
  vicini alle note. Ora una regola della libreria comune li allontana un po'
  (sopra, sotto, e di lato per i comandi `\sx` e `\dx`). Vale per tutti i
  brani; tutte le edizioni e i tre PDF di confronto sono rigenerati. **È una
  prima taratura, da giudicare suonando**: ho guardato una sola pagina, a metà
  risoluzione, e nelle battute fitte i segni restano stretti. Si regola con
  pochi numeri in un punto solo.
- **2026-12-01 · Messiah, Allegro 63–85: terza lettura. La rilettura è completa.**
  **Undici battute cambiano**: 64, 67 (la testa col «4» è un do acuto; il mi
  legato passa alla voce di mezzo), 70, 71, 79 e 80 (le note del terzo tempo
  sono di metà), 81, 83 (un do nell'accordo del basso), più tre legature (66→67,
  69→70, 72→73). Confermati i punti su cui i primi due lettori non erano
  d'accordo (63, 64, 65, 68, 69) e gli accordi finali di 75 e 82. **Battuta 74:
  dopo l'accordo sulla pagina non c'è niente**, nemmeno a tratto leggero; il
  soggetto resta *dedotto* (lo dicono il chitarrista e la riduzione). Alla 85 il
  maestro scrive solo l'ottava mi–mi, senza la terza che la riduzione ha. Con
  questo **tutte le battute del manoscritto hanno avuto tre letture**: in tutto
  la terza ha cambiato 4 battute del Grave e 33 dell'Allegro. La terza lettura
  è di un solo lettore per gruppo di battute e non è a sua volta controllata.
  Non incisa: una quarta voce alle battute 50, 58 e 64. Indecidibili: 63 (fa♯
  o sol), 64, 66, 71, 81. *Non ho riguardato i PDF rigenerati.*
- **2026-12-01 · Messiah, Allegro 21–62: terza lettura con la riduzione.**
  **Quattordici battute cambiano**: 21 (un mi di metà in più), 27 (la legatura
  tra gli accordi), 30 e 31 (basso col punto), 40, 41 (il basso comincia con
  una pausa di ottavo, non col do legato), 43 (basso sol, non la), 45, 46 (un
  la in più), 48 (un do nel basso dove c'era un vuoto), 55, 58 (quarti invece
  di ottavi: **dedotto**, sicurezza medio-bassa), 61, 62 (il si del basso è
  legato alla 63). Le altre sono confermate, comprese le correzioni del secondo
  lettore ai bassi (45, 50, 54); la stanghetta dubbia tra 21 e 22 è giusta;
  nessuna linea intera mancante. **Un solo lettore per battuta.** Non incise:
  una quarta voce alla 58 e alla 50 (servirebbe una voce in più). Indecidibili:
  23, 26, 29, 31, 39, 52, 55, 61 e altri, elencati nei file. Dieci battute
  (44–57) lette solo a mezzo ingrandimento. Le battute 63–85 sono ancora in
  rilettura. *Non ho riguardato i PDF rigenerati.*
- **2026-12-01 · Messiah, Allegro 1–20: terza lettura, e un errore dei PDF di confronto.**
  **L'inizio dell'Allegro «diviso male» era un difetto nostro di
  impaginazione, non di lettura**: nei PDF di confronto ogni battuta è incisa
  a parte nella larghezza della sua battuta nella foto; la prima, con chiave,
  tonalità e tempo, non ci stava e sforava, così la sua stanghetta cadeva
  dentro la seconda. Ora una battuta che non ci sta viene stretta in
  orizzontale (succede a due: Allegro 1 e Grave 12). Manoscritto, sorgente e
  misure erano giusti, e la riduzione conferma la divisione. Terza lettura
  delle battute 1–20 con la riduzione: **otto battute ritoccate** (5, 7, 8, 10,
  11, 15, 19, 20: una pausa e una testa doppia che non c'erano, tre legature,
  il do naturale alla 10, le teste della 11 ridistribuite tra le voci); il do♯
  della battuta 6 è confermato; nessuna linea intera mancante. **Un solo
  lettore.** Poco sicuri: il fa♯ aggiunto alla 8 (dedotto), il basso e il la
  della 11. Indecidibili: 12, 18, 19, 20. Le battute 21–85 sono ancora in
  rilettura. *Ho guardato una pagina del PDF (Allegro 1–7).*
- **2026-12-01 · Messiah: sigle degli accordi sull'incisione del manoscritto.**
  Analisi armonica di tutte le battute (Grave 1–12, Allegro 1–85) fatta sulla
  riduzione Schirmer: sigle sopra ogni battuta incisa, gradi in mi minore nei
  commenti del sorgente. **È un'analisi nostra, dedotta: niente di questo è
  scritto nelle fonti; un solo lettore, non controllata.** Nelle entrate a voce
  sola (Allegro 1–4, 16) l'armonia è solo sottintesa; una ventina di punti sono
  segnati dubbi nel file. Rispetto alle vecchie sigle del Grave cambiano le
  battute 3, 8, 11 e soprattutto la 12. Le sigle sono un layer: di default ci
  sono nella bozza dal manoscritto e nei tre PDF di confronto, e si tolgono
  con un'opzione. Annotato nel README **come lavora il maestro** (sceglie il
  voicing, sacrifica la quinta, non sbilancia le voci, sposta le ottave, cura
  il comportamento delle voci), dalle parole del chitarrista. **La terza
  lettura dell'Allegro è stata interrotta e non ha lasciato risultati**: le
  note dell'Allegro sono ancora quelle del secondo lettore. *Ho guardato una
  pagina del PDF a tre righe (Grave 5–12).*
- **2026-12-01 · Messiah: confronto a tre righe (riduzione, manoscritto, incisione).**
  Misurate le battute della riduzione Schirmer sulle quattro pagine a stampa:
  l'Allegro conta esattamente 85 battute fino all'accordo finale, e il Grave è
  scritto per esteso due volte (le nostre 12 battute sono la prima). Nuovo PDF
  a tre righe: sopra le battute della riduzione, in mezzo il manoscritto, sotto
  l'incisione. Manoscritto e incisione restano allineati battuta sotto battuta;
  ogni battuta della riduzione **comincia** sopra la sua, a scala ridotta e
  uguale per tutto il rigo, quindi non ne riempie la larghezza. La stampa
  conferma che alla battuta 74 dopo l'accordo c'è il soggetto. **Ho guardato
  solo la prima pagina.** Le sigle degli accordi non ci sono ancora: l'analisi
  armonica è in corso. Le note dell'Allegro sono ancora quelle di prima della
  terza lettura.
- **2026-12-01 · Messiah, Grave: terza lettura con la riduzione per pianoforte.**
  Aggiunta alle fonti la riduzione Schirmer 1912 (pubblico dominio), quella da
  cui è partito il maestro. Il Grave è stato riletto a forte ingrandimento
  confrontandolo con lei: **quattro battute cambiano**. Alla **8 c'erano
  davvero le terze** (segnalate dal chitarrista; sono anche nella riduzione),
  il basso del terzo tempo è il mi grave e sul quarto c'è un fa♯; alla 11 la
  voce interna è la–sol in ottavi; alla 12 c'è un la sotto il do♯. Otto battute
  confermate. **Una sola lettura, non ancora controllata da un secondo
  lettore.** Poco sicuri: il re♯ e il ritmo del basso alla 8, la fine della 12
  (foto sfocata). Non aggiunte perché sulla pagina non si vedono, ma presenti
  nella riduzione: note alle battute 1, 3, 6, 8, 10 e 12 (elencate nel file).
  Parole rilette: «Barré 5 corde» (il 5 regge), «Barré 4 corde», «Stop al
  pollice», «TR» (confermato: la riduzione ha il trillo lì). L'Allegro è ancora
  in rilettura.
- **2026-12-01 · Messiah, manoscritto: barré fino al basso, battuta 74, terza lettura avviata.**
  (1) Le parentesi di barré possono ora abbracciare più voci: in otto battute
  dell'Allegro (55, 56, 58, 59, 69, 70, 77 fino al basso; 32 fino alla voce di
  mezzo) scendono fin dove le fa scendere il maestro. Alla 62 no: il basso non
  ha una nota in quell'istante. (2) Alla battuta 74, dopo l'accordo, è aggiunto
  il soggetto (si sol fa♯-mi): **dedotto, su indicazione del chitarrista**; sulla
  pagina c'è solo l'accordo. (3) Il chitarrista segnala che mancano note (per
  esempio le terze alla battuta 8 del Grave) e che l'inizio dell'Allegro è
  diviso male: **è in corso una terza lettura** di tutte le battute a
  ingrandimento maggiore, col confronto con le parti d'arco dove le abbiamo
  (Grave, Allegro 1–38). **Finché non arriva, le note sono quelle di prima.**
  La riduzione per pianoforte non è nel repository: per le battute 39–85 non
  c'è ancora un originale con cui confrontare. *Non ho riguardato i PDF.*
- **2026-12-01 · Tutti i brani: note insieme sulla stessa verticale.** Le note
  di voci diverse che si suonano insieme venivano spostate di lato anche quando
  non serviva (succede quando due voci hanno il gambo dalla stessa parte), e
  distraevano nella lettura. Ora una regola della libreria comune le rimette
  in colonna, **tranne** quando due teste di voci diverse sono sullo stesso
  posto o su posti vicini (rigo–spazio), dove lo spostamento serve. Vale per
  tutti i brani; tutte le edizioni e i due PDF di confronto sono rigenerati.
  **Verificato** su un esempio di prova e su una pagina del confronto (Allegro
  8–16); gli altri brani si compilano ma non li ho riguardati. Da tenere
  d'occhio: gambi di voci diverse che ora coincidono, e gli unisoni, che
  restano affiancati.
- **2026-12-01 · Messiah, Grave 5: dove vale il «Barré 4 corde».** Su
  indicazione del chitarrista il barré è spostato dall'inizio della battuta
  all'**accordo del terzo tempo (do♯ mi la sol), al III tasto**: lascia libera
  la quinta corda per il la basso a vuoto e tiene un minimo di legato. Il
  «(III)» sopra l'accordo è un'aggiunta sua, non è sulla pagina, ed è inciso in
  corsivo tra parentesi come le altre cose non scritte dal maestro. Aggiunto al
  README che le trascrizioni non sono testi sacri: ogni chitarrista decide, e
  le diteggiature restano layer separati. *Non ho riguardato i PDF rigenerati.*
- **2026-12-01 · Messiah, manoscritto: «Barré 4 corde», non «a cerniera».**
  Le parole sotto il secondo rigo del Grave erano state lette «BARRE' A
  CERNIERA» da due lettori e riportate così ovunque: **era sbagliato**. Il
  chitarrista le ha corrette: sono «BARRE 4 CORDE». Corretto il layer e i due
  PDF di confronto; le letture grezze restano com'erano, con un'errata nelle
  fonti. Le voci più vecchie di questo diario parlano ancora di «barré a
  cerniera»: valgono come storia dell'errore. *È un esempio di lettura data
  per sicura da due lettori e sbagliata: le altre parole («Barré 5 corde»,
  «Stop al pollice», «IV pos») non sono state ricontrollate.*
- **2026-12-01 · Confronto col manoscritto: più spazio verticale nei ritagli.**
  Ogni ritaglio mostra ora anche un po' del rigo sopra e di quello sotto (poco
  più di un'altezza di rigo per parte), **schiariti** perché si capisca qual è
  il rigo in esame: così i segni lontani dal rigo non costringono ad aprire il
  PDF del manoscritto. Il primo rigo del Grave non si allarga verso l'alto, per
  non includere il riquadro del titolo. I PDF passano a 11 pagine (maestro) e
  più per quello di lavoro. *Cambiano solo i ritagli; ho guardato una pagina.*
- **2026-11-30 · Confronto col manoscritto: battuta sotto battuta, e versione per il maestro.**
  Righi e stanghette delle quattro pagine sono stati **misurati** (30 righi, 98
  segmenti) e ogni battuta incisa è ora larga quanto la battuta nella foto e
  sta sotto di lei. I ritagli seguono il rigo con le sue scritte, senza il
  riquadro del titolo. Due PDF: uno **pulito per il maestro** (8 pagine, solo
  manoscritto e incisione) e uno di lavoro con le note dei lettori. **Limiti**:
  le stanghette sono misurate a occhio da un solo lettore (±0,2–0,5% della
  larghezza; una decina sono dubbie, elencate qui sotto); dove la foto è
  inclinata (fine della pagina 3) l'allineamento è meno preciso; incidendo una
  battuta per volta si perdono le legature e i trattini di dito guida a
  cavallo di stanghetta. Ho guardato 4 pagine su 8 della versione per il maestro.
  Stanghette dubbie: pagina 2, tra 2–3, 5–6, 11–12, 21–22 e fine della 10;
  pagina 1, tra Grave 11–12 e fine della 8.
- **2026-11-30 · Messiah, manoscritto: segni veri al posto delle descrizioni.**
  Nel layer sono ora incisi **20 parentesi quadre di barré**, **12 note
  cerchiate**, **6 trattini di dito guida** e **3 asterischi**. I due «(arco)»
  del Grave (battute 3 e 4) sono stati riletti: sono il segno di barré del
  maestro, quello a cui punta la freccia di «Barré 5 corde». **Un solo lettore
  per pagina, non controllato.** Non fedele nella forma: il maestro disegna un
  arco sopra l'accordo, noi una parentesi quadra a sinistra; in una decina di
  casi la sua parentesi scende fino al basso e la nostra abbraccia una voce
  sola; in tre accordi è cerchiata una nota sola e noi cerchiamo l'accordo.
  Restano a parole i segni senza equivalente o non capiti (frecce, cerchi
  tratteggiati, il segno dopo il Grave 12, «4 — 4 — 4» alla 80, e altri).
- **2026-11-30 · Segni della chitarra: comandi veri al posto delle parole.**
  Aggiunti alla libreria la parentesi quadra del barré, la linea di posizione
  (VII ——┐), la nota cerchiata, la nota tra parentesi e l'asterisco; il trattino
  di dito guida esiste già in LilyPond. C'è una tabella dei segni con i
  riferimenti ai manuali. **Provati su esempi brevi; nel manoscritto non sono
  ancora applicati**: è in corso la rilettura dei punti dove c'era una
  descrizione a parole («(arco)», «[», «—»), per decidere caso per caso se è
  un barré, una legatura di frase o una parentesi.
- **2026-11-30 · Diteggiature: un solo carattere per tipo di segno.** Nel layer
  del manoscritto una parte dei segni era scritta come diteggiatura standard e
  una parte come testo libero (le letture incerte, i segni tra i righi), con
  caratteri diversi. Ora le cifre delle dita usano sempre il carattere delle
  diteggiature, anche con il «?»; le lettere p i m a hanno un carattere loro;
  «TR» è inciso con il **segno di trillo**; la «o» del manoscritto (corda a
  vuoto) è incisa come 0. Le parole del maestro restano in tondo come sono
  scritte; le nostre descrizioni tra parentesi in corsivo. *Cambia solo
  l'aspetto: nessuna lettura è stata rivista.*
- **2026-11-30 · Messiah, manoscritto: posizione dei segni, legature, gambi.**
  Il layer ora tiene il **lato** di circa 330 dita come sulla pagina (27 restano
  neutre, quasi tutte in accordi con cifre su lati diversi), **8 archi di
  fraseggio** (altri 17 hanno estremi poco chiari e sono solo in elenco) e i
  **gambi** dove il maestro li scrive al contrario dei nostri (33 righe di
  voce; per esempio il soggetto delle battute 1–4 dell'Allegro, tutto in giù).
  **Un solo lettore per pagina, non controllato**; i gambi delle pagine 3–4
  non sono stati verificati nota per nota. Non è un facsimile: lato giusto,
  distanze approssimate; parentesi e linee sono rese con segni di testo.
  **Da decidere sulle note**: cinque archi sembrano legature di valore che
  mancano (Allegro 20→21, 27, 62→63, 66→67, 69→70) e sei punti sono segnati
  «voce da rivedere» (Grave 11; Allegro 9, 17–18, 58, 66, 78).
- **2026-11-30 · Diteggiature: posizione come nel manoscritto.** Nella libreria
  comune ci sono ora i comandi per mettere un dito **a sinistra o a destra**
  della nota (`\sx`, `\dx`; per gli accordi `\ditaSx`, `\ditaDx`), oltre a sopra
  e sotto (`^`, `_`); le scritte si possono inclinare e spostare. **Provati su
  esempi, non ancora applicati al manoscritto**: la rilettura della posizione
  di ogni segno è in corso. Annotato nelle fonti che il manoscritto è nato in
  tempo reale durante le lezioni e che i nomi in testa alla pagina 2 rimandano
  al trillo su due corde (informazione del chitarrista, non letta sulla pagina).
- **2026-11-30 · Messiah, manoscritto: layer delle diteggiature completo.**
  Aggiunte le pagine 3–4: 42 battute su 46 dell'Allegro 40–85 hanno segni (dita,
  «VII» e «II» con parentesi alle 58–59, p-m-a alle 69–73, la corda 4 cerchiata
  alla 84, note cerchiate, trattini di dito guida). Ora il layer copre tutto il
  manoscritto. **Un solo lettore per pagina, nessun controllo indipendente**;
  il collocamento è stato verificato solo a vista di pagina. Segni dubbi con
  «?»; i non collocati in due elenchi. Il lettore segnala anche **due punti che
  toccano le note** e che non ho cambiato: Allegro 67, primo tempo (una testa
  acuta con un 4 che non corrisponde al mi scritto) e 41, basso (forse una pausa
  di ottavo all'inizio invece del do legato).
- **2026-11-30 · Messiah, manoscritto: layer delle diteggiature, pagine 1–2.**
  Dita, barré, parole e segni a matita del Grave e dell'Allegro 1–39 sono ora
  un layer (`dita/manoscritto.ly`) inciso sulle note, nella bozza e nel PDF di
  confronto. **Letti da un solo lettore, non controllati**; «?» dove incerti;
  i segni non interpretati sono descritti tra parentesi; una decina di segni
  non collocati è elencata a parte. **Le pagine 3–4 (Allegro 40–85) sono ancora
  in lettura: lì il layer è vuoto.** Per poter attaccare i segni, la nota in più
  della battuta 17 è stata scritta nell'accordo dell'alto.
- **2026-11-30 · Messiah: PDF di confronto col manoscritto.** Un solo PDF, 15
  pagine: per ognuno dei 30 righi il ritaglio della pagina a matita, sotto le
  stesse battute come le abbiamo lette (altezza scritta, tre voci a colori), e
  per ogni battuta le diteggiature e le parole lette, le osservazioni del primo
  lettore e le correzioni del secondo. **Le diteggiature sono trascritte a
  parole, non ancora incise**; le note dei lettori sono in inglese. Le fasce
  dei righi sono misurate a mano: qualche ritaglio può tagliare un segno ai
  bordi. In testa alla pagina 2 del manoscritto si legge anche un'annotazione
  con due nomi (sembra «Tilmann Hopstock, David Russell»), non interpretata.
- **2026-11-29 · Messiah, manoscritto: controllo delle pagine 3–4.** Mappa
  confermata (Allegro 40–74 e 75–85; la 61 è divisa tra due righi; la 74 è un
  accordo di un quarto, poi vuoto fino alla stanghetta). La pagina 4 non ha
  correzioni. Nella pagina 3: **cinque correzioni sicure nel basso** (45, 50,
  54, 61, 64: note sotto il rigo lette un grado troppo in alto) e **quattordici
  a media o bassa sicurezza** nelle voci superiori (41, 57, 60, 63, 65, 67–70),
  applicate ma da rivedere: lì è la parola di un lettore contro l'altro.
  **Indecidibili sulla foto**: 43, 55, 58, 63, 70, 71, 73. **Viste solo a medio
  ingrandimento**: 42, 44, 46, 53, 59, 62, 66, 72. Nessuno l'ha ancora suonato.
- **2026-11-29 · Messiah, manoscritto: controllo delle pagine 1–2.** Un secondo
  lettore ha confermato la mappa (Grave 12 battute, Allegro 1–39) e la maggior
  parte delle battute. **Sette righe corrette**: Grave 3; Allegro 17 (mancava
  un sol di metà), 21 e 26 (basso), 25 (medio), 39 (fa naturale: il maestro
  scrive il bequadro con un segno suo, che il primo lettore non aveva
  riconosciuto). **Indecidibili sulla foto**: Grave 5 (do o do♯ nel basso), 8,
  11; Allegro 10 (do o do♯), 18, 24, 31. **Non davvero controllate**: Grave 8
  (medio), 9, 12; Allegro 11 (quarto tempo); le diteggiature. Le pagine 3–4
  aspettano ancora il loro controllo.
- **2026-11-29 · Messiah, Overture: prima lettura dell'intero manoscritto.**
  Le quattro pagine sono trascritte in tre voci: Grave 1–12 e Allegro 1–85
  (pagina 2: 1–39; pagina 3: 40–74; pagina 4: 75–85). **Lette da un solo
  lettore per pagina; il controllo indipendente è in corso: non è ancora una
  versione di cui fidarsi.** Battute dubbie: Grave 5, 7, 8, 12; Allegro 11, 26,
  30, 39, 45, 58, 60, 61, 63, 64, 69, 71–73. Nel manoscritto manca la seconda
  volta del Grave (battuta 13) e la 74 dell'Allegro è un solo accordo. Per le
  battute 40–74 non abbiamo ancora l'originale di Händel con cui confrontare.
  Le edizioni esistenti (bozze dalle parti d'arco) non sono state toccate.
- **2026-11-29 · Messiah, Overture: ritrovato il manoscritto completo.** Nelle
  fonti ci sono ora le quattro pagine del manoscritto del maestro M. Vercesi
  (Grave; Allegro in tre pagine, fino all'accordo finale). **Niente è ancora
  trascritto da queste pagine**: la lettura è in corso, due lettori separati,
  poi servirà il controllo indipendente. Nella radice del repository sono
  arrivati anche tre PDF della prima versione del 2023, non ancora sistemati.
- **2026-11-27 · Licenze decise.** Riduzioni scritte qui e testi: **CC BY-SA
  4.0**; codice: MIT (com'era); fonti: pubblico dominio. La cartella
  dell'Overture del Messiah resta **a diritti riservati del maestro M.
  Vercesi** finché non decide lui. Chi contribuisce accetta la stessa licenza.
- **2026-11-27 · Inglese, licenze, bozze dei post.** Aggiunti il README in
  inglese (tradotto dall'assistente, **non riletto da un madrelingua**; diario
  e tabella dei PDF restano solo in italiano), un prospetto delle licenze e due
  bozze di messaggi per presentare il progetto. **Niente è stato pubblicato
  fuori dal repository.** Le licenze di partiture e testi sono solo una
  *proposta*; la trascrizione del maestro M. Vercesi resta a diritti riservati
  finché non decide lui.
- **2026-11-27 · Vivaldi RV 93, primo movimento: controllo del secondo lettore.**
  Un lettore indipendente ha confrontato le 51 battute con l'autografo: la
  lettura regge, con **quattro correzioni** applicate (40: levare dei violini;
  42: basso; 10: ultimo ottavo del violino II; 8–9: do naturale nel basso,
  *dedotto*). **Non coperto**: 18 battute viste solo a medio ingrandimento, le
  legature, e nessuna prova sullo strumento. **Indecidibili sulla scansione**:
  26 (violino II), 35, 45 e 49 (liuto).
- **2026-11-27 · README: perché l'RV 93 è difficile.** Corretta la
  spiegazione: le voci si pestano i piedi (anche sul rigo) e il nodo sono i
  bassi veloci con il pollice, non l'estensione. *Solo testo.*
- **2026-11-27 · README: il tempo, il sacrificio e la fermata.** Scritto il
  principio che guida le riduzioni: tempo più lento (soprattutto RV 93, primo
  movimento, e Overture dell'Elijah), note sacrificate, un effetto al posto
  delle voci ammucchiate; l'RV 93 è tra i più difficili da rendere completo.
  *Un principio: tempi e partiture non sono ancora stati cambiati.*
- **2026-11-27 · README: buone pratiche da studiare.** Aggiunta la sezione
  «Da fare: imparare da chi l'ha già fatto»: confrontare i nostri sorgenti con
  i manuali di LilyPond, openLilyLib, Mutopia e le edizioni di manoscritti, e
  ricavarne regole per noi e per i modelli. *Solo un proposito: niente è
  ancora stato studiato né cambiato.*
- **2026-11-27 · Vivaldi RV 93, primo movimento rifatto dall'autografo.**
  51 battute, quattro parti (liuto, violino I e II, basso), **lette**
  dall'autografo da un lettore che non ha visto altre edizioni. **Il controllo
  di un secondo lettore è in corso: per ora niente è da dare per buono.**
  Battute meno sicure: 35, 38, 46 (liuto), 42–43, 51 (basso), 26 (violino II);
  nelle 8–9 e 45 un do senza alterazione è scritto alla lettera come do♯ ma
  probabilmente è naturale. La versione per chitarra mette tutte le voci su un
  rigo (ottava sotto, basso compresso sopra il mi, ♩ = 76 scelto da noi) e
  **non è ancora chitarristica**; ogni voce è un layer che si può togliere.
- **2026-11-27 · Avviso sullo stato.** In testa al README è ora scritto che le
  trascrizioni create dall'AI non sono ancora state verificate e che il
  manoscritto del maestro M. Vercesi è trascritto solo in parte. *Nessuna nota
  è cambiata.*
- **2026-11-27 · Ringraziamento.** Aggiunto in testa al README il
  ringraziamento al maestro M. Vercesi. *Nessuna nota è cambiata.*
- **2026-11-27 · Elijah, finale: voci interne e accordi (battute 57–77).**
  Aggiunta la voce interna in 19 battute su 21 e gli accordi (sigle, gradi,
  colori) di tutte e 21. **Letti** sulla riduzione Novello da un lettore
  separato, con griglia delle altezze; **non ancora controllati da un secondo
  lettore**. La voce interna è un'ottava sotto, come il canto; nella 63 e in
  metà della 64 è il tenore del rigo di basso; 68–70 alleggerite (senza le
  semicrome parallele a tre voci); 74–75 vuote (andrebbe sotto il mi basso).
  Il controllo automatico dice solo che le note stanno sotto le dita a coppie
  e a tre: **non dice se le terze in semicrome di 73 e 76 si suonano a tempo**
  (da provare sullo strumento). Battuta 71: la Novello ha sol♯ (confermato dal
  lettore), la Peters sol naturale: resta una differenza tra edizioni.
- **2026-11-27 · README.** Aggiunta in testa la motivazione del progetto; la
  tabella dei PDF ora va dalla più recente alla più vecchia; l'ultima voce di
  questo diario porta una tabellina con sorgente, strumenti e PDF.
- **2026-11-27 · Nomi.** In tutti i file il trascrittore è ora citato come
  «maestro M. Vercesi», senza riferimenti personali; la stessa regola è
  applicata dall'esportatore della chat (`strumenti/esporta_chat.py`) e alla
  **storia di git** (file e messaggi dei commit riscritti). La foto del
  manoscritto resta nel repository. *Nessuna nota è cambiata.*
- **2026-11-27 · Vivaldi RV 93: tolto e da rifare.** Largo e primo movimento
  venivano da un arrangiamento moderno per trio (O. Wasmuth) senza licenza
  chiara. Tolti i sorgenti, i PDF e l'immagine, e **riscritta la storia di
  git** perché non restino nei commit passati. Avviata una lettura del primo
  movimento direttamente dall'autografo di Vivaldi, fatta da un lettore che non
  ha visto l'arrangiamento. *Niente di nuovo ancora nella partitura.*
- **2026-11-27 · Diario dei lavori.** Aggiunta questa sezione e la regola che
  ogni passo la aggiorna. Nessuna partitura è cambiata.
- **2026-11-27 · Elijah, finale: voci interne (in corso).** Avviata la lettura
  delle voci interne e dell'armonia delle battute 57–77 sull'ultima pagina
  della Novello. *Non ancora nella partitura.* Salvati in `strumenti/` la
  griglia delle altezze e il controllo di suonabilità.
- **2026-11-27 · PDF da scaricare.** I 38 PDF sono in `pdf/<brano>/`, con la
  tabella qui sotto generata da `make pubblica`. Le date della tabella sono
  quelle di comparsa del file, non sempre quelle del primo lavoro.
- **2026-11-27 · README, scheda di revisione, fonti.** README riscritto intorno
  al processo e alle perplessità; nuovo strumento che affianca fonte e
  trascrizione ([esempio](docs/revisione/elijah-overture-57-77.pdf), provato su
  una sola pagina); i PDF delle fonti, che git scartava in silenzio, ora sono
  tracciati. Tutto portato su `main`.
- **2026-11-22 · Elijah, finale: confronto tra due edizioni.** Battute 57–77
  confrontate tra Novello e Peters: coincidono, salvo una legatura (aggiunta,
  battute 64–65) e il sol della battuta 71 (**aperto**: naturale nella Peters,
  diesis nella nostra lettura). Battuta 73 controllata solo in parte.
- **2026-11-22 · Vivaldi RV 93, primo movimento.** Prova con tutte le voci su
  un rigo di chitarra, a tempo ridotto e con layer escludibili. *Poi tolta: vedi
  sopra.* Restano le idee (ottava sotto, tempo 76, un layer per voce).
- **2026-11-21 · Elijah: verifica avversariale completa.** Tre revisori
  indipendenti hanno trovato 11 errori (accordi del recitativo, alterazioni,
  note mancanti nel basso), tutti corretti. Aggiunti gli accordi degli ottoni
  del recitativo, con la linea interna che si muove.
- **2026-11-20 · Elijah: Overture intera.** 77 battute; dalla 39 solo canto e
  basso. Sigle degli accordi fino alla 38, dedotte e non lette.
- **2026-11-19 · La Moldava.** Esperimento alla maniera di Villa-Lobos: i due
  flauti dell'introduzione (battute 1–39) in una linea, tema dalla quinta e
  quarta corda, varianti con i clarinetti e con l'onda sotto il tema. In pausa
  in attesa della revisione dell'effetto.
- **2026-11-18 · Più brani.** Il repository passa a una cartella per brano;
  aperti Vivaldi RV 93 (Largo), «Comfort ye» e la Moldava.
- **2026-11-17/18 · Messiah, Overture.** Divisione in strati (note,
  diteggiature, armonia, impaginazioni), Grave in bozza, Allegro 1–38 e le
  ultime 11 battute dal manoscritto di M. Vercesi.

Il dettaglio di ogni scelta è nella [cronologia della conversazione](cronologia-chat.md).
