\version "2.24.0"

% Il manoscritto sul rigo: le tre voci di music/manoscritto.ly, portate dalle
% altezze scritte ai suoni reali (un'ottava sotto), come il resto del brano.

msGraveAltoR    = \transpose do' do \msGraveAlto
msGraveMedioR   = \transpose do' do \msGraveMedio
msGraveBassoR   = \transpose do' do \msGraveBasso
msAllegroAltoR  = \transpose do' do \msAllegroAlto
msAllegroMedioR = \transpose do' do \msAllegroMedio
msAllegroBassoR = \transpose do' do \msAllegroBasso

msGraveNotazione = <<
  \context Voice = "alto"  { \voiceOne   \colore #red \voce "msGraveAltoR" }
  \context Voice = "medio" { \voiceThree \colore #blue \voce "msGraveMedioR" }
  \context Voice = "basso" { \voiceTwo   \colore #darkgreen \voce "msGraveBassoR" }
>>

msAllegroNotazione = <<
  \context Voice = "alto"  { \voiceOne   \colore #red \voce "msAllegroAltoR" }
  \context Voice = "medio" { \voiceThree \colore #blue \voce "msAllegroMedioR" }
  \context Voice = "basso" { \voiceTwo   \colore #darkgreen \voce "msAllegroBassoR" }
>>
