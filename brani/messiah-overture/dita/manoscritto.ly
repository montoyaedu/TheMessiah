\version "2.24.0"
\include "../../../lib/opzioni.ly"

% DITEGGIATURA E ANNOTAZIONI DEL MANOSCRITTO del maestro M. Vercesi.
% Per ogni voce NOME di music/manoscritto.ly una variabile NOMEDita con lo
% stesso ritmo scritto a spazi: dita (-3), corde (\2), e le parole, i barre' e
% gli altri segni a matita come \markup; il lato di ogni dito come nel manoscritto
% (^ sopra, _ sotto, \sx a sinistra, \dx a destra; \ditaSx e \ditaDx per gli
% accordi); gli archi di fraseggio; i gambi dove il manoscritto li ha al contrario
% dei nostri (\stemDown, \stemUp). Un punto interrogativo = lettura incerta.
% Caratteri: cifre delle dita, lettere p i m a e trillo usano sempre quelli
% standard (\dito, \destra, \trillo), anche quando sono scritti come \markup;
% la "o" del manoscritto (corda a vuoto) e' incisa come 0.
% LETTO da un solo lettore per pagina: NON ancora controllato.

msGraveAltoDita = {
    %1
    s4. s8_\markup \column { \dito "2" \dito "3" } s4. s8 |
    %2
    s4. s16^2 s16 s4.^\markup { \hspace #-1.5 \dito "4" }_\markup { \hspace #-3 \dito "0" } s8 |
    %3
    s4. s8 s4. \ditaDx s8-4-3^\markup { \italic "(arco)" \hspace #1 "*" } \ditaSuGiu |
    %4
    s4. s8-2-3^\markup { \italic "(arco) ↗" \column { "BARRE" "  5 CORDE" } } s4._\markup { \hspace #2 \dito "3" } s8^\markup { \hspace #-2 \dito "4?" } |
    %5
    s4. s8\dx 4_( s4.) s8_\markup { \destra "a" } |
    %6
    \ditaSx s4.-1-2-1^\markup { \hspace #-2 "[" } \ditaDx s8-3 \ditaSuGiu s4. s8 |
    %7
    s4. s8^0 s4. s8\dx 0 |
    %8
    s2\sx 1 s8. s16 s8. s16 |
    %9
    s4. s8\dx 3 s4.^\markup { \trillo "?" } s16 s16 |
    %10
    s4.^\markup { \hspace #-2 \dito "2" } s8 s4.^\markup { \hspace #2 \dito "1" } \ditaDx s8-2 \ditaSuGiu |
    %11
    s4. s8 s4. \ditaDx s8-3^\markup { \hspace #-5 "[ 2" \hspace #4 \dito "0" } \ditaSuGiu |
    %12
    s2 s8. s16 s8._\markup { \dito "1?" } s16^\markup { \hspace #4 \italic "(dopo la doppia stanghetta: ↗ e ricciolo)" } |
}

msGraveMedioDita = {
    %1
    s4.\dx 1 s8 s4._1 s8 |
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
    s4. s8 s4 s4-4-2 |
    %8
    s8. s16 s8._\markup { \dito "1?" } s16 s4 s4 |
    %9
    s1 |
    %10
    s1 |
    %11
    s4 \stemDown s4_2 \stemUp s2 |
    %12
    s1 |
}

msGraveBassoDita = {
    %1
    s1 |
    %2
    s4. s8-3-1 s4._2 s8 |
    %3
    s4. s8 s4. s8\dx 1 |
    %4
    s4. s8 s4.\dx 1 s8 |
    %5
    s2_\markup { \hspace #-9 \column { "BARRE'" "  A CERNIERA" } } \ditaDx s4-3 \ditaSuGiu s4 |
    %6
    s2_\markup { \destra "a" } s4. s8 |
    %7
    s2 s4 s4\dx 1 |
    %8
    s4._4 s8 s4 s4_\markup { \hspace #2 \dito "1?" } |
    %9
    s4 s4 s4. s16\sx 2_\markup { \destra "p" } s16_\markup { \hspace #1.5 \destra "p" } |
    %10
    s4._\markup { \destra "p" } s8_\markup \column { \line { \hspace #3 \dito "1?" } "↓" "STOP AL" "  POLLICE" } s4. s8\dx 3 |
    %11
    s4.\sx 3 s8 s4._3_\markup { \hspace #-6 "*" } s8\dx 4 |
    %12
    s4._\markup { \destra "p?" } s8_\markup { \destra "p" } s4_\markup { \line { \dito "0?" \destra "p" \destra "a?" } } s4\dx 1_\markup { \destra "p" } |
}

msAllegroAltoDita = {
    %1
    \stemDown s4 s4^\markup { \hspace #-7 "TILMANN HOPSTOCK, DAVID RUSSELL" } s4 s8 s8 \stemUp |
    %2
    \stemDown s4 s4 s4 s4^\markup \trillo "" \stemUp |
    %3
    \stemDown s4 s4 s2 \stemUp |
    %4
    \stemDown s8 s8 s8 s8 s8_3 s8_4 s8_1 s8_3 \stemUp |
    %5
    \stemDown s4 s4 \stemUp s2 |
    %6
    s1 |
    %7
    s1 |
    %8
    s4 s4 s4 s4\dx 2 |
    %9
    s8 s8\dx 0 s8 s8 s2 |
    %10
    s1 |
    %11
    s4. s8 s8 s8 s8\sx 3 s8\dx 1^\markup \column { \destra "i" "4↓" } |
    %12
    s4^\markup { \italic "(accordo in cerchio tratteggiato)" } s4 s4 s4 |
    %13
    s1 |
    %14
    \stemDown s8\dx 1^([ s8)] \stemUp s8_0_([^\markup "IV POS" s8\dx 4)] s8\dx 1^( s8) s8_4^( s8) |
    %15
    s4\dx 0 \stemDown s8_1 s8_3 s2_3 \stemUp |
    %16
    s8^\markup { \hspace #1.5 \dito "4?" } s8_4 s8_0 s8_4 s8_\markup { \dito "1?" } s8_\markup { \dito "2?" } s8_4 s8 |
    %17
    s4 s4^2 s2^\markup { \italic "(cerch.)" } |
    %18
    s2 s2\dx 2 |
    %19
    s4-3-4^\markup { \italic "(re'' cerch.)" } s4^\markup { \italic "(cerch.)" } s4 s8^4 s8\dx 1_( |
    %20
    s4) s4^2^\markup { \italic "(cerch.)" } s4^\markup { \italic "(cerch.)" } s4^\markup { \italic "(cerch.)" } |
    %21
    s4 s4 s4_\markup { \dito "2?" } s8_4 s8 |
    %22
    s4_4 s4 s2 |
    %23
    \ditaDx s4-2^\markup "II" s4-3-2^\markup "*" \ditaSuGiu s4_2 s8_1 s8_3 |
    %24
    s4_3 s4 s4\sx 3 s4\dx 4 |
    %25
    s4 s4 s2\sx 1 |
    %26
    s8 s8\dx 1^\markup { \hspace #-2 "[" } s8 s8\dx 0 s8 s8 s8 s8 |
    %27
    s8 s8 s8 s8 s8 s8 s8 s8_3 |
    %28
    s8 s8 s8_3 s8 s8 s8 s8_2 s8 |
    %29
    s8\sx 1 s8_4 s8 s8 s8\sx 3 s8_4 s8_1 s8 |
    %30
    s8 s8 s8^\markup { \dito "3?" } s8 s8_\markup { \line { \destra "p" \dito "3?" } } s8_4 s8_4 s8_4 |
    %31
    s8\sx 3 s8_4 s8_1 s8 s8 s8 s8 s8 |
    %32
    s4\sx 4^\markup { \hspace #-3 "[" } s8\sx 4 s8 s8\sx 4 s8\dx 1 s8\dx 3 s8\dx 0 |
    %33
    s4 s8 s8 s8 s8 s8\dx 2 s8 |
    %34
    s4\sx 3 s4 s4 s8 s8 |
    %35
    s4 s4_2 s4 s8_1 s8 |
    %36
    s1 |
    %37
    s4\sx 4 s4\sx 4 \stemDown s4_\markup { \dito "1?" } s8\sx 4 s8\dx 1^\markup { \hspace #-2 "[" } \stemUp |
    %38
    s4\sx 4 s4 s2 |
    %39
    s1 |
    %40
    s4. s8_3 s8 s8^\markup \translate #'(-2 . 0) "[" s8^3 s8\dx 4 |
    %41
    s4^2 s4^4 s4 s4 |
    %42
    s1 |
    %43
    s8^\markup \translate #'(-2 . 0) "[" s8 s8 s8_1 s8 s8_4 s8 s8 |
    %44
    s1 |
    %45
    s8\sx 4 s8 s8_1 s8_4 s8 s8 s8 s8 |
    %46
    s8^\markup \translate #'(-2 . 0) \italic "P?" s8 s8_3 s8_4 s2 |
    %47
    s2 s2_4 |
    %48
    s8\sx 4 s8_0 s8_4 s8 s8 s8 s8^\markup { \italic "(nota cerchiata)" } s8 |
    %49
    s8^\markup \translate #'(-2 . 0) \line { \dito "3" \dito "0" \fontsize #-4 \italic "?" } s8^\markup { \italic "(nota cerchiata)" } s8 s8 s8 s8 s8 s8 |
    %50
    s1 |
    %51
    s1 |
    %52
    s8 s8 s8 s8 s8 s8 s8 s8^\markup { \line { \dito "1" \dito "0" \dito "2" } \fontsize #-4 \italic "?" } |
    %53
    s8\sx 1 s8_0 s8_4 s8 s8\dx 1 s8 s8_3 s8 |
    %54
    s8 s8 s8\dx 3 s8 s8^1 s8 s8^1^\markup \translate #'(-2 . 0) \italic "6?" s8 |
    %55
    s8^\markup \translate #'(-2 . 0) "[" s8 s8_4 s8_4 s8\dx 3 s8_4 s8\dx 1_\markup { \circle \dito "3" \italic "(cancellato)" } s8 |
    %56
    s8^\markup \translate #'(-2 . 0) "[" s8 s8 s8 s8 s8 s8\sx 4 s8\dx 4 |
    %57
    s4_4 s4 s4 s8 s8 |
    %58
    s8^\markup \translate #'(-2 . 0) "VII [" s8 s2^2 s8 s8_\markup { \dito "0?" } |
    %59
    s4^\markup \translate #'(-2 . 0) "II [" s4 s4 s8 s8 |
    %60
    s8 s8 s4 s4 s8\sx 1 s8_4 |
    %61
    s8 s8 s4 s4^\markup \translate #'(-2 . 0) \dito "0?" s8 s8 |
    %62
    s4 s4^\markup \translate #'(-2 . 0) "[" s4^\markup { \hspace #1.5 \dito "3?" } s8 s8_3 |
    %63
    s4 s4 s2\sx 4 |
    %64
    s1 |
    %65
    s4\sx 2 s8 s8 s4^\markup \translate #'(-2 . 0) "[" s8_3 s8\dx 3 |
    %66
    s4 s4_\markup { \dito "3?" } s4\dx 4 s8_4 s8_2 |
    %67
    s4^\markup { \hspace #1.5 \dito "4?" } s4\sx 1 s2-3-4-2 |
    %68
    s4 s2_4 s4_4 |
    %69
    s4^\markup \translate #'(-2 . 0) "[" s4_\markup { \dito "3" \line { \destra "m" \destra "p" } \fontsize #-4 \italic "?" } s4\dx 4 s4 |
    %70
    s2 s2\dx 4^\markup \translate #'(-2 . 0) "[" |
    %71
    s4^\markup \translate #'(-2 . 0) \destra "a" s4 s2 |
    %72
    s8_\markup { \hspace #1 \dito "3?" } s8 s8 s8_\markup { \dito "4?" } s2 |
    %73
    s8 s8_(_\markup { \destra "a" } s8 s8_\markup { \destra "a" }) s8\sx 2 s8^\markup \translate #'(-2 . 0) \italic "[ (matita)" s8 s8_\markup { \italic "↓→" } |
    %74
    s1 |
    %75
    s4_3 s4 s4\sx 3 s4^3 |
    %76
    s4 s8 s8_2 s2\dx 4 |
    %77
    s8 s8_4 s8\dx 1 s8_2 s8^\markup \translate #'(-2 . 0) "[" s8 s8\sx 4 s8_\markup { \dito "1?" } |
    %78
    s2 s8 s8 s8_3^\markup \translate #'(-2 . 0) \italic "(segno)" s8 |
    %79
    s1 |
    %80
    s8 s8_\markup \dito "4" s8_\markup "— 4" s8_\markup "— 4" s8\sx 4 s8 s8 s8 |
    %81
    s8 s8 s8 s8 s8^1 s8 s8^1 s8_2 |
    %82
    \ditaSx s2-2_\markup \translate #'(-2 . 0) "—" \ditaSuGiu s4 s4-2-0 |
    %83
    s4. s16_\markup { \dito "4?" } s16_1 s4 s4_\markup \translate #'(-2 . 0) \dito "2?" |
    %84
    s4. s8_1 s4.\4\dx 1 s8_4 |
    %85
    s1 |
}

msAllegroMedioDita = {
    %1
    s1 |
    %2
    s1 |
    %3
    s1 |
    %4
    s1 |
    %5
    \stemDown s4 s4 s4 s8 s8 \stemUp |
    %6
    \stemDown s4 s4 s4 s4 \stemUp |
    %7
    \stemDown s4 s4 s2 \stemUp |
    %8
    \stemDown s8 s8 s8 s8 s8_2 s8 s8\dx 1 s8\dx 3 \stemUp |
    %9
    s1 |
    %10
    s4 s4 s4 s4\dx 2_\markup { \italic "(cerch.)" "—" } |
    %11
    s4\sx 2_\markup { \hspace #-4 "—" \italic "(mi' cerch.)" } s8_\markup { \italic "(mi' cerch.)" } s8 s8 s8 s4 |
    %12
    s4 s8\sx 2_\markup { \italic "(cerch.)" } s8 s4\dx 3 s4 |
    %13
    \ditaSx s4-1 \ditaSuGiu s4 s8 s8 s8_3 s8\dx 0 |
    %14
    s1 |
    %15
    s2 s8 s8_0_( s8_\markup { \dito "1?" } s8) |
    %16
    \stemDown s2 s2\dx 3 \stemUp |
    %17
    \stemDown s4 s8_3 s8_1 \stemUp s8 s8 s8 s8 |
    %18
    \stemDown s8 s8 s8_4 s8 s4\sx 1 \stemUp s4\dx 3 |
    %19
    s4 s4\dx 4 \stemDown s2 \stemUp |
    %20
    \stemDown s4 s4 s4 s8 s8\dx 3 \stemUp |
    %21
    \ditaDx s4-1-0 s4-3-1_\markup { \destra "p" } \ditaSuGiu s2 |
    %22
    s1 |
    %23
    s1 |
    %24
    s4 s4 s4\dx 1 s8\sx 3 s8\dx 2 |
    %25
    s1 |
    %26
    s4_\markup { \line { \dito "4?" \dito "2" } } s4 s4 s4_\markup { \dito "4?" } |
    %27
    s1 |
    %28
    \stemDown s2^\markup { \hspace #-2 "[" } s2 \stemUp |
    %29
    \stemDown s4\sx 1 s4\dx 0_\markup { \destra "p" } s2\dx 2 \stemUp |
    %30
    \stemDown s4 s4_1 s8 s8_1 s8_3 s8_1 \stemUp |
    %31
    \stemDown s2\sx 1 s4\dx 1_\markup { \hspace #-2 \destra "p" } \stemUp s4 |
    %32
    s4\sx 3 \stemDown s8\sx 1 s8 s8\sx 3 s8\sx 2 s8\dx 2 s8_\markup { \hspace #1.5 \dito "1?" } \stemUp |
    %33
    s1 |
    %34
    s1 |
    %35
    s1 |
    %36
    s2\dx 2 s4 s8 s8 |
    %37
    \stemDown s2 \stemUp s2 |
    %38
    s4-2-1 s4 s4 \stemDown s8 s8 \stemUp |
    %39
    s4 s4^\markup { \hspace #-2 \italic "[ ?" } s4 s4 |
    %40
    s4 s4 s8 s8 s8_0 s8_1 |
    %41
    \ditaDx s4-1-3 \ditaSuGiu s4 \ditaSx s4-2-1 \ditaSuGiu s4^\markup \translate #'(-2 . 0) "["^\markup { \dito "3?" } |
    %42
    s8 s8 s8 s8 s8 s8 s8_4 s8 |
    %43
    s1 |
    %44
    s8 s8_4 s8^1 s8\dx 3 s8 s8 s8 s8 |
    %45
    \stemDown s2\dx 3 \stemUp s2 |
    %46
    s2 s8 s8_3 s8_2^\markup { \italic "(segno cerchiato)" } s8_3 |
    %47
    \stemDown s2.\sx 1 \stemUp s4 |
    %48
    s2_\markup { \dito "3?" } s4 s4 |
    %49
    s1 |
    %50
    s1 |
    %51
    s1 |
    %52
    s4 s4 s4 s4_\markup { \hspace #1.5 \dito "1?" } |
    %53
    s1 |
    %54
    s4\sx 2 s4\dx 1 s4 s4\dx 3 |
    %55
    s4 s4\sx 3 s4\sx 1 s4 |
    %56
    s8 s8_\markup { \hspace #1.5 \dito "3?" } s8 s8 s8 s8 s8 s8_3 |
    %57
    s1 |
    %58
    s1 |
    %59
    s1 |
    %60
    \ditaSx s4-2 \ditaSuGiu s4 s4 s4 |
    %61
    s2 s2\sx 2 |
    %62
    s2^\markup \translate #'(-2 . 0) \italic "3/ ?" s2 |
    %63
    s4 s4 \ditaSx s4-2^\markup \translate #'(-2 . 0) \dito "0?" \ditaSuGiu s8^1 s8 |
    %64
    s1 |
    %65
    \stemDown s4\sx 1 s4 \stemUp s2 |
    %66
    s4^\markup \translate #'(-2 . 0) \italic "3/ ?"_\markup { \italic "(testa cerchiata)" } s4 s2\sx 1 |
    %67
    s1 |
    %68
    \stemDown s2\dx 1 s2\sx 3 \stemUp |
    %69
    \stemDown s2\dx 2 \stemUp s8 s8 s8\dx 2 s8 |
    %70
    s4\sx 1 s4 s4 s4-2-3 |
    %71
    \stemDown s8^\markup \translate #'(-2 . 0) \destra "m" s8\dx 3 s8^\markup { \line { \destra "m" \destra "a?" } } s8 s8 s8 s8 s8^1 \stemUp |
    %72
    s2 \stemDown s8 s8^\markup { \dito "4?" } s8 s8 \stemUp |
    %73
    s1 |
    %74
    s1 |
    %75
    s4 s4 s4 s4-2-4 |
    %76
    s4 s4 s2\dx 3 |
    %77
    s4\dx 0 s4\dx 0 s4 s4_2 |
    %78
    \stemDown s8^\markup \translate #'(-2 . 0) \dito "1?" s8 s8 s8 \stemUp \ditaSx s2-2 \ditaSuGiu |
    %79
    s1 |
    %80
    s1 |
    %81
    s2. s4_4 |
    %82
    s1 |
    %83
    s1 |
    %84
    s2^\markup \translate #'(-2 . 0) \dito "-1" s2\sx 3 |
    %85
    s1 |
}

msAllegroBassoDita = {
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
    s4 s4 s4\dx 2 s8\dx 2 s8 |
    %10
    s1 |
    %11
    s4\dx 1 s4 s2 |
    %12
    s8 s8 s8\sx 3 s8 s8_2 s8\dx 1 s8 s8 |
    %13
    s4\sx 2 s4_\markup { \hspace #1 \destra "p" } s2 |
    %14
    s2 s2_\markup { \hspace #2 \dito "3?" } |
    %15
    s1 |
    %16
    s1 |
    %17
    s1 |
    %18
    s8 s8 s8_1 s8\dx 3 s8 s8 s8_4 s8 |
    %19
    s4\dx 1 s4\dx 1 s2 |
    %20
    s4 s4 s4 s8 s8_4 |
    %21
    s2 s2_\markup { \dito "0?" } |
    %22
    s4 s4 s4\dx 3 s8 s8 |
    %23
    s1 |
    %24
    s4 s4\sx 2_\markup { \dito "4?" } s4\dx 0 s8 s8 |
    %25
    s4.\sx 3 s8\dx 4 s8_2 s8 s8_3 s8_1 |
    %26
    s4_1 s4 s4_\markup { \line { \destra "p" \dito "3?" } } s4 |
    %27
    s4 s2_\markup { \hspace #4 \destra "(p)" } s4 |
    %28
    s2\dx 2 s2\dx 3 |
    %29
    s2\dx 0 s2\dx 1 |
    %30
    s2 s4 s4\dx 2 |
    %31
    s2_2 s4 s4 |
    %32
    s2_1 s2 |
    %33
    s4\sx 2 s8 s8 s8 s8 s8\dx 1 s8 |
    %34
    s1\dx 4 |
    %35
    s1 |
    %36
    s2_3 s2 |
    %37
    s1 |
    %38
    s4 s4\dx 3 s4 s8 s8 |
    %39
    s1 |
    %40
    s4 s4\dx 2 s2_2 |
    %41
    s8 s8 s8\dx 1 s8\dx 2 s8\dx 0 s8 s8\dx 2 s8\dx 0 |
    %42
    s1 |
    %43
    s4_\markup { \hspace #1.5 \dito "-1?" } s4 s4_2 s4 |
    %44
    s4\sx 1 s4\dx 4 \ditaDx s4-2 \ditaSuGiu s8\sx 2^\markup \translate #'(-2 . 0) "—" s8 |
    %45
    s4_2 s4 s4 s4_\markup { \hspace #1.5 \dito "-1?" } |
    %46
    s4 s4\dx 2 s4\dx 1 s8\sx 1 s8^0 |
    %47
    s8 s8 s8 s8 s8\dx 1 s8\dx 2 s8 s8\dx 1 |
    %48
    s4\dx 2 s4 s4 s4 |
    %49
    s4\dx 2 s4 s4 s4 |
    %50
    s1 |
    %51
    s1 |
    %52
    s1 |
    %53
    s2\dx 3 s2_2 |
    %54
    s4 s4\dx 2 s4\dx 2 s4\dx 2 |
    %55
    s2 s2-2 |
    %56
    s4\dx 4 s4 s4\dx 2 s8\sx 2^\markup \translate #'(-2 . 0) "—" s8 |
    %57
    s4\dx 2 s4 s4 s4 |
    %58
    s1 |
    %59
    s1 |
    %60
    s4 s4 s4 s4_\markup { \hspace #1.5 \dito "3?" } |
    %61
    s4 s4 s4\sx 4 s8 s8 |
    %62
    s1 |
    %63
    s4 s4 s4\sx 3 s8 s8 |
    %64
    s2_\markup { \hspace #2 \italic "(segno a V)" } s4 s8 s8 |
    %65
    s2. s8\sx 2 s8\dx 2 |
    %66
    s4\sx 1 s4 s4 s4_1 |
    %67
    s4 s4\dx 3 s4\dx 1 s8 s8_\markup { \hspace #2 "+" } |
    %68
    s2 s2\sx 2 |
    %69
    s2 s8\sx 2 s8_\markup { \line { \destra "a" \fontsize #-4 \italic "?" } } s8_1 s8-3 |
    %70
    s8\dx 4 s8 s8 s8 s8 s8 s8 s8 |
    %71
    s4\sx 2 s4 s2_\markup \translate #'(-2 . 0) "+" |
    %72
    s4^\markup { \hspace #1 \dito "4?" }_\markup { \destra "p" } s4\dx 2 s4\dx 3 s4_\markup { \destra "p" } |
    %73
    s2_\markup { \destra "p" } s2\sx 3_\markup { \destra "p" } |
    %74
    s4_\markup { \hspace #3 \italic "(linea ↓ con uncino)" } s2. |
    %75
    s4 s4 s4 s8\sx 1 s8\dx 1 |
    %76
    s4. s8\sx 1 s8 s8 s8 s8 |
    %77
    s4\dx 2 s4 s4 s4 |
    %78
    s4\sx 3 s4\sx 2 s2\dx 4 |
    %79
    s1 |
    %80
    s2_\markup \translate #'(-2 . 0) \dito "2?" s2-3-1 |
    %81
    s2 s2-3-2 |
    %82
    s2 s4 \ditaDx s4-3-4 \ditaSuGiu |
    %83
    s2.-3-2_\markup \translate #'(-2 . 0) "— —" s4_\markup \translate #'(-2 . 0) \italic "1 (mi')" |
    %84
    s2\sx 2 s4\dx 4 s4\dx 2 |
    %85
    s1 |
}
