\version "2.24.0"
\language "italiano"

% ACCORDI di Elijah, per le sigle e per i colori delle note strutturali.
% NON sono letti dallo spartito: sono DEDOTTI dalle voci trascritte (canto,
% basso e quel che c'e' delle voci interne). Dove le voci interne mancano
% l'accordo e' un'ipotesi. Da verificare all'ascolto.

% ---------- Introduzione: recitativo ----------
elijahRecAccordi = \chordmode {
  %1-2
  re2:m  mi2:dim/re | re1:m |
  %3   "Lord"
  sib1 |
  %4-5  pedale di la
  re4:m/la  la4:7  re4:m/la  sold4:dim7 |
  sold2:dim7        la2 |
  %6   (la voce sola)
  s1 |
  %7
  re2:7/do            re2:7/fad         |
  %8
  sol2:m              la2:7/dod         |
  %9
  re2:m               sold2:dim7        |
  %10
  sold4:dim7  s2.                       |
  %11
  la2                 si2:m7.5-/la      |
  %12
  la1                                   |
}

% ---------- Overture ----------
elijahAccordi = \chordmode {
  \partial 8 s8 |
  %1   (solo il semitono la - si bemolle)
  s1 |
  %2   soggetto
  la2:7               re2:m             |
  %3
  sol2:m              re2:m/la          |
  %4
  la2:7               re2:m             |
  %5
  sold1:dim7                            |
  %6   risposta
  mi2:7               la2:m             |
  %7   il basso scende per semitoni
  re4:7/fad  re4:m/fa  la4:m/mi  si4:7/red |
  %8
  mi2:m               la4:7/dod  re4    |
  %9
  sol1:m                                |
  %10  terza entrata
  la2:7               re2:m             |
  %11
  sol2:m              la2:7             |
  %12
  la2:7               re2:m             |
  %13
  si1:dim7                              |
  %14  quarta entrata
  mi2:7/sold          la2:m             |
  %15
  re2:m               la2:m             |
  %16
  mi2:7               la2:m             |
  %17
  fa2                 do2               |
  %18
  si1:dim7/re                           |
  %19  il soggetto nel basso
  sib2                do2:7             |
  %20
  fa2                 fa2/do            |
  % ---- 21-38: IPOTESI ricavate da due sole voci (canto e basso)
  %21
  fa2/la              fa4       sol4:7/si |
  %22
  do4.       la8:7/dod   re4:m    do4:7/mi |
  %23
  fa1/la                                |
  %24  il soggetto in la minore
  re4:m/fa   mi4:7    la2:m             |
  %25
  re4:7/fad  re4:m/fa   la2:m/mi        |
  %26
  re4:m      mi4:7    la4:7/dod  re4:m  |
  %27
  re4:m      mi4      si2:7/fad         |
  %28
  mi2:7/sold          la2:m             |
  %29
  re4.:m     mi8:7    la2:m             |
  %30
  la2                 re2:m/la          |
  %31  il soggetto nel basso
  la2:7               re2:m             |
  %32
  sol1:m/re                             |
  %33  il soggetto in sol minore
  re2:7               sol2:m            |
  %34
  sol4:7/si  do4:m    sol4:7/si  do4:m  |
  %35
  sol2:7/si           do2/mi            |
  %36
  do4        do4:7/mi   fa4     do4:7/mi |
  %37
  fa4        fa4:7/la   sib2            |
  %38
  sib1                                  |
  % 39-56: accordi DEDOTTI dalle note lette sulla riduzione Novello dai due
  % lettori di questo ramo dell'esperimento (uno legge, l'altro controlla);
  % non controllati da nessun altro. Al quarto, all'ottavo nella 45 e nella 49.
  %39
  sol4:m/sib  la4:7.9-  re4:m  la4:7.9-/sol |
  %40
  re4:m  mi4  la4:m  mi4:7/re |
  %41
  la4:m  si4:7  mi4:m  la4:m/do |
  %42
  si4:7  si4:7.9-  si4:7  si4:7.9- |
  %43
  si4:7  si4:7/la  si4:7/fad  mi4:m |
  %44
  mi4:7  mi4  la4:m/mi  mi4 |
  %45
  mi8:m  si8:7/fad  mi8:m/sol  si8:7/la  mi8:m/sol  la8:m  mi8:m/si  la8:m/do |
  %46
  sold4:dim7/re  la4:m/do  sold4:dim7/si  la4:m/do |
  %47
  sold4:dim7/si  si4:dim7/re  si4:dim7/fa  do4 |
  %48
  do4/mi  do4:7  fa2 |
  %49
  sol4:m7  do4:7/sol  do4:7/sol  do8:7/mi  re8:7.9-/la |
  %50
  re4:7/fad  re4:7.9-/do  re4:7/fad  re4:7.9-/do |
  %51
  re4:7/fad  re4:7.9-/mib  re8:7/fad  sol8:m  sol4:m/sib |
  %52
  sol2:7/fa  do2:7/mi |
  %53
  la2:7/sol  re2:m/fa |
  %54
  re4:7/fad  sol4:m7  do4:7/mi  fa4 |
  %55
  si4:7/red  mi4:m7.5-  la4:7/dod  re4:m |
  %56
  sol4:7/si  sold4:dim7/si  dod4:dim7/sib  sold4:dim7/re |
  % 57-77: a differenza delle battute prima, questi accordi sono LETTI sulla
  % riduzione Novello (tutte le note di ogni accordo) da un lettore separato;
  % NON ancora controllati da un secondo lettore. Semplificati al quarto
  % (all'ottavo dove l'armonia cambia piu' in fretta).
  %57
  la4:7/dod  sol4:m  la4:7/dod  sol4:m |
  %58
  la4:7/dod  dod4:dim7/sol  dod4:dim7/mi  dod8:dim7 re8:m |
  %59
  sol2:m  re2:m/la |
  %60
  sib4  fa4/do  re4:m  re4:m |
  %61
  sib2/fa  sol4:m  mi4:7/sold |
  %62  sesta tedesca (sib re fa sold) sul pedale di la
  re4:m/la  sib4:7/la  re4:m/la  sib4:7/la |
  %63
  re4:m/la  sold4:dim7/la  la4  re4:7.9-/la |
  %64
  sol4/la  re4:7.9-  sol4/la  la4:7 |
  %65
  re4:m/la  la4:7.9-  re4:m/la  re4:7.9-/la |
  %66
  sol4/la  mi4:7  la4  la4:7.9- |
  %67  l'accordo corto e' la dod fa (non un la maggiore semplice)
  sib4.  la8:aug  sib4.  la8:aug |
  %68
  sib8 sol8:m  la4:7/dod  la4:7/mi  re4:m |
  %69
  re8:m/fa sol8:m7  re4:m  re8:m/fa re8:m/la  re4:m |
  %70
  re8:m/fa sold8:dim7  re4:m  re8:m/fa re8:m/la  re4:m |
  %71
  re8:m/fa sold8:dim7/si  sold4:dim7/si  sold2:dim7/si |
  %72
  la1:7/dod |
  %73-75  nona di dominante, poi sul pedale di la
  la1:7.9- | la1:7.9- | la1:7.9- |
  %76
  re2:m/la  la2:7 |
  %77  salita cromatica sul pedale
  la8 re8:m/la la8:7 re8:m/la  sol8:m/la sol8:7/la do8/la la8:7 |
}
