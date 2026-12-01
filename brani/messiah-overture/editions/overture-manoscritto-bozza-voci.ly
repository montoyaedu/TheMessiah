\version "2.24.0"

% Come overture-manoscritto-bozza, con le tre voci colorate (alto rosso, medio blu, basso verde).

\include "../../../impaginazioni/classica.ly"
coloriVoci = ##t
sigle = ##t
\include "../dita/manoscritto.ly"
\include "../brano.ly"

\header {
  title = "Messiah – Overture"
  subtitle = "dal manoscritto di M. Vercesi (bozza: letta e controllata, non ancora suonata)"
  composer = "G. F. Händel"
  tagline = ""
}

\manoscrittoScore
