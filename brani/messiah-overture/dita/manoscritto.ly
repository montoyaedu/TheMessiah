\version "2.24.0"

% DITEGGIATURA E ANNOTAZIONI DEL MANOSCRITTO del maestro M. Vercesi.
% Per ogni voce NOME di music/manoscritto.ly una variabile NOMEDita con lo
% stesso ritmo scritto a spazi: dita (-3), corde (\2), e le parole, i barre' e
% gli altri segni a matita come \markup. Un punto interrogativo = lettura incerta.

msGraveAltoDita = {
    %1
    s4. s8_\markup "2 3" s4. s8 |
    %2
    s4. s16-2 s16 s4.^\markup "4"_\markup { \italic "o" } s8 |
    %3
    s4. s8 s4. s8-4-3^\markup { "*" \italic "(segno ad arco con asta)" } |
    %4
    s4. s8-2-3^\markup { \italic "(segno ad arco con asta, freccia a:)" "BARRE 5 CORDE" } s4._\markup "3" s8^\markup { \italic "4?" } |
    %5
    s4. s8-4 s4. s8_\markup { \italic "a" } |
    %6
    s4.-1-2-1^\markup "[" s8-3 s4. s8 |
    %7
    s4. s8-0 s4. s8-0 |
    %8
    s2-1 s8. s16 s8. s16 |
    %9
    s4. s8-3 s4.^\markup { \italic "TR?" } s16 s16 |
    %10
    s4.^\markup "2" s8 s4.^\markup "1" s8-2 |
    %11
    s4. s8 s4. s8-3^\markup { "[ 2" \italic "o" } |
    %12
    s2 s8. s16 s8._\markup { \italic "1?" } s16^\markup { \italic "(dopo la doppia stanghetta: freccia e ricciolo)" } |
}

msGraveMedioDita = {
    %1
    s4.-1 s8 s4.-1 s8 |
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
    s8. s16 s8._\markup { \italic "1?" } s16 s4 s4 |
    %9
    s1 |
    %10
    s1 |
    %11
    s4 s4-2 s2 |
    %12
    s1 |
}

msGraveBassoDita = {
    %1
    s1 |
    %2
    s4. s8-3-1 s4.-2 s8 |
    %3
    s4. s8 s4. s8-1 |
    %4
    s4. s8 s4.-1 s8 |
    %5
    s2_\markup "BARRE' A CERNIERA" s4-3 s4 |
    %6
    s2_\markup { \italic "a" } s4. s8 |
    %7
    s2 s4 s4-1 |
    %8
    s4.-4 s8 s4 s4_\markup { \italic "1?" } |
    %9
    s4 s4 s4. s16-2_\markup { \italic "p" } s16_\markup { \italic "p" } |
    %10
    s4._\markup { \italic "p" } s8_\markup "STOP AL POLLICE" s4._\markup { \italic "1?" } s8-3 |
    %11
    s4.-3 s8 s4.-3_\markup "*" s8-4 |
    %12
    s4._\markup { \italic "p?" } s8_\markup { \italic "p" } s4_\markup { \italic "o? p a?" } s4-1_\markup { \italic "p" } |
}

msAllegroAltoDita = {
    %1
    s4 s4^\markup "TILMANN HOPSTOCK, DAVID RUSSELL" s4 s8 s8 |
    %2
    s4 s4 s4 s4^\markup "TR" |
    %3
    s1 |
    %4
    s8 s8 s8 s8 s8-3 s8-4 s8-1 s8-3 |
    %5
    s1 |
    %6
    s1 |
    %7
    s1 |
    %8
    s4 s4 s4 s4-2 |
    %9
    s8 s8-0 s8 s8 s2 |
    %10
    s1 |
    %11
    s4. s8 s8 s8 s8-3 s8-1^\markup { "4" \italic "(con freccia in giù; sopra: i)" } |
    %12
    s4^\markup { \italic "(accordo in cerchio tratteggiato)" } s4 s4 s4 |
    %13
    s1 |
    %14
    s8-1 s8 s8-0^\markup "IV POS" s8-4 s8-1 s8 s8-4 s8 |
    %15
    s4-0 s8-1 s8-3 s2-3 |
    %16
    s8^\markup { \italic "4?" } s8-4 s8-0 s8-4 s8_\markup { \italic "1?" } s8_\markup { \italic "2?" } s8-4 s8 |
    %17
    s4 s4-2 s2^\markup { \italic "(nota cerchiata)" } |
    %18
    s2 s2-2 |
    %19
    s4-3-4^\markup { \italic "(re'' cerchiato)" } s4^\markup { \italic "(nota cerchiata)" } s4 s8-4 s8-1 |
    %20
    s4 s4-2^\markup { \italic "(nota cerchiata)" } s4^\markup { \italic "(nota cerchiata)" } s4^\markup { \italic "(nota cerchiata)" } |
    %21
    s4 s4 s4_\markup { \italic "2?" } s8-4 s8 |
    %22
    s4-4 s4 s2 |
    %23
    s4-2^\markup "II" s4-3-2^\markup "*" s4-2 s8-1 s8-3 |
    %24
    s4-3 s4 s4-3 s4-4 |
    %25
    s4 s4 s2-1 |
    %26
    s8 s8-1^\markup "[" s8 s8-0 s8 s8 s8 s8 |
    %27
    s8 s8 s8 s8 s8 s8 s8 s8-3 |
    %28
    s8 s8 s8-3 s8 s8 s8 s8-2 s8 |
    %29
    s8-1 s8-4 s8 s8 s8-3 s8-4 s8-1 s8 |
    %30
    s8 s8 s8^\markup { \italic "3?" } s8 s8_\markup { \italic "p 3?" } s8-4 s8-4 s8-4 |
    %31
    s8-3 s8-4 s8-1 s8 s8 s8 s8 s8 |
    %32
    s4-4^\markup "[" s8-4 s8 s8-4 s8-1 s8-3 s8-0 |
    %33
    s4 s8 s8 s8 s8 s8-2 s8 |
    %34
    s4-3 s4 s4 s8 s8 |
    %35
    s4 s4-2 s4 s8-1 s8 |
    %36
    s1 |
    %37
    s4-4 s4-4 s4_\markup { \italic "1?" } s8-4 s8-1^\markup "[" |
    %38
    s4-4 s4 s2 |
    %39
    s1 |
    %40
    s4. s8-3 s8 s8^\markup "[" s8-3 s8-4 |
    %41
    s4-2 s4-4 s4 s4 |
    %42
    s1 |
    %43
    s8^\markup "[" s8 s8 s8-1 s8 s8-4 s8 s8 |
    %44
    s1 |
    %45
    s8-4 s8 s8-1 s8-4 s8 s8 s8 s8 |
    %46
    s8^\markup { \italic "P?" } s8 s8-3 s8-4 s2 |
    %47
    s2 s2-4 |
    %48
    s8-4 s8-0 s8-4 s8 s8 s8 s8^\markup { \italic "(nota cerchiata)" } s8 |
    %49
    s8^\markup { \italic "3 o ?" } s8^\markup { \italic "(nota cerchiata)" } s8 s8 s8 s8 s8 s8 |
    %50
    s1 |
    %51
    s1 |
    %52
    s8 s8 s8 s8 s8 s8 s8^\markup { \italic "1 0 2 ?" } s8 |
    %53
    s8-1 s8-0 s8-4 s8 s8-1 s8 s8-3 s8 |
    %54
    s8 s8 s8-3 s8 s8-1 s8 s8-1^\markup { \italic "6?" } s8 |
    %55
    s8^\markup "[" s8 s8-4 s8-4 s8-3 s8-4 s8-1_\markup { \italic "(3 cerchiato, cancellato)" } s8 |
    %56
    s8^\markup "[" s8 s8 s8 s8 s8 s8-4 s8-4 |
    %57
    s4-4 s4 s4 s8 s8 |
    %58
    s8^\markup "[ VII" s8 s2-2 s8 s8_\markup { \italic "o?" } |
    %59
    s4^\markup "[ II" s4 s4 s8 s8 |
    %60
    s8 s8 s4 s4 s8-1 s8-4 |
    %61
    s8 s8 s4 s4_\markup { \italic "o?" } s8 s8 |
    %62
    s4 s4^\markup "[" s4^\markup { \italic "3?" } s8 s8-3 |
    %63
    s4 s4 s2-4 |
    %64
    s1 |
    %65
    s4-2 s8 s8 s4^\markup "[" s8-3 s8-3 |
    %66
    s4 s4_\markup { \italic "3?" } s4-4 s8-4 s8-2 |
    %67
    s4^\markup { \italic "4?" } s4-1 s2-3-4-2 |
    %68
    s4 s2-4 s4-4 |
    %69
    s4^\markup "[" s4 s4-4 s4 |
    %70
    s2 s2-4^\markup "[" |
    %71
    s4^\markup { \italic "a" } s4 s2 |
    %72
    s8_\markup { \italic "3?" } s8 s8 s8_\markup { \italic "4?" } s2 |
    %73
    s8 s8_\markup { \italic "a" } s8 s8_\markup { \italic "a" } s8-2 s8^\markup { \italic "[ (matita)" } s8 s8 |
    %74
    s1 |
    %75
    s4-3 s4 s4-3 s4-3 |
    %76
    s4 s8 s8-2 s2-4 |
    %77
    s8 s8-4 s8-1 s8-2 s8^\markup "[" s8 s8-4 s8^\markup { \italic "1?" } |
    %78
    s2 s8 s8 s8-3^\markup { \italic "(segno)" } s8 |
    %79
    s1 |
    %80
    s8 s8_\markup "4" s8_\markup "4" s8_\markup "4" s8-4 s8 s8 s8 |
    %81
    s8 s8 s8 s8 s8-1 s8 s8-1 s8-2 |
    %82
    s2-2 s4 s4-2-0 |
    %83
    s4. s16^\markup { \italic "4?" } s16-1 s4 s4^\markup { \italic "2?" } |
    %84
    s4. s8-1 s4.\4-1 s8-4 |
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
    s1 |
    %6
    s1 |
    %7
    s1 |
    %8
    s8 s8 s8 s8 s8-2 s8 s8-1 s8-3 |
    %9
    s1 |
    %10
    s4 s4 s4 s4-2_\markup { \italic "(nota cerchiata)" "—" } |
    %11
    s4-2_\markup { "—" \italic "(mi' cerchiato)" } s8_\markup { \italic "(mi' cerchiato)" } s8 s8 s8 s4 |
    %12
    s4 s8-2_\markup { \italic "(nota cerchiata)" } s8 s4-3 s4 |
    %13
    s4-1 s4 s8 s8 s8-3 s8-0 |
    %14
    s1 |
    %15
    s2 s8 s8-0 s8_\markup { \italic "1?" } s8 |
    %16
    s2 s2-3 |
    %17
    s4 s8-3 s8-1 s8 s8 s8 s8 |
    %18
    s8 s8 s8-4 s8 s4-1 s4-3 |
    %19
    s4 s4-4 s2 |
    %20
    s4 s4 s4 s8 s8-3 |
    %21
    s4-1-0 s4-3-1_\markup { \italic "p" } s2 |
    %22
    s1 |
    %23
    s1 |
    %24
    s4 s4 s4-1 s8-3 s8-2 |
    %25
    s1 |
    %26
    s4_\markup { \italic "4? 2" } s4 s4 s4_\markup { \italic "4?" } |
    %27
    s1 |
    %28
    s2^\markup "[" s2 |
    %29
    s4-1 s4-0_\markup { \italic "p" } s2-2 |
    %30
    s4 s4-1 s8 s8-1 s8-3 s8-1 |
    %31
    s2-1 s4-1_\markup { \italic "p" } s4 |
    %32
    s4-3 s8-1 s8 s8-3 s8-2 s8-2 s8_\markup { \italic "1?" } |
    %33
    s1 |
    %34
    s1 |
    %35
    s1 |
    %36
    s2-2 s4 s8 s8 |
    %37
    s1 |
    %38
    s4-2-1 s4 s4 s8 s8 |
    %39
    s4 s4^\markup { \italic "[ ?" } s4 s4 |
    %40
    s4 s4 s8 s8 s8-0 s8-1 |
    %41
    s4-1-3 s4 s4-2-1 s4^\markup "["^\markup { \italic "3?" } |
    %42
    s8 s8 s8 s8 s8 s8 s8-4 s8 |
    %43
    s1 |
    %44
    s8 s8-4 s8-1 s8-3 s8 s8 s8 s8 |
    %45
    s2-3 s2 |
    %46
    s2 s8 s8-3 s8-2^\markup { \italic "(segno cerchiato)" } s8-3 |
    %47
    s2.-1 s4 |
    %48
    s2_\markup { \italic "3?" } s4 s4 |
    %49
    s1 |
    %50
    s1 |
    %51
    s1 |
    %52
    s4 s4 s4 s4^\markup { \italic "1?" } |
    %53
    s1 |
    %54
    s4-2 s4-1 s4 s4-3 |
    %55
    s4 s4-3 s4-1 s4 |
    %56
    s8 s8_\markup { \italic "3?" } s8 s8 s8 s8 s8 s8-3 |
    %57
    s1 |
    %58
    s1 |
    %59
    s1 |
    %60
    s4-2 s4 s4 s4 |
    %61
    s2 s2-2 |
    %62
    s2^\markup { \italic "3/ ?" } s2 |
    %63
    s4 s4 s4-2^\markup { \italic "0?" } s8-1 s8 |
    %64
    s1 |
    %65
    s4-1 s4 s2 |
    %66
    s4^\markup { \italic "3/ ?" }_\markup { \italic "(testa cerchiata)" } s4 s2-1 |
    %67
    s1 |
    %68
    s2-1 s2-3 |
    %69
    s2-2 s8 s8 s8-2 s8 |
    %70
    s4-1 s4 s4 s4-2-3 |
    %71
    s8^\markup { \italic "m" } s8-3 s8^\markup { \italic "m a?" } s8 s8 s8 s8 s8-1 |
    %72
    s2 s8 s8^\markup { \italic "4?" } s8 s8 |
    %73
    s1 |
    %74
    s1 |
    %75
    s4 s4 s4 s4-2-4 |
    %76
    s4 s4 s2-3 |
    %77
    s4-0 s4-0 s4 s4-2 |
    %78
    s8^\markup { \italic "1?" } s8 s8 s8 s2-2 |
    %79
    s1 |
    %80
    s1 |
    %81
    s2. s4-4 |
    %82
    s1 |
    %83
    s1 |
    %84
    s2^\markup { \italic "-1" } s2-3 |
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
    s4 s4 s4-2 s8-2 s8 |
    %10
    s1 |
    %11
    s4-1 s4 s2 |
    %12
    s8 s8 s8-3 s8 s8-2 s8-1 s8 s8 |
    %13
    s4-2 s4_\markup { \italic "p" } s2 |
    %14
    s2 s2_\markup { \italic "3?" } |
    %15
    s1 |
    %16
    s1 |
    %17
    s1 |
    %18
    s8 s8 s8-1 s8-3 s8 s8 s8-4 s8 |
    %19
    s4-1 s4-1 s2 |
    %20
    s4 s4 s4 s8 s8-4 |
    %21
    s2 s2_\markup { \italic "o?" } |
    %22
    s4 s4 s4-3 s8 s8 |
    %23
    s1 |
    %24
    s4 s4-2_\markup { \italic "4?" } s4-0 s8 s8 |
    %25
    s4.-3 s8-4 s8-2 s8 s8-3 s8-1 |
    %26
    s4-1 s4 s4_\markup { \italic "p 3?" } s4 |
    %27
    s4 s2_\markup { \italic "(p)" } s4 |
    %28
    s2-2 s2-3 |
    %29
    s2-0 s2-1 |
    %30
    s2 s4 s4-2 |
    %31
    s2-2 s4 s4 |
    %32
    s2-1 s2 |
    %33
    s4-2 s8 s8 s8 s8 s8-1 s8 |
    %34
    s1-4 |
    %35
    s1 |
    %36
    s2-3 s2 |
    %37
    s1 |
    %38
    s4 s4-3 s4 s8 s8 |
    %39
    s1 |
    %40
    s4 s4-2 s2-2 |
    %41
    s8 s8 s8-1 s8-2 s8-0 s8 s8-2 s8-0 |
    %42
    s1 |
    %43
    s4_\markup { \italic "-1?" } s4 s4-2 s4 |
    %44
    s4-1 s4-4 s4-2 s8-2 s8 |
    %45
    s4-2 s4 s4 s4_\markup { \italic "-1?" } |
    %46
    s4 s4-2 s4-1 s8-1 s8-0 |
    %47
    s8 s8 s8 s8 s8-1 s8-2 s8 s8-1 |
    %48
    s4-2 s4 s4 s4 |
    %49
    s4-2 s4 s4 s4 |
    %50
    s1 |
    %51
    s1 |
    %52
    s1 |
    %53
    s2-3 s2-2 |
    %54
    s4 s4-2 s4-2 s4-2 |
    %55
    s2 s2-2 |
    %56
    s4-4 s4 s4-2 s8-2 s8 |
    %57
    s4-2 s4 s4 s4 |
    %58
    s1 |
    %59
    s1 |
    %60
    s4 s4 s4 s4_\markup { \italic "3?" } |
    %61
    s4 s4 s4-4 s8 s8 |
    %62
    s1 |
    %63
    s4 s4 s4-3 s8 s8 |
    %64
    s2_\markup { \italic "(segno a V)" } s4 s8 s8 |
    %65
    s2. s8-2 s8-2 |
    %66
    s4-1 s4 s4 s4-1 |
    %67
    s4 s4-3 s4-1 s8 s8 |
    %68
    s2 s2-2 |
    %69
    s2_\markup { \italic "3 m p ?" } s8-2 s8_\markup { \italic "a ?" } s8-1 s8-3 |
    %70
    s8-4 s8 s8 s8 s8 s8 s8 s8 |
    %71
    s4-2 s4 s2_\markup "+" |
    %72
    s4^\markup { \italic "4?" }_\markup { \italic "p" } s4-2 s4-3 s4_\markup { \italic "p" } |
    %73
    s2_\markup { \italic "p" } s2-3_\markup { \italic "p" } |
    %74
    s4_\markup { \italic "(linea con uncino verso il basso)" } s2. |
    %75
    s4 s4 s4 s8-1 s8-1 |
    %76
    s4. s8-1 s8 s8 s8 s8 |
    %77
    s4-2 s4 s4 s4 |
    %78
    s4-3 s4-2 s2-4 |
    %79
    s1 |
    %80
    s2_\markup { \italic "2?" } s2-3-1 |
    %81
    s2 s2-3-2 |
    %82
    s2 s4 s4-3-4 |
    %83
    s2.-3-2 s4_\markup { \italic "1 (mi')" } |
    %84
    s2-2 s4-4 s4-2 |
    %85
    s1 |
}
