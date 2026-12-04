# Esperimento: lo stesso compito a quattro assistenti diversi

4 dicembre 2026. Quattro «rami» hanno svolto lo stesso compito, ognuno sul suo
branch, con un assistente diverso. Qui ci sono il metodo, i risultati, i costi
in token e i limiti. In questo file i rami hanno nomi neutri (di controllo, b,
c, d): quale assistente sta dietro ogni ramo non è scritto nel repository.

**In breve**

- Il ramo di controllo ha dato la lettura più fedele: nessun errore nelle note
  che suonano sui tempi, da 1 a 3 valori discutibili su 154 note della voce
  interna, nessuna sigla sbagliata.
- Il ramo c è secondo (3 errori nei suoni, 6–8 nella voce interna, 3–4 sigle),
  il ramo b terzo (9, 19–23, 3–7).
- Il ramo d non ha letto la pagina: ha lasciato le 18 battute vuote e lo ha
  detto chiaramente, senza inventare note.
- I tre rami che hanno letto hanno speso quantità simili di token in uscita
  (370–400 mila); il ramo d meno della metà, ma senza risultato.
- Nessuno dei quattro branch è stato portato su `main`: la scelta resta da fare.

## Il compito

Ouverture di Elijah, battute 39–56: scrivere la voce interna (`elijahInterna`)
e le sigle d'accordo (`elijahAccordi`), che mancavano, leggendole dalla
riduzione Novello (pagina 12 del PDF), con la Peters come confronto.

Ogni ramo aveva la stessa catena di tre agenti, con le stesse istruzioni:

1. un **lettore** legge le 18 battute dalla scansione;
2. un **secondo lettore** dello stesso ramo le controlla contro la scansione,
   partendo dal presupposto che siano sbagliate;
3. un **integratore** scrive il risultato nei sorgenti, sceglie l'ottava di
   ogni battuta con `strumenti/verifica_interna.py`, toglie le note che non
   stanno sotto le dita (senza aggiungerne), compila i PDF, aggiunge la voce al
   diario e fa il commit.

Tutti partono dallo stesso commit (`2556799`).

| Ramo | Branch |
|---|---|
| di controllo | `esperimento/controllo` |
| b | `esperimento/ramo-b` |
| c | `esperimento/ramo-c` |
| d | `esperimento/ramo-d` |

## Come sono stati valutati

**Controlli meccanici, fatti su ogni branch dopo la consegna:**

- le due edizioni principali compilano? con quali avvisi?
- `verifica_interna.py` sulle battute 39–56;
- ogni nota scritta nel sorgente c'è anche nella lettura del ramo (cioè
  l'integratore non ha inventato niente)?
- le sigle scritte sono quelle della lettura?
- il diario dice il vero su ciò che è stato fatto e su ciò che non è verificato?
- nei file compare il nome di un assistente?

**Giudizio cieco delle letture.** Le letture dei rami di controllo, b e c (dopo
il secondo lettore, all'altezza della stampa) sono state date a due giudici
indipendenti con le etichette X, Y, Z rimescolate a ogni battuta. Ogni giudice
ha prima letto la battuta dalla scansione per conto suo, poi ha elencato per
ogni candidato:

- gli errori nei **suoni** (le note che suonano all'attacco di ogni quarto);
- gli errori nella **voce interna**: note che la stampa non ha in quel punto
  con quel valore in una parte di mezzo;
- la qualità della **scelta** della voce interna (buona, accettabile, povera);
- le **sigle** che contraddicono le note stampate.

I punti che la scansione non permette di decidere non sono contati come errore
a nessuno. Il ramo d non è stato giudicato: non aveva letture.

## Risultati

### Che cosa ha consegnato ogni ramo

| Ramo | Battute con voce interna | Semplificate | Note tenute dopo il controllo di suonabilità | Avvisi di compilazione |
|---|---|---|---|---|
| di controllo | 18 su 18 | 10 | 127 su 154 | nessuno |
| b | 18 su 18 | 10 | 124 su 148 | pagina 4 compressa |
| c | 18 su 18 | 11 | 133 su 159 | pagina 4 compressa |
| d | 0 su 18 | — | — | nessuno |

Per tutti e quattro: `verifica_interna.py` non segnala problemi, nessuna nota
scritta manca dalla lettura del ramo, le sigle sono quelle della lettura, il
diario descrive correttamente il lavoro e i suoi limiti, nei file non compare
il nome di nessun assistente.

Il ramo d aveva firmato il commit con il nome del proprio assistente, perché
così gli chiedevano le sue istruzioni di sistema, e lo aveva segnalato. Il
messaggio è stato riscritto prima di pubblicare il branch.

### Giudizio cieco (giudice 1 / giudice 2)

| Ramo | Errori nei suoni | Errori nella voce interna | Scelta buona (su 18) | Sigle sbagliate | Battute senza errori di note |
|---|---|---|---|---|---|
| di controllo | 0 / 0 | 3 / 1 su 154 note | 17 / 14 | 0 / 0 | 16 / 17 |
| c | 3 / 3 | 8 / 6 su 159 note | 16 / 17 | 4 / 3 | 12 / 13 |
| b | 9 / 9 | 23 / 19 su 148 note | 8 / 6 | 7 / 3 | 7 / 8 |

I due giudici danno la stessa graduatoria e quasi gli stessi numeri. Sugli
errori nei suoni coincidono battuta per battuta. Divergono soprattutto sulla
battuta 46, dove il giudice 1 conta come errore le semiminime accorciate a
crome in tutti e tre i rami e il giudice 2 no.

### Che cosa ha fatto il secondo lettore

| Ramo | Fiducia del primo lettore (alta / media / bassa) | Battute in cui il secondo lettore ha cambiato la voce interna | Battute in cui ha cambiato le sigle |
|---|---|---|---|
| di controllo | 2 / 16 / 0 | 1 | 4 |
| b | 2 / 14 / 2 | 2 | 2 |
| c | 0 / 7 / 11 | 12 | 5 |
| d | 0 / 0 / 18 | 0 | 0 |

Nel ramo c il primo lettore era incerto in 11 battute e il secondo ne ha
riscritte 12: lì il controllo interno ha fatto gran parte del risultato.
Nel ramo d il secondo lettore ha confermato che non c'era niente da
controllare, e non ha letto a sua volta.

### Token e tempo

Contati dai registri di ogni agente con `strumenti/conta_token.py`. I token di
ingresso fuori dalla cache sono poche centinaia per ramo e non sono riportati.
I minuti sono la somma delle durate dei tre agenti; giravano due agenti alla
volta, quindi il tempo reale dell'intero esperimento è stato di circa due ore.

| Ramo | Token in uscita | Cache scritta | Cache letta | Chiamate a strumenti | Minuti |
|---|---|---|---|---|---|
| di controllo | 404 mila | 1,68 M | 22,3 M | 296 | 82 |
| b | 396 mila | 0,80 M | 21,0 M | 200 | 58 |
| c | 373 mila | 1,31 M | 37,3 M | 369 | 79 |
| d | 164 mila | 0,45 M | 8,9 M | 91 | 16 |

Token in uscita per fase:

| Ramo | Lettura | Controllo | Integrazione |
|---|---|---|---|
| di controllo | 241 mila | 135 mila | 27 mila |
| b | 204 mila | 172 mila | 20 mila |
| c | 208 mila | 141 mila | 24 mila |
| d | 40 mila | 94 mila | 29 mila |

Il giudizio cieco è costato a sua volta 387 mila token in uscita per il
giudice 1 (82 minuti) e 268 mila per il giudice 2 (54 minuti), cioè quanto un
ramo e mezzo.

Tutti gli agenti risultano a velocità normale. L'esperimento non dice quindi
niente su una eventuale modalità veloce.

## Battuta per battuta

Solo le battute in cui almeno un giudice ha trovato qualcosa. «T2» è il
secondo quarto.

| Battuta | Ramo di controllo | Ramo b | Ramo c |
|---|---|---|---|
| 39 | — | Ottava del basso messa su T2, dove la sinistra ha una pausa. Nella voce interna re' mi' fa', che sono la linea del basso. | — |
| 40 | — | — | fa♯' su T4; la stampa ha fa naturale. |
| 41 | Prende le semicrome della mano sinistra (scelta accettabile). | Come il controllo; in più la' di T4 come semicroma (è un quarto) e un do' che è del basso. | Prende la voce interna della destra (scelta buona). |
| 43 | — | Tre errori nei suoni (do'' mancante su T2, do'' in più su T3, fa♯' al posto di sol' su T4). Voce interna ridotta a tre semiminime che la stampa non ha. | — |
| 44 | sol♯' iniziale scritto come quarto: per il giudice 2 è una semicroma, per il giudice 1 non si decide. | si' fuori posto su T2; do'' come quarto invece di semicroma (giudice 2). | la'8 su T3 è una semicroma; sigla «mi» maggiore su T4, che contraddice il sol naturale del basso. |
| 46 | la accorciato a croma su T2 e T4 (solo giudice 1). | Come il controllo, più re' accorciato; due sigle senza il basso do (solo giudice 1). | Come il controllo; in più il si di T3 è il basso (solo giudice 1). |
| 47 | — | Tre sigle senza il basso stampato (solo giudice 1). | — |
| 48 | do''8 su T4: la croma della voce è la' (solo giudice 1, fiducia media). | Da 4 a 6 crome scritte come semicrome. | — |
| 51 | — | mi naturale invece di mi♭ in due note, nei suoni e nella sigla. | fa♯' invece di mi♭' su T3. |
| 52 | — | — | Settima anticipata nella sigla (lieve, solo giudice 1). |
| 53 | — | Manca sol' su T1. | — |
| 54 | — | Manca si♭' su T3; basso fa♯ invece di fa naturale su T4; fa♯' invece di fa'; un si♭' fuori posto; sigla re7 su T4 sbagliata. | Manca si♭' su T3; due si♭' fuori posto. |
| 55 | — | Manca sol' su T3. | — |
| 56 | — | fa' iniziale come croma (è una semicroma). | Come b; due sigle di settima diminuita che contraddicono sol♯ e si♭ stampati. |

Nelle battute 42, 45, 49, 50 nessun errore per nessuno. In 49 e 50 il ramo b
sceglie una nota ripetuta dove la stampa ha una parte che si muove (scelta
accettabile, non errore).

**Punti che i giudici non hanno potuto decidere dalla scansione** (valgono
per chiunque riprenda queste battute):

- 43, T2: il do'' è stampato prima della colonna del tempo; che suoni su T2
  insieme al fa♯' è dedotto dalla spaziatura.
- 44, T1 e T4: valore del primo sol♯' e se il gambo del quarto porti solo mi''
  o anche do''.
- 48, T4: da quale testa parta il gambo in giù.
- 51, ultima semicroma del basso: l'ottava superiore non ha il bemolle (la
  Peters lo stampa).
- 55, seconda croma di T1: nella Novello il diesis sta all'altezza del la'',
  nella Peters sul fa''.

## Limiti

- **Un solo compito, una sola prova per ramo.** Non si sa quanto cambierebbe il
  risultato ripetendo la prova: le differenze piccole (controllo contro c)
  possono essere caso; quella con il ramo b e con il ramo d è grande.
- **È un compito di lettura di una scansione**, non di scrittura LilyPond né di
  scelte musicali. La graduatoria vale per questo tipo di lavoro.
- **I giudici non sono estranei ai rami**: il giudice 1 usa lo stesso assistente
  del ramo di controllo, il giudice 2 lo stesso del ramo c. Le etichette erano
  rimescolate a ogni battuta e i due giudici concordano; in particolare il
  giudice 2 mette il ramo di controllo davanti al «proprio».
- **I giudici sono lettori anch'essi**: leggono la stessa scansione e possono
  sbagliare nello stesso modo dei rami. Nessuna persona ha controllato le
  note.
- **Gli agenti sapevano di essere in un esperimento di confronto**, anche se
  non sapevano quale ramo fossero rispetto agli altri.
- **Giudicata è la lettura, non il risultato finale.** Le battute semplificate
  dal controllo di suonabilità (10 o 11 per ramo, alcune ridotte a quattro
  note) non sono state valutate musicalmente né suonate.
- **I token non sono il costo.** Token in uscita, cache scritta e cache letta
  pesano in modo diverso, e diversamente da un assistente all'altro; quanto
  incidano sul consumo del piano si vede solo dalla pagina dei consumi.

## Che cosa se ne ricava per il progetto

- Per leggere una scansione stampata fitta, il ramo d non basta; il ramo b
  legge ma sbaglia alterazioni e valori in più di metà delle battute.
- Il secondo lettore serve: nel ramo c ha cambiato due battute su tre.
- Anche la lettura migliore ha punti aperti (44, 46, 48). La regola del
  progetto resta valida: una lettura non è buona finché non l'ha controllata
  qualcuno fuori dal ramo, e qui manca ancora la prova sullo strumento.
- Se si vuole portare le battute 39–56 su `main`, il punto di partenza più
  sicuro è `esperimento/controllo`, rivedendo le battute 44, 46 e 48.
