\version "2.24.0"
\language "italiano"

% MENDELSSOHN, Elijah -- INTRODUZIONE: recitativo di Elia (Grave, re minore)
% Dodici battute che precedono l'Overture e finiscono sul la da cui parte
% il semitono la - si bemolle che apre la fuga.
%
%   elijahVoce       la linea di Elia (basso), ad altezza reale: da cantare,
%                    oppure da suonare come melodia
%   elijahTestoRec   il testo inglese
%   elijahRecBasso   un basso da suonare sotto: una nota per armonia
%   elijahRecOttoniPedale / ...Triadi / ...Seguito
%                    gli accordi sopra il basso (in fondo al file): due
%                    versioni delle battute 1-2 e il seguito comune
%
% FONTE: spartito Novello (fonti/), pagina 9 del PDF. La voce e' letta nota
% per nota con una griglia delle altezze. Il basso NON e' la riduzione
% dell'accompagnamento: sono le note gravi degli accordi, lette nelle
% battute 1-5 e 11-12 (re, si bemolle, poi il pedale di la) e DEDOTTE dalla voce e da una
% vista d'insieme nelle battute 7-10. Da verificare.

elijahVoce = {
    \key re \minor
    \time 4/4
    %1
    R1                                                                             |
    %2
    r4                 re4                  fa4                 la4                |
    %3
    re'4.                         re'8      re'4                fa8.      sol16    |
    %4
    la4                la4                  r8        re8       re8(      mi) |
    %5
    fa4.                          fa8       mi4.\fermata                  la,8     |
    %6
    re4                re8        mi        fa8        sol      la        sib      |
    %7
    do'4.                         do'8      fad4                fad8      fad      |
    %8
    sol4.                         sol8      dod2                                   |
    %9
    R1                                                                             |
    %10
    re'2.                                                       re'4               |
    %11
    la2                                     la4                 la8       la       |
    %12
    la1\fermata                                                                    |
}

elijahTestoRec = \lyricmode {
    As God the Lord of Is -- ra -- el liv -- eth, be -- fore
    whom I stand, there shall not be dew nor rain these years,
    there shall not be dew nor rain,
    but ac -- cord -- ing to my word.
}

elijahRecBasso = {
    \key re \minor
    \time 4/4
    %1   pedale di re
    re2                                     re4                 re4                |
    %2
    re1                                                                            |
    %3   sotto "Lord" l'armonia cambia: si bemolle maggiore (letto)
    sib,1                                                                          |
    %4   pedale di la
    la,1~                                                                          |
    %5
    la,2.\fermata                                               r4                 |
    %6   (la voce da sola)
    R1                                                                             |
    %7   do, poi fa diesis a meta' battuta (letto dal revisore)
    do2(                                    fad,2)                                 |
    %8   sol, poi do diesis (letto dal revisore, sicurezza media)
    sol2(                                   dod2)                                  |
    %9   (dedotto)
    re2                                     sold,2~                                |
    %10
    sold,4             r4                   r2                                     |
    %11  pedale di la
    la,2                                    la,4                la,4               |
    %12
    la,1\fermata                                                                   |
}

% GLI ACCORDI che aprono l'Introduzione e punteggiano il recitativo, ridotti
% a tre note per la chitarra. Non sono accordi fermi: dentro c'e' una linea
% che si muove per grado. Alle battute 7-8 l'orchestra ha solo ottave tenute
% (do - fa diesis, sol - do diesis), gia' nel basso.
%
% BATTUTE 1-2: DUE VERSIONI, a scelta (opzione elijahRecDoppioPedale, vedi
% layers/overture-voci.ly). Che cosa dice la stampa (Novello, pagina 9 del
% PDF, e Peters, pagina 3; lette nel dicembre 2026 dall'assistente e poi, a
% parte, da due lettori indipendenti, uno per edizione: concordano; vedi
% fonti/README.md):
% il re sta fermo SOPRA (re', ribattuto: meta', quarto, quarto, poi intero
% con sf) e SOTTO (re, un'ottava sotto la sesta corda), e in mezzo si muove
% la triade: re fa la - mi sol sib (sul re tenuto) due volte - re fa la.
% E' un doppio pedale con il canto in mezzo.
%
%   elijahRecOttoniPedale   (predefinita) Indicazione di chi suona: tre note
%       sole, i due re e in mezzo UNA nota dell'accordo: la - sib - sol - la,
%       tutte sulla terza corda (tasti 2, 3, a vuoto, 2); re' sulla seconda
%       corda al terzo tasto, re sulla quarta a vuoto (sta nel basso). Il la
%       e il sib sono la voce superiore della triade stampata; il sol del
%       terzo accordo e' una SCELTA: la stampa li' ripete mi sol sib, e fra
%       queste note si prende il sol invece di ripetere il sib.
%   elijahRecOttoniTriadi   La versione precedente: la triade intera portata
%       sopra (la re' fa' - sib mi' sol'). Tiene le tre voci che si muovono,
%       ma PERDE il re fermo in alto: la nota piu' acuta sale e scende.
%
% DA RIVEDERE (stesso tipo di osservazione, non ancora applicata): alla
% battuta 5 la stampa ha il do diesis in cima (mi la dod'), come arrivo della
% linea fa - mi - re - do diesis; qui sotto l'accordo e' <la dod' mi'>, con
% il mi in cima.
%
% Chi suoni questi accordi in orchestra (ottoni, legni) dalle riduzioni per
% pianoforte non si vede: NON verificato sulla partitura.
elijahRecOttoniPedale = {
    \key re \minor
    \time 4/4
    %1
    <la re'>2                               <sib re'>4          <sol re'>4         |
    %2   sforzato
    <la re'>1                                                                      |
}

elijahRecOttoniTriadi = {
    \key re \minor
    \time 4/4
    %1   re minore, poi tutte le voci salgono di un grado (mi - sol - si bemolle
    %    sul re tenuto) e alla battuta 2 ridiscendono: la - si bemolle - la
    <la re' fa'>2                           <sib mi' sol'>4     <sib mi' sol'>4    |
    %2   sforzato: di nuovo re minore
    <la re' fa'>1                                                                  |
}

% Dalla battuta 3 alla fine: uguale per le due versioni. Lette sullo spartito
% e riscontrate da un revisore indipendente (novembre 2026). Nella stampa
% anche alla battuta 3 il re' resta in cima (qui e' gia' la nota piu' acuta).
elijahRecOttoniSeguito = {
    %3   si bemolle maggiore
    <fa sib re'>1                                                                  |
    %4   sul pedale di la la voce superiore scende fa - mi - re:
    %    re minore, settima di la, re minore, poi la settima diminuita
    <la re' fa'>4      <sol dod' mi'>4      <fa la re'>4        <fa si re'>4~      |
    %5
    <fa si re'>2                            <la dod' mi'>4.\fermata       r8       |
    %6-8  (silenzio, poi solo ottave tenute, gia' nel basso)
    s1*3
    %9   il re resta tenuto contro il sol diesis del basso: il tritono
    re'1~                                                                          |
    %10
    re'4               s2.                                                         |
    %11  la maggiore, poi si - re - fa (sul la del basso), due volte
    <la dod' mi'>2                          <fa si re'>4        <si re' fa'>4      |
    %12
    <la dod' mi'>1\fermata                                                         |
}
