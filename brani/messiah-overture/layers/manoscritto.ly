\version "2.24.0"

% Il manoscritto sul rigo: le tre voci di music/manoscritto.ly con il loro
% layer di diteggiatura (dita/manoscritto.ly, se l'edizione lo include),
% portate dalle altezze scritte ai suoni reali (un'ottava sotto), come il
% resto del brano.

msGraveNotazione = \transpose do' do <<
  \context Voice = "alto"  { \voiceOne   \colore #red \voce "msGraveAlto" }
  \context Voice = "medio" { \voiceThree \colore #blue \voce "msGraveMedio" }
  \context Voice = "basso" { \voiceTwo   \colore #darkgreen \voce "msGraveBasso" }
>>

msAllegroNotazione = \transpose do' do <<
  \context Voice = "alto"  { \voiceOne   \colore #red \voce "msAllegroAlto" }
  \context Voice = "medio" { \voiceThree \colore #blue \voce "msAllegroMedio" }
  \context Voice = "basso" { \voiceTwo   \colore #darkgreen \voce "msAllegroBasso" }
>>
