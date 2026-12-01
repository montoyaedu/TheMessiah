\version "2.24.0"
\language "italiano"

% ARMONIA dell'Overture, battuta per battuta, per le sigle sopra l'incisione del
% manoscritto: Grave 1-12 e Allegro 1-85. Sotto ogni battuta, nel commento, i gradi
% in mi minore.
% E' un'ANALISI (DEDOTTA): niente di questo e' scritto nelle fonti. Fatta sulla
% riduzione per pianoforte Schirmer 1912 da un solo lettore, NON controllata.
% Nelle entrate della fuga a voce sola l'armonia e' solo sottintesa ("implicita").
% Scrittura: mi:m = mi minore, si:7 = settima di dominante, /sol = rivolto,
% /+la = nota estranea al basso (pedale).

msGraveAccordi = \chordmode {
  %1   gradi: i iv6/4 i6/4 V7   -- basso mi tenuto (minima) poi pausa: sul 3o tempo la nota piu' grave e' si; ultimo ottavo fa#-la su si (V7 senza terza). Concorda col file esistente.
  mi4.:m la8:m/mi mi4.:m/si si8:7 |
  %2   gradi: V i6 (p) i   -- 3o tempo: fa# al basso sotto si-sol = accordo di passaggio (4/2); do#-si in trentaduesimi sono note di volta. Concorda.
  si4. mi8:m/sol mi4.:m/+fad mi8:m |
  %3   gradi: vii°7/V V6/5/V V6/V V7/V   -- sul 2o ottavo la m.s. ha la#-mi-la#: c'e' il mi (settima), quindi fa#7/la# e non fa#/la# come nel file esistente.
  lad4.:dim7 fad8:7/lad fad4./lad fad8:7 |
  %4   gradi: V V III6 III   -- concorda.
  si4. si8 sol4./si sol8 |
  %5   gradi: VI V6/5/VII V7/VII   -- il la (ottavo) nel primo mezzo e il fa# finale sono di passaggio/anticipazione. Concorda.
  do2 la4:7/dod la4:7 |
  %6   gradi: VII v   -- concorda.
  re2 si2:m |
  %7   gradi: V6/5/iv iv ii°   -- 4o tempo: fa#-la-do su fa# (do tenuto); si ottavo di passaggio. Concorda.
  mi2:7/sold la4:m fad4:dim |
  %8   gradi: V6/5 V7 i v6   -- nella stampa il re# del basso dura una semiminima col doppio punto e il si e' solo un sedicesimo (il file esistente ha 4. + 8); sul 2o tempo mi-sol so
  si4..:7/red si16:7 mi4:m si4:m/re |
  %9   gradi: VI iv ii°6   -- fa# ottavo anticipato sul 2o tempo; trillo su fa#. Concorda.
  do4 la4:m fad2:dim/la |
  %10   gradi: i v6   -- concorda.
  mi2:m si2:m/re |
  %11   gradi: VI7 iv6 V   -- primo mezzo: do al basso con sol-si-mi (= mi minore sopra do, cioe' do con settima maggiore); il file esistente ha do semplice. Lettura alternativa: m
  do2:maj7 la4.:m/do si8 |
  %12   gradi: V V4/2 i6 ii(#5)   -- PRIMA VOLTA. La stampa non resta su si per tutta la battuta (file esistente: si1): il basso scende si-la-sol-fa#; 3o tempo mi-sol-si su sol, 4o tempo 
  si4. si8:7/la mi4:m/sol fad4:m |
}

msAllegroAccordi = \chordmode {
  %1   gradi: i   -- implicita: soggetto solo (pausa sul 1o tempo, poi si-sol-fa#-mi).
  mi1:m |
  %2   gradi: V V6/iv   -- implicita: fa#-si-fa# = dominante, sol# (trillo) = sensibile di la.
  si2. mi4/sold |
  %3   gradi: iv   -- implicita: la-mi-la.
  la1:m |
  %4   gradi: i V7   -- implicita, dedotta dal confronto con A14 dove lo stesso disegno ha il basso (mi poi re#).
  mi2:m si2:7 |
  %5   gradi: i [in si minore] i   -- due voci: fine del soggetto (sol-mi-si) e risposta (fa#-re-do#-si). Parzialmente implicita.
  mi2:m si2:m |
  %6   gradi: [si minore] v V/iv   -- due voci, implicita: do#-fa#-do# con la naturale sopra (quindi fa# minore, non maggiore); re# = sensibile di mi.
  fad2.:m si4/red |
  %7   gradi: [si minore] iv = i   -- due voci (mi-si-mi sotto, sol tenuto sopra).
  mi1:m |
  %8   gradi: [si minore] i V7   -- due voci, implicita; il si tenuto sopra risolve su la# (ritardo). Primo mezzo dubbio (mi-fa#-re-mi sotto fa#-si).
  si2:m fad2:7 |
  %9   gradi: V i6   -- entra il basso col soggetto (si-sol-fa#-mi); 1o tempo senza basso (si-re#).
  si2 mi2:m/sol |
  %10   gradi: ii7 v VII6 V6/iv   -- basso fa#-si-fa#-sol# (soggetto); sopra la-mi, fa#-re, fa#-la-re, mi-si(do appogg.). Il 1o tempo (fa#-la-mi, senza quinta) e' ambiguo: anche si:7sus/f
  fad4:m7 si4:m re4/fad mi4/sold |
  %11   gradi: iv V/iv iv   -- sol naturale e re di passaggio nel secondo mezzo.
  la4:m mi4 la2:m |
  %12   gradi: V4/2 i6 iv ii%7 V7   -- basso a ottavi la-si-sol-la-fa#-si-la-si. 3o tempo: fa#-la-mi senza quinta (il do e' solo l'ottavo precedente): fa#m7(b5) dedotto, alternativa si:7sus
  si4:7/la mi8:m/sol la8:m fad4:m7.5- si4:7 |
  %13   gradi: i6 i
  mi4:m/sol mi2.:m |
  %14   gradi: i V6/5   -- sopra la-si-sol-la (la = nota di volta/ritardo).
  mi2:m si2:7/red |
  %15   gradi: i   -- dal 2o tempo restano una o due voci (sol tenuto, sol-la-si): implicita nel secondo mezzo.
  mi1:m |
  %16   gradi: [in sol maggiore] I V6/5   -- solo due voci nella m.d., senza basso: implicita, per analogia con A14.
  sol2 re2:7/fad |
  %17   gradi: [sol] I   -- basso entra a meta' battuta (sol-la-si).
  sol1 |
  %18   gradi: [sol] IV V4/3   -- basso a ottavi do-re-si-do-la-re-do-re; primo mezzo leggibile anche come sol con note di volta (I).
  do2 re2:7/la |
  %19   gradi: [sol] I6 I   -- soggetto in sol nella voce alta (re-si-la-sol).
  sol4/si sol2. |
  %20   gradi: [sol] V I V6 vi7 V   -- 4o tempo: basso mi-re di passaggio, armonia in sostanza re.
  re4 sol4 re4/fad mi8:m7 re8 |
  %21   gradi: i7 iv   -- soggetto su la (mi-do-si-la) nella voce alta: tocco di la minore.
  mi4:m7 la2.:m |
  %22   gradi: i iv i6   -- 1o tempo senza basso (si solo): implicito.
  mi4:m la4:m mi2:m/sol |
  %23   gradi: [in si minore] V i   -- soggetto in si minore (fa#-re-do#-si).
  fad4 si2.:m |
  %24   gradi: [si minore] V i v6 V/iv   -- 1o tempo: do# solo, implicito. 4o tempo dubbio: si-re# tenuti sopra il basso sol-fa# con fa#-la# che passano sotto; il re# porta a mi minore.
  fad4 si4:m fad4:m/la si8/+sol si8/fad |
  %25   gradi: [si minore] iv6 iv ii%7   -- basso sol. fa# | mi re do# si: fa#, re e si di passaggio.
  mi2:m/sol mi4:m dod4:m7.5- |
  %26   gradi: [si minore] V6/5 i i6/4 V7   -- cadenza in si.
  fad4:7/lad si4:m si4:m/fad fad4:7 |
  %27   gradi: V   -- pedale di si con re#-sol-fa#-sol sopra: il sol e' nota di volta (alternativa: mi:m/si alternato a si). Il si maggiore riporta a mi minore.
  si1 |
  %28   gradi: iv6 V6/5/VII   -- inizio progressione (5-6 cromatica).
  la2:m/do la2:7/dod |
  %29   gradi: VII V6/5   -- si del 2o tempo e la della figura = note di volta.
  re2 si2:7/red |
  %30   gradi: i VI6   -- mi-sol-si, poi il si sale a do.
  mi4:m do2./mi |
  %31   gradi: VII6 (= [sol] V6)
  re1/fad |
  %32   gradi: [in sol maggiore] I ii V4/3   -- 4o tempo dubbio: sopra il la del basso mi-fa#-la-do (la:m6 oppure re7 senza re).
  sol2 la4:m re4:7/la |
  %33   gradi: [sol] I6 ii vii%7   -- 4o tempo: basso fa#-mi sotto la-sol; semplificato.
  sol2/si la4:m fad4:m7.5- |
  %34   gradi: [sol] V   -- pedale di re (semibrevi) fino ad A37.
  re1 |
  %35   gradi: [sol] I6/4   -- su pedale di re; soggetto in sol (re-si-la-sol).
  sol1/re |
  %36   gradi: [sol] V   -- su pedale.
  re1 |
  %37   gradi: [sol] I6/4   -- su pedale.
  sol1/re |
  %38   gradi: [sol] V I6
  re2 sol2/si |
  %39   gradi: [in do maggiore] vi7 ii IV6 V6   -- fa naturale scritto; stesso disegno di A10 una terza sopra.
  la4:m7 re4:m fa4/la sol4/si |
  %40   gradi: [do] I V I   -- fa# di passaggio nella scala del secondo mezzo.
  do4 sol4 do2 |
  %41   gradi: [sol] V4/2 I6 ii7 V7   -- stesso disegno di A12.
  re4:7/do sol4/si la4:m7 re4:7 |
  %42   gradi: [sol] I6 I IV6 (= [do] V I6)
  sol4/si sol4 do2/mi |
  %43   gradi: [do] ii7 I6/4 V7   -- fa naturale; cadenza verso do.
  re4:m7 do4/sol sol2:7 |
  %44   gradi: [in la minore] III V i6   -- la cadenza a do e' subito deviata: mi-fa#-sol# porta a la minore.
  do4 mi4 la2:m/do |
  %45   gradi: [la minore] ii%7 i6/4 V7   -- 1o tempo: si-la-re senza fa (dedotto).
  si4:m7.5- la4:m/mi mi2:7 |
  %46   gradi: [la minore] i V i6   -- 1o tempo senza basso.
  la4:m mi4 la2:m/do |
  %47   gradi: [la minore] ii%6/5 V7   -- basso a ottavi re-mi-do-re-si-mi-re-mi; primo mezzo senza fa (anche re:m6): dedotto.
  si2:m7.5-/re mi2:7 |
  %48   gradi: [la minore] i6 i i6   -- inizio della progressione per quinte la-re-sol-do-fa#-si-mi.
  la2:m/do la4:m la4:m/do |
  %49   gradi: V7/III (= [sol] V7)   -- basso re-fa#-re-fa#; do naturale.
  re4:7 re4:7/fad re4:7 re4:7/fad |
  %50   gradi: III (V6/5/III)   -- 4o tempo: fa# al basso, passaggio.
  sol2. re4:7/fad |
  %51   gradi: VI6   -- basso mi (ottave) per tutta la battuta, sopra sol-do-si-do: letto do/mi; alternativa mi:m con do nota di volta.
  do1/mi |
  %52   gradi: ii°6 con re (= V6/5/III)   -- fa#-la-do col re nelle voci interne: funzione di ii° di mi (fa# dim) piu' che di dominante di sol. Basso fa# letto con ingrandimento.
  re1:7/fad |
  %53   gradi: V6/5 V7   -- ritorno a mi minore.
  si2:7/red si2:7 |
  %54   gradi: i V4/3 i6 V6/5/iv   -- basso cromatico mi-fa#-sol-sol#; re naturale scritto sul 4o tempo.
  mi4:m si4:7/fad mi4:m/sol mi4:7/sold |
  %55   gradi: ii6(#5) V6/5/V   -- il sol#-la attesi (la minore) NON arrivano: sopra il la c'e' la-do#-fa#. Do# letto con ingrandimento, da far controllare; secondo mezzo la# al basso.
  fad2:m/la fad2:7/lad |
  %56   gradi: V V4/2 i6 (p) iv6/4   -- terze/seste parallele in moto contrario al basso si-la-sol-fa#-mi: il 4o tempo e' di passaggio.
  si4 si4:7/la mi4:m/sol mi8:m/+fad la8:m/mi |
  %57   gradi: V6 V   -- da meta' battuta comincia il pedale di si (fino ad A61).
  si4/red si2. |
  %58   gradi: i6/4   -- su pedale di si (semibreve si-mi-sol-si).
  mi1:m/si |
  %59   gradi: V4-3   -- su pedale; mi ritardo che scende a re#.
  si2:sus4 si2 |
  %60   gradi: i6/4   -- su pedale.
  mi1:m/si |
  %61   gradi: V i6   -- fine del pedale.
  si2 mi2:m/sol |
  %62   gradi: V4/3 V7   -- soggetto con re# (fa#-re#-do#-si) su si.
  si4:7/fad si2.:7 |
  %63   gradi: i6/4 V(+) i6   -- 2o tempo: si al basso con re#-sol (sol = ritardo): scritto come si aumentato, in sostanza V.
  mi4:m/si si4:aug mi2:m/sol |
  %64   gradi: VI iv6   -- progressione 5-6 su basso do (minima col punto).
  do2 la2:m/do |
  %65   gradi: VII v6   -- idem un grado sopra.
  re2 si2:m/re |
  %66   gradi: i   -- soggetto nella voce alta (si-sol-fa#-mi).
  mi1:m |
  %67   gradi: iv iv6/4 iv6   -- 1o tempo senza basso e poco chiaro (mi acuto + nota di tenore): dubbio.
  la4:m la4:m/mi la2:m/do |
  %68   gradi: VII7 v6 VI7 iv6   -- catena di ritardi 7-6 su basso re, do.
  re4:7 si4:m/re do4:maj7 la4:m/do |
  %69   gradi: V i   -- secondo mezzo: basso mi-mi-fa#-sol a ottavi.
  si2 mi2:m |
  %70   gradi: iv i6 V4/3 V7   -- stesso disegno di basso di A12.
  la4:m mi4:m/sol si4:7/fad si4:7 |
  %71   gradi: i6 i iv
  mi4:m/sol mi4:m la2:m |
  %72   gradi: V7/III V6/5/III III   -- breve tocco di sol maggiore.
  re4:7 re4:7/fad sol2 |
  %73   gradi: VI7 iv6   -- primo mezzo: do con mi-sol-si (si legato dalla battuta prima); secondo mezzo seste parallele che salgono: semplificato.
  do2:maj7 la2:m/do |
  %74   gradi: V i   -- secondo mezzo implicito: l'accordo di si dura una minima, poi resta solo il soggetto (sol-fa#-mi). Alternativa: si per tutta la battuta.
  si2 mi2:m |
  %75   gradi: V i v6 V/iv   -- 1o tempo: fa# solo, implicito. 4o tempo: mi-sol#-si sopra basso do-si di passaggio.
  si4 mi4:m si4:m/re mi8/+do mi8/si |
  %76   gradi: iv6 iv ii°   -- basso do. si | la sol fa# mi: si, sol naturale e mi di passaggio.
  la2:m/do la4:m fad4:dim |
  %77   gradi: V6/5 i i6/4 V7   -- cadenza.
  si4:7/red mi4:m mi4:m/si si4:7 |
  %78   gradi: iv6 iv6/4 V6/5/iv   -- cadenza evitata: il basso do-mi letto con ingrandimento (righe aggiuntive), da far controllare.
  la4:m/do la4:m/mi mi2:7/sold |
  %79   gradi: iv V4/3/iv
  la2:m mi2:7/si |
  %80   gradi: iv6 V6/5/iv
  la2:m/do mi2:7/sold |
  %81   gradi: iv iv6 ii%4/3   -- 4o tempo dubbio (ottavi la-sol / fa#-do-mi).
  la2:m la4:m/do fad4:m7.5-/do |
  %82   gradi: V - V4/2   -- 3o tempo: pausa in tutte le voci.
  si2 r4 si4:7/la |
  %83   gradi: i6 iv   -- Piu' lento; re naturale-do in sedicesimi di passaggio.
  mi2.:m/sol la4:m |
  %84   gradi: i6/4 V7   -- la nella voce interna = settima; mi ottavo anticipato.
  mi2:m/si si2:7 |
  %85   gradi: i   -- accordo finale mi-mi-sol-mi: MINORE nella stampa (sol naturale, nessuna terza piccarda).
  mi1:m |
}
