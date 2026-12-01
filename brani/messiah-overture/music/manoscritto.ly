\version "2.24.0"
\language "italiano"

% MESSIAH, OVERTURE -- IL MANOSCRITTO del maestro M. Vercesi, battuta per
% battuta: Grave (12 battute scritte) e Allegro moderato (85 battute).
% Tre voci come sul rigo: alto (gambi in su), medio, basso (gambi in giu').
% Altezze SCRITTE, come nel manoscritto (notazione di chitarra): suonano
% un'ottava sotto. Il layer layers/manoscritto.ly le porta ai suoni reali.
%
% STATO: Note LETTE, CONTROLLATE da un secondo lettore e RILETTE una terza volta, a forte ingrandimento, col confronto della riduzione per pianoforte Schirmer (un lettore per gruppo di battute: la terza lettura non e' a sua volta controllata). Le correzioni sono nei commenti.
% Le letture grezze, con il grado di fiducia e le diteggiature lette, sono in
% fonti/manoscritto/lettura-pagine-1-2.txt e lettura-pagine-3-4.txt.
%
% Da sapere:
% - Grave: dopo la battuta 12 (prima volta) c'e' una doppia stanghetta; la
%   seconda volta (battuta 13) nel manoscritto non c'e'.
% - Allegro 74: nel manoscritto c'e' un solo accordo di un quarto, poi il rigo
%   e' vuoto: il soggetto che segue (si sol fad-mi) e' sottinteso ed e' aggiunto
%   qui su indicazione del chitarrista (la riduzione lo conferma).
% - Allegro 61: e' divisa tra due righi; il ritmo della prima meta' e' incerto.
% - Battute dubbie: Grave 5, 7, 8, 12; Allegro 11, 26, 30, 39, 45, 58, 60, 61,
%   63, 64, 69, 71, 72, 73.


msGraveAlto = {
    \key mi \minor
    \time 4/4
    %1
    <sol' mi''>4. <mi' do''>8 <sol' si'>4. <fad' la'>8 |
    %2
    <fad' red''>4. dod''16 si'16 <si' sol''>4. <si' sol''>8 |
    %3
    <mi' dod'' sol''>4. <mi' dod'' fad''>8 <dod'' fad''>4. <lad' dod'' mi''>8 |   % 2o lettore: anche il secondo accordo ha il mi' (media sicurezza)
    %4
    <fad' si' red''>4. <si' red'' fad''>8 <sol' re'' sol''>4. <re' sol' si''>8 |
    %5
    <sol' do'' mi''>4. la''8 sol''4. fad''8 |
    %6
    <la' re'' fad''>4. <fad' la''>8 <fad' si' re''>4. <fad' si' re''>8 |
    %7
    <si' re''>4. mi''8 <la' do''>4. si'8 |
    %8
    si'2~ si'8. si'16 si'8. si'16 |
    %9
    <sol' do'' mi''>4. fad''8 <la' do'' fad''>4. <si' mi''>16 <la' fad''>16 |
    %10
    <sol' si' sol''>4. <sol' si' sol''>8 <si' re''>4. <fad' si'>8 |
    %11
    <sol' si' mi''>4. si'8 <mi' la'>4. <red' fad' si'>8 |   % 3a lettura, col confronto della riduzione Schirmer: il sol' dell'ottavo appartiene alla voce di mezzo
    %12
    <red' fad' si'>2 r8. si'16 <la' dod''>8. red''16 |   % 3a lettura, col confronto della riduzione Schirmer: un la' sotto il dod''; terzo e quarto tempo poco sicuri (foto sfocata), il diesis del do e' dedotto
}

msGraveMedio = {
    \key mi \minor
    \time 4/4
    %1
    si4. la8 si4. si8 |
    %2
    s1 |
    %3
    s1 |
    %4
    s1 |
    %5
    s2 la'4 dod''4 |
    %6
    s1 |
    %7
    mi'4. s8 mi'4 <fad' la'>4 |
    %8
    <fad' la'>8. <fad' la'>16 <mi' sol'>8. <red' fad'>16 <mi' sol'>4 fad'4 |   % 3a lettura, col confronto della riduzione Schirmer: ci sono le terze sotto (segnalate dal chitarrista; sono anche nella riduzione); il red' del quarto bicordo e' poco sicuro; fad' sul quarto tempo
    %9
    s4 <la' do''>4 s2 |
    %10
    s1 |
    %11
    s4 la'8 sol'8 s2 |   % 3a lettura, col confronto della riduzione Schirmer: la' e sol' sono due ottavi uniti (la voce interna della riduzione)
    %12
    s1 |
}

msGraveBasso = {
    \key mi \minor
    \time 4/4
    %1
    mi2 s2 |
    %2
    si4. <sol mi'>8 fad4. mi8 |
    %3
    lad4. lad8 lad4. fad8 |
    %4
    si4. si8 si4. sol8 |
    %5
    do'2 <dod' mi'>4 <la mi'>4 |
    %6
    re'2 si4. si8 |
    %7
    sold2 la4 fad4 |
    %8
    red'4.. si16 mi4 re'4 |   % 3a lettura, col confronto della riduzione Schirmer: terzo tempo mi basso (non mi'); ritmo red'4.. si16 poco sicuro (prima: red'4. si8)
    %9
    do'4 la4 la4. sol16 fad16 |
    %10
    mi4. mi8 re'4. re'8 |
    %11
    do'4. do'8 do'4. si8 |
    %12
    si4. la8 sol4 fad4 |
}

msAllegroAlto = {
    \key mi \minor
    \time 4/4
    %1
    r4 si''4 sol''4 fad''8 mi''8 |
    %2
    fad''4 si'4 fad''4 sold''4 |
    %3
    la''4 mi''4 la''2~ |
    %4
    la''8 si''8 sol''8 la''8 fad''8 si''8 la''8 si''8 |
    %5
    sol''4 mi''4 si''2~ |
    %6
    si''4 la''8 sol''8 la''4 sol''8 fad''8 |
    %7
    sol''2~ sol''8 fad''8 sol''8 mi''8 |
    %8
    fad''4 si''4~ si''4 lad''4 |   % 3a lettura con la riduzione: fad'' sul primo tempo DEDOTTO da un gambo senza testa e dalla riduzione (sicurezza medio-bassa)
    %9
    si''8 si'8 dod''8 red''8 mi''2~ |
    %10
    mi''4 re''8 dod''8 re''4 do''8 si'8 |   % 3a lettura con la riduzione: do naturale sul quarto tempo (c'e' il bequadro del maestro, e la riduzione lo stampa)
    %11
    do''4. si'8 la'8 si'8 do''4 |   % 3a lettura con la riduzione: le stesse teste ridistribuite tra le voci secondo la riduzione
    %12
    red''4 mi''4~ mi''4 red''4 |
    %13
    mi''4 si'4 s2 |
    %14
    la'8 si'8 sol'8 la'8 fad'8 si'8 la'8 si'8 |
    %15
    sol'4 mi'8 fad'8 sol'2~ |
    %16
    do''8 re''8 si'8 do''8 la'8 re''8 do''8 re''8 |
    %17
    s4 re''4 <sol' sol''~>2 |   % 2o lettore: sul terzo tempo c'e' anche un sol' di meta' (nel manoscritto col gambo in giu'; qui scritto nell'accordo dell'alto)
    %18
    sol''2 fad''2 |
    %19
    <re'' sol''>4 re''4 si''4 la''8 sol''8 |
    %20
    la''4 re''4 re''4 re''4~ |   % 3a lettura con la riduzione: legatura disegnata verso la 21
    %21
    re''4 mi''4 do''4 si'8 la'8 |
    %22
    si'4 mi'4 <si' mi''>2 |
    %23
    <lad' dod''>4 <si' re'' fad''>4 re''4 dod''8 si'8 |
    %24
    dod''4 fad'4 dod''4 red''4 |
    %25
    mi''4 si'4 mi''2~ |
    %26
    mi''8 fad''8 re''8 mi''8 dod''8 fad''8 mi''8 fad''8 |
    %27
    red''8 sol''8 fad''8 sol''8 red''8 sol''8 fad''8 sol''8 |
    %28
    mi''8 la''8 sol''8 la''8 mi''8 la''8 sol''8 la''8 |
    %29
    fad''8 si''8 la''8 si''8 fad''8 si''8 la''8 si''8 |
    %30
    sol''8 do'''8 si''8 do'''8 sol''8 do'''8 si''8 do'''8 |
    %31
    la''8 re'''8 do'''8 re'''8 la''8 re'''8 do'''8 re'''8 |
    %32
    si''4 do'''8 si''8 la''8 sol''8 fad''8 mi''8 |
    %33
    re''4 mi''8 re''8 do''8 si'8 la'8 sol'8 |
    %34
    fad'4 la'4 fad'4 mi'8 re'8 |
    %35
    si'4 re''4 si'4 la'8 sol'8 |
    %36
    la'4 la''4 fad''4 mi''8 re''8 |
    %37
    si''4 re'''4 si''4 la''8 sol''8 |
    %38
    la''4 re''4 sol''2~ |
    %39
    sol''4 fa''8 mi''8 fa''4 mi''8 re''8 |   % 2o lettore: il segno in piu' e' un bequadro, fa naturale
    %40
    mi''4. re''8 mi''8 fad''8 sol''8 la''8 |
    %41
    fad''4 sol''4~ sol''4 fad''4 |
    %42
    <re'' sol''>2 s2 |
    %43
    fa''8 sol''8 mi''8 fa''8 re''8 sol''8 fa''8 sol''8 |
    %44
    <do'' mi''>4 s2. |
    %45
    re''8 mi''8 do''8 re''8 si'8 mi''8 re''8 mi''8 |
    %46
    do''8 mi''8 fad''8 sold''8 la''2~ |
    %47
    la''2 sold''2 |
    %48
    la''8 mi''8 re''8 mi''8 do''8 mi''8 re''8 mi''8 |
    %49
    la'8 re''8 do''8 re''8 la'8 re''8 do''8 re''8 |
    %50
    si'8 re''8 do''8 re''8 si'8 re''8 do''8 re''8 |
    %51
    sol'8 do''8 si'8 do''8 sol'8 do''8 si'8 do''8 |
    %52
    la'8 do''8 si'8 do''8 la'8 do''8 si'8 do''8 |
    %53
    fad'8 si'8 la'8 si'8 red'8 si'8 la'8 si'8 |
    %54
    sol'8 si'8 la'8 si'8 mi'8 mi''8 re''8 mi''8 |
    %55
    dod''8 fad''8 mi''8 fad''8 dod''8 fad''8 mi''8 fad''8 |
    %56
    red''8 si'8 dod''8 red''8 mi''8 fad''8 sol''8 la''8 |
    %57
    si''4 fad''4 red''4 dod''8 si'8 |   % 2o lettore (media sicurezza, serve un terzo sguardo): il primo tempo e' si'' acuto
    %58
    sol''4 si''4 sol''4 fad''8 mi''8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 58)
    %59
    <mi'' fad''>4 mi''4 red''4 dod''8 si'8 |
    %60
    mi''8 sol''8 si'4 sol'4 fad'8 mi'8 |   % 2o lettore (media sicurezza, serve un terzo sguardo): primo tempo due ottavi, come alla 58
    %61
    fad'8 mi'8 red'4 si'4 la'8 sol'8 |
    %62
    s4 fad''4 red''4 dod''8 si'8 |
    %63
    sol''4 s4 fad''2 |   % 2o lettore (bassa sicurezza, serve un terzo sguardo): vedi il medio
    %64
    sol''4 fad''8 mi''8 la''2 |
    %65
    fad''4 sol''8 fad''8 <fad'' si''>4 mi''8 re''8 |
    %66
    s4 si''4 sol''4 fad''8 mi''8~ |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 66)
    %67
    do'''4 do''4 <mi'' la'' do'''>2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 67)
    %68
    do'''4 si''2 la''4 |   % 2o lettore (media sicurezza, serve un terzo sguardo): sul primo tempo c'e' un do''', non una pausa
    %69
    si''4 fad''4 sol''4 mi''4~ |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 69)
    %70
    mi''2 red''2 |
    %71
    mi''4 si'4 do''2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 71)
    %72
    fad'8 la'8 sol'8 la'8 si'2~ |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 72)
    %73
    si'8 do''8 si'8 do''8 la'8 fad''8 mi''8 fad''8 |
    %74
    <fad' si' red''>4 si''4 sol''4 fad''8 mi''8 |   % DEDOTTO, indicazione del chitarrista: nel manoscritto c'e' solo l'accordo, poi il rigo e' vuoto; il soggetto (si sol fad-mi) e' sottinteso, come all'inizio ma senza la pausa
    %75
    fad''4 s4 fad''4 sold''4 |
    %76
    la''4 mi''8 re''8 la''2~ |
    %77
    la''8 si''8 sol''8 la''8 fad''8 si''8 la''8 si''8 |
    %78
    mi''2~ mi''8 mi''8 re''8 mi''8 |
    %79
    do''8 <do'' mi''>8 <si' re''>8 <do'' mi''>8 s8 mi''8 re''8 mi''8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 79)
    %80
    la'8 <do'' mi''>8 <si' re''>8 <do'' mi''>8 s8 mi''8 re''8 mi''8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 80)
    %81
    do''8 re''8 do''8 si'8 la'8 sol'8 do''8 mi'8 |
    %82
    <fad' si' red''>2 r4 <fad' si'>4 |
    %83
    mi''4. re''16 do''16 si'4 la'4 |
    %84
    sol'4. la'8 fad'4. mi'8 |
    %85
    s1 |
}

msAllegroMedio = {
    \key mi \minor
    \time 4/4
    %1
    s1 |
    %2
    s1 |
    %3
    s1 |
    %4
    s1 |
    %5
    s2 re''4 dod''8 si'8 |   % 3a lettura con la riduzione: nel manoscritto non c'e' la pausa e il mi'' e' una testa sola (quella dell'alto)
    %6
    dod''4 fad'4 dod''4 red''4 |
    %7
    mi''4 si'4 mi''2 |   % 3a lettura con la riduzione: nessuna legatura disegnata verso la 8 (la riduzione la ha, il maestro ribatte)
    %8
    fad''8 fad''8 re''8 mi''8 dod''8 fad''8 mi''8 fad''8 |
    %9
    red''4 fad'4 si'4 la'8 sol'8 |
    %10
    la'4 fad'4~ <fad' la'>4 mi'4 |   % 3a lettura con la riduzione: sul terzo tempo anche un la' (media sicurezza)
    %11
    mi'4 <mi' sold'>8 re'8 do'8 sol'8 <fad' la'>8 mi'8 |   % 3a lettura con la riduzione: vedi l'alto; il la' del quarto tempo e' disegnato come una X (testa o cancellatura?)
    %12
    <fad' si'>4 mi'8 do''8 la'4 <fad' si'>4 |
    %13
    <mi' si'>4 sol'4~ sol'8 mi'8 fad'8 sol'8 |
    %14
    s1 |
    %15
    s2 s8 sol'8 la'8 si'8 |   % 3a lettura con la riduzione: le pause non sono disegnate
    %16
    sol'2 fad'2 |
    %17
    <sol' si'>4 si'8 la'8 si'8 si'8 do''8 re''8 |
    %18
    mi''8 fad''8 re''8 mi''8 do''4 la'4 |
    %19
    s4 si'4 <sol' re''~>2 |   % 3a lettura con la riduzione: l'arco in fondo al rigo e' la legatura del re'' verso la 20, come nella riduzione
    %20
    <fad' re''>4 si'4 la'4 sol'8 fad'8 |
    %21
    <mi' sol'>4 <la' do''>4 mi'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 21)
    %22
    s1 |
    %23
    s1 |
    %24
    s4 re'4 fad'4 si'8 lad'8 |
    %25
    si'4. la'8 sol'2 |   % 2o lettore: sol' di meta' sul terzo tempo (media sicurezza)
    %26
    <fad' dod''>4 <fad' si'>4 si'4 lad'4 |   % 2o lettore: il fad' del terzo tempo e' il basso (c'e' una p di pollice)
    %27
    si'4 <si' red''>4~ <si' red''>4 <si' red''>4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 27)
    %28
    <mi' la'>2 <mi' la'>2 |
    %29
    la'4 si'4 la'2 |
    %30
    si'4 do''4 s8 mi''8 re''8 mi''8 |
    %31
    re''2 re''4 s4 |
    %32
    re''4 mi''8 re''8 do''8 si'8 la'8 do''8 |
    %33
    sol'2 s2 |
    %34
    s1 |
    %35
    sol'2 s2 |
    %36
    fad'2 la'4 sol'8 fad'8 |
    %37
    <sol' si'>2 s2 |
    %38
    <fad' re''>4 fad'4 <sol' re''>4 do''8 si'8 |
    %39
    do''4 <la' re''>4 <la' do''>4 sol'4 |
    %40
    <sol' do''>4 <sol' si'>4 sol'8 la'8 si'8 do''8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 40)
    %41
    <la' re''>4 <sol' re''>4 <la' do''>4 <la' re''>4 |   % 2o lettore (media sicurezza, serve un terzo sguardo): terzo accordo con do''
    %42
    r8 sol'8 la'8 si'8 <sol' do''>8 do''8 re''8 mi''8 |
    %43
    do''4 s4 sol'4 <sol' si'>4 |
    %44
    r8 mi'8 fad'8 sold'8 la'8 la'8 si'8 do''8 |
    %45
    la'2 sold'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 45)
    %46
    la'4 s4 r8 mi''8 re''8 do''8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 46)
    %47
    si'2. si'4 |
    %48
    do''2 la'4 s4 |
    %49
    re'2 <re' la'>4 la'4 |
    %50
    <re' sol'>4 sol'4 s2 |
    %51
    s2 <do' mi'>2 |
    %52
    s4 re'4 re'4 fad'4 |
    %53
    s1 |
    %54
    mi'4 red'4 mi'4 si'4 |
    %55
    la'4 fad'4 fad'4 s4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 55)
    %56
    fad'8 red'8 mi'8 fad'8 sol'8 la'8 si'8 do''8 |
    %57
    si'4 red''4 fad'4 red'4 |   % 2o lettore (media sicurezza, serve un terzo sguardo): il si' e' una nota interna
    %58
    <si' mi''>2 mi''4 s4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 58)
    %59
    si'2 fad'4 red'4 |
    %60
    <mi' si'>4 sol'4 mi'4 s4 |   % 2o lettore (media sicurezza, serve un terzo sguardo): vedi l'alto
    %61
    s2 mi'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 61)
    %62
    la'2 la'2 |
    %63
    <si' mi''>4 <red' sol'>4 <mi' si'>4 la'8 sol'8 |   % 2o lettore (bassa sicurezza, serve un terzo sguardo): secondo tempo come alla 57
    %64
    do''2 la'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 64)
    %65
    la'4 la'4 s2 |   % 2o lettore (media sicurezza, serve un terzo sguardo): la' la', non si' si'
    %66
    <sol' si'>4 sol'4 si'2 |
    %67
    mi''4 s2. |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 67)
    %68
    fad''2 mi''2 |
    %69
    red''2 si'8 sol'8 la'8 si'8 |   % 2o lettore (media sicurezza, serve un terzo sguardo): settimo ottavo la'
    %70
    do''4 <sol' si'>4 la'4 <fad' si'>4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 70)
    %71
    si'8 sol'8 fad'8 sol'8 mi'8 la'8 sol'8 la'8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 71)
    %72
    s2 re'8 sol'8 fad'8 sol'8 |
    %73
    s4 sol'4 s8 la'8 sol'8 la'8 |
    %74
    s1 |
    %75
    s4 <sol' si'>4 si'4 <si' mi''>4 |
    %76
    mi''4 s4 do''2 |
    %77
    si'4 si'4 s4 red''4 |
    %78
    la'8 la'8 sold'8 la'8 <mi' si'>2 |
    %79
    s2 sold'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 79)
    %80
    s2 si'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 80)
    %81
    s2 mi'4 fad'4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 81)
    %82
    s1 |
    %83
    si'4 s2. |
    %84
    mi'2 red'2 |
    %85
    s1 |
}

msAllegroBasso = {
    \key mi \minor
    \time 4/4
    %1
    s1 |
    %2
    s1 |
    %3
    s1 |
    %4
    s1 |
    %5
    s1 |
    %6
    s1 |
    %7
    s1 |
    %8
    s1 |
    %9
    s4 si4 sol4 fad8 mi8 |
    %10
    fad4 si4 fad4 sold4 |
    %11
    la4 mi4 la2~ |
    %12
    la8 si8 sol8 la8 fad8 si8 la8 si8 |
    %13
    sol4 mi'4 mi2~ |
    %14
    mi2 red'2 |
    %15
    mi4 s2. |
    %16
    s1 |
    %17
    s2 r8 sol8 la8 si8 |
    %18
    do'8 re'8 si8 do'8 la8 re'8 do'8 re'8 |
    %19
    si4 sol4 s2 |
    %20
    s4 sol'4 fad'4 mi'8 re'8 |
    %21
    s2 la2 |   % 2o lettore: il la sta sotto il terzo tempo, non il secondo
    %22
    s4 la4 sol4 fad8 mi8 |
    %23
    fad4 si4 s2 |
    %24
    s4 si4 la4 sol8 fad8 |
    %25
    sol4. fad'8 mi'8 re'8 dod'8 si8 |
    %26
    lad4 si4 fad'4 fad4 |   % 2o lettore: vedi il medio; prima qui era illeggibile
    %27
    si4 si2 si4 |
    %28
    do'2 dod'2 |
    %29
    re'2 red'2 |
    %30
    mi2. mi'4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 30)
    %31
    fad'2. fad'4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 31)
    %32
    sol'2 la2 |
    %33
    si4 do'8 si8 la8 sol8 fad8 mi8 |
    %34
    re'1 |
    %35
    re'2 re'2 |
    %36
    re'2 s2 |
    %37
    re'2 re'2 |
    %38
    s4 re'4 si4 la8 sol8 |
    %39
    la4 re'8 do'8 la4 si4 |
    %40
    do'4 sol4 do'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 40)
    %41
    r8 re'8 si8 do'8 la8 re'8 do'8 re'8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 41)
    %42
    <si sol'>2 mi'4 re'8 do'8 |
    %43
    re'4 sol4 si4 r4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 43)
    %44
    do'4 mi'4 <do' mi'>4 si8 la8 |
    %45
    si4 mi4 mi'4 mi4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 45)
    %46
    r4 mi'4 do'4 si8 la8 |
    %47
    re'8 mi'8 do'8 re'8 si8 mi'8 re'8 mi'8 |
    %48
    do'4 do'4 la4 do'4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 48)
    %49
    fad4 fad4 r4 fad4 |
    %50
    sol4 r4 sol4 fad4 |   % 2o lettore (sicuro): terzo tempo sol, quarto fad
    %51
    mi2 s2 |
    %52
    fad2 fad4 s4 |
    %53
    red'2 si2 |
    %54
    mi4 fad4 sol4 sold4 |   % 2o lettore (sicuro): primo tempo mi: linea che sale
    %55
    la2 lad2 |
    %56
    si4 la4 sol4 fad8 mi8 |
    %57
    red'4 si4 si4 si4 |
    %58
    si4 si4 si4 si4 |
    %59
    si4 si4 si4 si4 |
    %60
    si4 si4 si4 si4 |
    %61
    si4 si4 sol4 fad8 mi8 |   % 2o lettore (sicuro): due si di un quarto, non una meta'
    %62
    fad4 si4 si2~ |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 62)
    %63
    si4 si4 sol4 fad8 mi8 |   % 2o lettore (bassa sicurezza, serve un terzo sguardo): il pedale di si continua
    %64
    do'2. si8 la8 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 64)
    %65
    re'2. do'8 si8 |
    %66
    mi'4 s4 mi4 sol4 |
    %67
    la4 mi'4 do'4 si8 la8 |
    %68
    re'2 do'2 |
    %69
    si2 mi'8 mi8 fad8 sol8 |
    %70
    la8 si8 sol8 la8 fad8 si8 la8 si8 |
    %71
    sol4 fad4 la2 |
    %72
    re'4 fad4 sol4 sol4 |
    %73
    <do' mi'>2 do'2 |
    %74
    si4 s2. |
    %75
    r4 mi'4 re'4 do'8 si8 |
    %76
    do'4. si8 la8 sol8 fad8 mi8 |
    %77
    red'4 mi4 si4 si4 |
    %78
    do'4 mi'4 sold2 |
    %79
    <la mi'>2 <si re'>2 |
    %80
    <do' mi'>2 <sold mi'>2 |
    %81
    <la mi' la'>2 do'2 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 81)
    %82
    si2 r4 <la red'>4 |
    %83
    <sol mi'>2. <la do' mi'>4 |   % 3a lettura con la riduzione Schirmer: cambiata; il perche' e' nella terza lettura (fonti/manoscritto/terza-lettura-allegro-*.txt, battuta 83)
    %84
    si2 si4 la4 |
    %85
    <mi mi'>1 |
}
