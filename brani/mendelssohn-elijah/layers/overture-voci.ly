\version "2.24.0"

accordiCorrenti = "elijahAccordi"   % layer di accordi usato da \voce qui sotto

elijahNotazione = <<
  \context Voice = "risposta" { \voiceOne \colore #red \voce "elijahRisposta" }
  \context Voice = "soggetto" { \voiceTwo \colore #blue \voce "elijahSoggetto" }
  \context Voice = "basso"    { \voiceFour \colore #darkgreen \voce "elijahBasso" }
  \context Voice = "terza"    { \voiceThree \colore #(rgb-color 0.8 0.45 0) \voce "elijahTerza" }  \context Voice = "interna"  { \voiceTwo \colore #blue \voce "elijahInterna" }
>>

elijahIntavolatura = <<
  \new TabVoice { \voiceOne \voce "elijahRisposta" }
  \new TabVoice { \voiceTwo \voce "elijahSoggetto" }
  \new TabVoice { \voiceFour \voce "elijahBasso" }
  \new TabVoice { \voiceThree \voce "elijahTerza" }  \new TabVoice { \voiceTwo \voce "elijahInterna" }
>>

% Dinamiche per voce. Dalla terza entrata il canto in semicrome resta
% pianissimo, come i violini, mentre il basso esce in mezzoforte.
elijahDinamiche = {
  \partial 8 s8\pp
  s1*9
  s1^\markup { \dynamic pp \italic "il canto, come violini" }
    _\markup { \dynamic mf \italic "il basso" }                % 10: terza entrata
  s1*3
  s1^\markup \italic "(8ª bassa, sempre pp)"                   % 14: quarta entrata
  s1*3
  s1*2
  s1_\markup { \dynamic mf \italic "il soggetto nel basso" }   % 19
  s1
  s1*10
  s1_\markup { \dynamic mf \italic "il soggetto nel basso" }   % 31
  s1*7
  s1*18
  s1*4
  s1^\markup { \dynamic ff }          % 61
  s1*10
  s1^\markup { \italic "sempre" \dynamic ff }   % 72
  s1*5
}

% ---------- Introduzione: recitativo ----------
accordiCorrenti = "elijahRecAccordi"

% Battute 1-2 degli accordi: ##t = doppio pedale di re con una nota in mezzo
% (tre note), ##f = la triade intera sopra il basso. Per cambiare, scrivere
%   elijahRecDoppioPedale = ##f
% nell'edizione, prima di includere brano.ly. Spiegazione in music/recitativo.ly.
#(predefinito 'elijahRecDoppioPedale #t)
elijahRecOttoni =
#(if (eq? #t (ly:parser-lookup 'elijahRecDoppioPedale))
     #{ { \elijahRecOttoniPedale \elijahRecOttoniSeguito } #}
     #{ { \elijahRecOttoniTriadi \elijahRecOttoniSeguito } #})

elijahRecNotazione = <<
  \context Voice = "elia"     { \voiceOne \colore #red \voce "elijahVoce" }
  \context Voice = "recbasso" { \voiceTwo \colore #darkgreen \voce "elijahRecBasso" }  \context Voice = "ottoni"   { \voiceFour \colore #blue \voce "elijahRecOttoni" }
>>

elijahRecIntavolatura = <<
  \new TabVoice { \voiceOne \voce "elijahVoce" }
  \new TabVoice { \voiceTwo \voce "elijahRecBasso" }  \new TabVoice { \voiceFour \voce "elijahRecOttoni" }
>>
