\version "2.24.0"

% SEGNI COMUNI DELLA CHITARRA CLASSICA, da usare nelle note o nei layer di
% diteggiatura (dita/). Riferimenti: LilyPond Notation Reference, "Fretted
% string instruments" (posizioni e barre', dita della mano destra, numeri di
% corda) e "Fingering instructions" (\glide); LilyPond Snippet Repository,
% "Guitar barre". Vedi docs/segni-chitarra.md.
%
%   \barre #N ^\markup "II"   parentesi quadra verticale accanto all'accordo
%                             (definita in barre.ly); N allunga la parentesi
%   \barreDa "VII" ... \barreA   barre' o posizione con la linea sopra il rigo
%                             fin dove vale: VII ------┐
%   s4-1\glide s4-1           trattino di dito guida tra due note (nativo)
%   \cerchia                  cerchia la nota (o l'accordo) che segue
%   \traParentesi             nota (o accordo) che segue tra parentesi tonde
%   ^\asterisco               l'asterisco del maestro, sopra o sotto il rigo
%   \dito, \destra, \trillo   caratteri dei segni scritti come \markup
%                             (definiti in opzioni.ly)

\include "barre.ly"

barreDa =
#(define-music-function (testo) (markup?)
   #{
     \once \override TextSpanner.bound-details.left.text = \markup { \upright #testo \hspace #0.3 }
     \once \override TextSpanner.bound-details.right.text = \markup { \draw-line #'(0 . -0.8) }
     \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #CENTER
     \once \override TextSpanner.style = #'line
     \once \override TextSpanner.font-shape = #'upright
     \once \override TextSpanner.direction = #UP
     <>\startTextSpan
   #})
barreA = <>\stopTextSpan

cerchia =
#(define-music-function () ()
   #{
     \once \override NoteHead.stencil =
       #(lambda (grob) (circle-stencil (ly:note-head::print grob) 0.12 0.35))
   #})

#(define-markup-command (asterisco layout props) ()
   (interpret-markup layout props (markup #:fontsize 3 #:bold "*")))

% nota (o accordo) tra parentesi tonde, dal layer:  \traParentesi s4
traParentesi =
#(define-music-function () ()
   #{
     \once \override NoteHead.stencil =
       #(lambda (grob) (parenthesize-stencil (ly:note-head::print grob) 0.08 0.35 0.5 0.15))
   #})

% La parentesi di barre' puo' abbracciare piu' voci: basta scrivere \barre nello
% stesso istante in ognuna delle voci da abbracciare (per esempio nell'alto e
% nel basso): le parentesi si uniscono in una sola, dalla nota piu' alta alla
% piu' bassa.
\layout {
  \context {
    \Staff
    \consists Span_arpeggio_engraver
    connectArpeggios = ##t
  }
}
