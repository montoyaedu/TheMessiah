\version "2.24.0"

% Opzioni che un'edizione puo' impostare PRIMA di includere il file brano.ly del brano.
% Valori predefiniti (edizione "classica"):
%   intavolatura     = ##f   solo notazione; ##t aggiunge il rigo di tablatura
%   coloriVoci       = ##f   teste di nota nere; ##t una voce per colore
%   cordeVociSotto   = ##t   numeri di corda delle voci inferiori sotto il rigo
%   sigle            = ##f   ##t: sigle degli accordi (Em, B7/D#) sopra il rigo
%   sigleItaliane    = ##f   ##t: sigle con Do Re Mi invece di C D E
%   coloriAccordo    = ##f   ##t: fondamentale, terza, quinta e settima colorate
%   provenienza      = ##f   ##t: colora le note che vengono dalle edizioni
%                            di riferimento e non dalla trascrizione
%   gradi            = ##f   ##t: riga con l'armonia in numeri romani
%   funzioni         = ##f   ##t: riga con l'armonia funzionale
%   trasporto        = (niente)   una nota, es.  trasporto = la :
%                            trasporta tutto da mi a quella tonalita';
%                            le diteggiature non vengono applicate
%   sezioniACapo     = ##f   ##t: ogni sezione comincia su un rigo nuovo
%                            (di solito lo decide l'impaginazione)
%   allegroBreaks    = { }   interruzioni automatiche
%   allegroRitocchi  = { }   nessun ritocco manuale
%   overtureBreaks   = { }
#(define (predefinito nome valore)
   (if (null? (ly:parser-lookup nome))
       (ly:parser-define! nome valore)))
#(predefinito 'intavolatura #f)
#(predefinito 'coloriVoci #f)
#(predefinito 'cordeVociSotto #t)
#(predefinito 'sezioniACapo #f)
#(predefinito 'gradi #f)
#(predefinito 'sigle #f)
#(predefinito 'coloriAccordo #f)
#(predefinito 'provenienza #f)
#(predefinito 'funzioni #f)
#(for-each (lambda (nome) (predefinito nome #{ { } #}))
           '(allegroBreaks allegroRitocchi overtureBreaks))

% \colore #red -> colora le teste di nota, solo se coloriVoci = ##t.
colore =
#(define-music-function (c) (color?)
   (if (eq? #t (ly:parser-lookup 'coloriVoci))
       #{ \override NoteHead.color = #c #}
       #{ #}))

% \cordeSotto \voce -> mette i numeri di corda sotto il rigo (come scrivere
% _\3 su ogni nota), solo se cordeVociSotto = ##t.
cordeSotto =
#(define-music-function (m) (ly:music?)
   (if (eq? #t (ly:parser-lookup 'cordeVociSotto))
       (music-map
        (lambda (x)
          (if (music-is-of-type? x 'string-number-event)
              (set! (ly:music-property x 'direction) DOWN))
          x)
        (ly:music-deep-copy m))
       m))

% \aCapo -> \break, solo se sezioniACapo = ##t.
aCapo =
#(define-music-function () ()
   (if (eq? #t (ly:parser-lookup 'sezioniACapo)) #{ \break #} #{ #}))

% \seOpzione #'gradi musica -> la musica solo se quell'opzione e' ##t.
seOpzione =
#(define-music-function (nome m) (symbol? ly:music?)
   (if (eq? #t (ly:parser-lookup nome)) m #{ #}))

% \armonia \lyricmode { "V^6_5/iv"2 ... } -> compone ogni sigla:
% base, cifre sopra (^) e sotto (_), e "/grado" per le dominanti secondarie.
#(define (sigla-armonia str)
   (let* ((barra (string-index str #\/))
          (di (if barra (substring str barra) ""))
          (corpo0 (if barra (substring str 0 barra) str))
          (chiusa (string-suffix? ")" corpo0))
          (coda (if chiusa ")" ""))
          (corpo (if chiusa (substring corpo0 0 (1- (string-length corpo0))) corpo0))
          (i-su (string-index corpo #\^))
          (i-giu (string-index corpo #\_))
          (fine-base (or i-su i-giu (string-length corpo)))
          (base (substring corpo 0 fine-base))
          (su (if i-su (substring corpo (1+ i-su) (or i-giu (string-length corpo))) ""))
          (giu (if i-giu (substring corpo (1+ i-giu)) "")))
     (make-concat-markup
      (list base
            (make-hspace-markup 0.1)
            (make-combine-markup
             (make-raise-markup 0.9 (make-fontsize-markup -3 su))
             (make-lower-markup 0.5 (make-fontsize-markup -3 giu)))
            coda di))))

armonia =
#(define-music-function (m) (ly:music?)
   (music-map
    (lambda (x)
      (if (and (music-is-of-type? x 'lyric-event)
               (string? (ly:music-property x 'text)))
          (set! (ly:music-property x 'text)
                (sigla-armonia (ly:music-property x 'text))))
      x)
    m))

% \seIntavolatura musica -> la musica solo se intavolatura = ##t.
seIntavolatura =
#(define-music-function (m) (ly:music?)
   (if (eq? #t (ly:parser-lookup 'intavolatura)) m #{ #}))

% ---------------------------------------------------------------------
% \voce "violinoA" -> le note di violinoA piu', se esiste, il layer
% violinoADita (vedi dita/). I segni scritti sugli spazi del layer
% (dita, corde) passano alla nota che inizia nello stesso istante; il
% resto del layer (barre', \override) viene suonato in parallelo nella
% stessa voce. Un segno che non trova una nota produce un avviso.
#(define (foglie m grazia)
   ;; eventi ritmici in ordine di scrittura: lista di (musica . grazia?)
   (cond
    ((music-is-of-type? m 'event-chord) (list (cons m grazia)))
    ((eq? (ly:music-property m 'name) 'GraceMusic)
     (foglie (ly:music-property m 'element) #t))
    ((ly:duration? (ly:music-property m 'duration)) (list (cons m grazia)))
    (else
     ;; contenitori: prima 'element (es. il corpo di un ritornello),
     ;; poi 'elements (es. prima e seconda volta)
     (append
      (if (ly:music? (ly:music-property m 'element))
          (foglie (ly:music-property m 'element) grazia)
          '())
      (append-map (lambda (e) (foglie e grazia))
                  (ly:music-property m 'elements))))))

#(define (con-istanti m)
   ;; lista di (chiave . musica); chiave = (istante numero-di-abbellimento)
   (let ((pos 0) (g 0) (out '()))
     (for-each
      (lambda (f)
        (let* ((ev (car f))
               (len (ly:moment-main (ly:music-length ev))))
          (cond
           ((cdr f) (set! out (cons (cons (list pos g) ev) out)) (set! g (1+ g)))
           ((> len 0) (set! out (cons (cons (list pos #f) ev) out))
                      (set! pos (+ pos len)) (set! g 0)))))
      (foglie m #f))
     (reverse out)))

#(define (segni ev)
   (if (music-is-of-type? ev 'event-chord)
       (filter (lambda (e) (not (music-is-of-type? e 'rhythmic-event)))
               (ly:music-property ev 'elements))
       (ly:music-property ev 'articulations)))

#(define (togli-segni! ev)
   (if (music-is-of-type? ev 'event-chord)
       (set! (ly:music-property ev 'elements)
             (filter (lambda (e) (music-is-of-type? e 'rhythmic-event))
                     (ly:music-property ev 'elements)))
       (set! (ly:music-property ev 'articulations) '())))

% ---------------------------------------------------------------------
% Caratteri per i segni di diteggiatura scritti come \markup (letture
% incerte, segni tra i righi), perche' abbiano lo stesso aspetto di quelli
% standard di LilyPond:
%   \dito "3"  \dito "3?"   cifra nel carattere delle diteggiature; il "?"
%                           (lettura incerta) piccolo accanto
%   \destra "p"             lettera della mano destra (p i m a)
%   \trillo ""  \trillo "?" il segno di trillo
#(define-markup-command (dito layout props s) (string?)
   (let* ((incerto (and (> (string-length s) 0)
                        (char=? (string-ref s (1- (string-length s))) #\?)))
          (cifra (if incerto (substring s 0 (1- (string-length s))) s)))
     (interpret-markup layout props
       (if incerto
           (markup #:finger cifra #:hspace 0.1 #:fontsize -4 #:italic "?")
           (markup #:finger cifra)))))
#(define-markup-command (destra layout props s) (string?)
   (interpret-markup layout props (markup #:fontsize -2 #:italic s)))
#(define-markup-command (trillo layout props s) (string?)
   (interpret-markup layout props
     (if (string=? s "")
         (markup #:musicglyph "scripts.trill")
         (markup #:musicglyph "scripts.trill" #:hspace 0.2 #:fontsize -4 #:italic s))))

% ---------------------------------------------------------------------
% Note di voci diverse che cadono nello stesso istante: LilyPond le sposta
% di lato anche quando non serve (per esempio due voci con il gambo dalla
% stessa parte). Questo incisore le rimette sulla stessa verticale, come si
% scrive a mano, TRANNE quando due teste di voci diverse sono sullo stesso
% posto o su posti vicini (rigo-spazio): li' lo spostamento serve e resta.
% E' attivo su ogni rigo; per toglierlo:  \remove #allinea-colonne
% Per spostare A MANO una nota di lato in un punto solo (per esempio una croma
% la cui codetta finisce dentro la testa di un'altra voce), prima della nota:
%   \spostaNota #2.0
% (in larghezze di testa, positivo = a destra). Lo spostamento scritto con
% force-hshift senza questo comando continua a essere tolto come prima.
#(set-object-property! 'spostata-a-mano 'backend-type? boolean?)
#(set-object-property! 'spostata-a-mano 'backend-doc "colonna spostata a mano: allinea-colonne non la tocca")
spostaNota =
#(define-music-function (quanto) (number?)
   #{ \once \override NoteColumn.force-hshift = #quanto
      \once \override NoteColumn.spostata-a-mano = ##t #})

#(define (allinea-colonne context)
   (let ((colonne '()))
     (make-engraver
      (acknowledgers
       ((note-column-interface engraver grob source)
        (set! colonne (cons grob colonne))))
      ((stop-translation-timestep engraver)
       (let* ((posti
               (filter pair?
                       (map (lambda (nc)
                              (let ((teste (ly:grob-object nc 'note-heads)))
                                (if (ly:grob-array? teste)
                                    (cons nc (map (lambda (h) (ly:grob-property h 'staff-position 0))
                                                  (ly:grob-array->list teste)))
                                    #f)))
                            colonne)))
              (urto #f))
         (let ciclo ((ps posti))
           (if (pair? ps)
               (begin
                 (for-each
                  (lambda (altra)
                    (for-each
                     (lambda (a)
                       (for-each (lambda (b) (if (<= (abs (- a b)) 1) (set! urto #t)))
                                 (cdr altra)))
                     (cdar ps)))
                  (cdr ps))
                 (ciclo (cdr ps)))))
         (if (and (> (length posti) 1) (not urto))
             (for-each (lambda (p)
                         (if (not (eq? #t (ly:grob-property (car p) 'spostata-a-mano #f)))
                             (ly:grob-set-property! (car p) 'force-hshift 0)))
                       posti))
         (set! colonne '()))))))

\layout {
  \context {
    \Staff
    \consists #allinea-colonne
  }
}

% ---------------------------------------------------------------------
% Aria attorno ai segni di diteggiatura: dita, corde, lettere della mano
% destra e scritte stanno un po' piu' lontani dalle note di quanto faccia
% LilyPond da solo, perche' a matita li si scrive larghi e cosi' si leggono
% meglio mentre si suona.
\layout {
  \context {
    \Score
    \override Fingering.padding = #0.85
    \override Fingering.staff-padding = #0.9
    \override StringNumber.padding = #0.9
    \override StrokeFinger.padding = #0.9
    \override TextScript.padding = #0.9
    \override TextScript.staff-padding = #1.2
    \override Script.padding = #0.6
  }
}

% ---------------------------------------------------------------------
% Aria attorno a pause e travature. Con piu' voci sullo stesso rigo LilyPond
% lascia le pause a ridosso di note, gambi e travature delle altre voci, e le
% travature vicine alle teste: si legge male. Qui:
%  1. la travatura tiene un po' piu' distanza dalle note delle altre voci
%     (Beam.details.collision-padding);
%  2. ogni pausa (anche quella di battuta intera) che cade troppo vicino a una
%     testa, un'alterazione, un punto, un gambo, una codetta o una travatura di
%     un'ALTRA voce viene spostata di spazi interi dalla parte della propria
%     voce (in su le voci con i gambi in su, in giu' le altre) finche' ha aria
%     tutt'intorno; al massimo di aria-pause-salto spazi, altrimenti resta
%     dov'e'. "Troppo vicino" vuol dire, in spazi di rigo: una testa,
%     un'alterazione o un punto proprio sopra o sotto la pausa (entro
%     aria-pause-x in orizzontale; aria-pausa-intera-x per la pausa di battuta
%     intera, che sta in mezzo alla battuta) a meno di aria-pause-y in
%     verticale; oppure un gambo, una codetta o una travatura a meno di
%     aria-pause-gambi-x e aria-pause-gambi-y. I margini sono stretti apposta,
%     dopo tre giri di controllo di lettori indipendenti: con margini piu'
%     larghi (1.2 in orizzontale, 0.9 anche dai gambi) si spostavano pause che
%     non davano fastidio - quelle accanto all'alterazione della nota vicina,
%     quelle gia' fuori dal rigo sotto una travatura - e finivano lontane
%     dalla loro voce o sfalsate rispetto alla pausa gemella;
%  3. le pause che Merge_rests_engraver fonde in una sola (piu' voci che
%     tacciono insieme) restano al centro del rigo anche quando li' c'e' una
%     nota di un'altra voce: la pausa fusa si sposta tutta insieme, prima in
%     giu' e poi in su, verso il primo posto libero. Una pausa stampata proprio
%     SOPRA un altro segno puo' allontanarsi fino a aria-pause-salto-urto spazi.
% Non si toccano: le pause a cui e' stata data un'altezza a mano (re'4\rest),
% le pause di piu' battute, e le pause rispetto alle note della PROPRIA voce
% (a quelle pensa gia' LilyPond).
% Limite noto: lo spostamento avviene dopo che LilyPond ha diviso la musica in
% righi e pagine; se molte pause escono dal rigo una pagina puo' risultare
% piu' piena del previsto ("compressing over-full page" in compilazione).
% Per cambiare le distanze, dopo aver incluso questo file:
%   #(set! aria-pause-y 0.6)
% Per tornare alle pause di LilyPond:  \remove #segna-voci  nel rigo.
% Per contare gli urti rimasti:  python3 strumenti/conta_urti.py
% Valori provati e scartati (dicembre 2026): togliere l'accorciamento dei
% gambi "forzati" (stem-shorten, beamed-stem-shorten a zero) allunga i sistemi
% e costa una pagina alla Moldava; collision-padding della travatura a 0.9
% spinge sotto il rigo le travature interne del concerto di Vivaldi; i gambi
% con travatura piu' lunghi (Stem.details.beamed-lengths 3.6 3.9 4.2) tolgono
% pochi urti in piu' e ne creano altri (travature su tagli addizionali e su
% legature); RestCollision.minimum-distance piu' grande allontana ancora pause
% che erano gia' fuori dal rigo.
% Per la travatura sono state confrontate con "make urti" le distanze 0.35
% (quella di LilyPond), 0.42, 0.46 e 0.5: 0.5 dimezza le travature a meno di
% mezzo spazio da una testa di un'altra voce, ma nel concerto di Vivaldi
% avvicina le travature della voce interna a quelle del basso.
#(define aria-pause-x 0.3)
#(define aria-pausa-intera-x 2.0)
#(define aria-pause-y 0.9)
#(define aria-pause-gambi-x 0.5)
#(define aria-pause-gambi-y 0.5)
#(define aria-pause-salto 4)
#(define aria-pause-salto-urto 6)

#(define voce-di (make-weak-key-hash-table))
#(define memo-colonne (make-weak-key-hash-table))

#(define (segna-voci context)
   ;; ricorda da quale voce viene ogni colonna di note e ogni pausa
   (make-engraver
    (acknowledgers
     ((note-column-interface engraver grob source)
      (hashq-set! voce-di grob (ly:translator-context source)))
     ((rest-interface engraver grob source)
      (hashq-set! voce-di grob (ly:translator-context source))))))

#(define (rigo-di g)
   (let ciclo ((p g))
     (cond ((not (ly:grob? p)) #f)
           ((grob::has-interface p 'hara-kiri-group-spanner-interface) p)
           (else (ciclo (ly:grob-parent p Y))))))

#(define (intervallo-buono? i)
   (and (pair? i) (number? (car i)) (number? (cdr i))
        (not (inf? (car i))) (not (inf? (cdr i)))
        (not (nan? (car i))) (not (nan? (cdr i)))
        (<= (car i) (cdr i))))

#(define (colonne-del-sistema sistema)
   (or (hashq-ref memo-colonne sistema #f)
       (let* ((cols (ly:grob-object sistema 'columns))
              (ris (if (ly:grob-array? cols)
                       (append-map
                        (lambda (pc)
                          (let ((el (ly:grob-object pc 'elements)))
                            (if (ly:grob-array? el)
                                (filter (lambda (g) (grob::has-interface g 'note-column-interface))
                                        (ly:grob-array->list el))
                                '())))
                        (ly:grob-array->list cols))
                       '())))
         (hashq-set! memo-colonne sistema ris)
         ris)))

#(define (altezze-travatura trave sistema rigo xa xb)
   ;; quanto spazio verticale occupa la travatura fra le ascisse xa e xb
   (let ((ex (ly:grob-extent trave sistema X))
         (ey (ly:grob-extent trave rigo Y))
         (pos (ly:grob-property trave 'positions)))
     (if (and (intervallo-buono? ex) (intervallo-buono? ey)
              (< (car ex) xb) (> (cdr ex) xa))
         (let* ((largo (max 0.001 (- (cdr ex) (car ex))))
                (alto (- (cdr ey) (car ey)))
                (pend (if (and (pair? pos) (number? (car pos)) (number? (cdr pos)))
                          (- (cdr pos) (car pos)) 0))
                (sale (min alto (abs (* pend (ly:staff-symbol-staff-space trave)))))
                (spess (- alto sale))
                (t0 (max 0 (min 1 (/ (- xa (car ex)) largo))))
                (t1 (max 0 (min 1 (/ (- xb (car ex)) largo))))
                (u0 (if (>= pend 0) t0 (- 1 t1)))
                (u1 (if (>= pend 0) t1 (- 1 t0))))
           (list (cons (+ (car ey) (* sale u0))
                       (+ (car ey) (* sale u1) spess))))
         '())))

#(define* (altezze-colonna nc sistema rigo xa xb #:optional (quali 'tutto))
   ;; intervalli verticali (rispetto al rigo) delle parti della colonna di
   ;; note che stanno, in orizzontale, fra xa e xb. quali: 'teste (teste,
   ;; alterazioni, punti), 'gambi (gambo, codetta, travatura) o 'tutto
   (let* ((teste (ly:grob-object nc 'note-heads))
          (gambo (ly:grob-object nc 'stem))
          (pezzi (if (ly:grob-array? teste) (ly:grob-array->list teste) '())))
     (if (null? pezzi)
         '()
         (let* ((extra (append-map
                        (lambda (h)
                          (filter ly:grob?
                                  (list (ly:grob-object h 'accidental-grob)
                                        (ly:grob-object h 'dot))))
                        pezzi))
                (del-gambo (if (ly:grob? gambo)
                               (filter ly:grob? (list gambo (ly:grob-object gambo 'flag)))
                               '()))
                (trave (and (ly:grob? gambo) (ly:grob-object gambo 'beam))))
           (append
            (filter-map
             (lambda (g)
               (let ((ex (ly:grob-extent g sistema X)))
                 (and (intervallo-buono? ex) (< (car ex) xb) (> (cdr ex) xa)
                      (let ((ey (ly:grob-extent g rigo Y)))
                        (and (intervallo-buono? ey) ey)))))
             (append (if (eq? quali 'gambi) '() (append pezzi extra))
                     (if (eq? quali 'teste) '() del-gambo)))
            (if (and (ly:grob? trave) (not (eq? quali 'teste)))
                (altezze-travatura trave sistema rigo xa xb)
                '()))))))

% Sagoma di una pausa spostata, con un margine attorno: senza, i segni fuori
% dal rigo (per esempio l'indicazione di tempo) si appoggiano alla sua riga
% aggiuntiva.
#(define (pausa-con-margine grob)
   (let ((st (ly:grob-property grob 'stencil)))
     (if (and (ly:stencil? st)
              (intervallo-buono? (ly:stencil-extent st X))
              (intervallo-buono? (ly:stencil-extent st Y)))
         (let ((xe (ly:stencil-extent st X))
               (ye (ly:stencil-extent st Y)))
           (ly:skylines-for-stencil
            (make-filled-box-stencil
             (cons (- (car xe) 0.3) (+ (cdr xe) 0.3))
             (cons (- (car ye) aria-pause-y) (+ (cdr ye) aria-pause-y)))
            X))
         (ly:grob::vertical-skylines-from-stencil grob))))

% Pausa a cui chi scrive ha dato un'altezza (re'4\rest): non si tocca.
#(define (pausa-intonata? grob)
   (let ((ev (event-cause grob)))
     (and ev (ly:pitch? (ly:event-property ev 'pitch)))))

% Le voci delle pause fuse con questa da Merge_rests_engraver (stesso tempo,
% stesso posto al centro del rigo), compresa la propria. Una sola voce vuol
% dire che il posto fisso l'ha dato qualcun altro, a mano.
#(define (voci-fuse grob sistema voce)
   (let ((col (ly:item-get-column grob)))
     (cons voce
           (filter-map
            (lambda (nc)
              (let ((r (ly:grob-object nc 'rest)))
                (and (ly:grob? r)
                     (not (eq? r grob))
                     (eq? (ly:item-get-column r) col)
                     (number? (ly:grob-property r 'staff-position))
                     (not (pausa-intonata? r))
                     (hashq-ref voce-di nc #f))))
            (colonne-del-sistema sistema)))))

#(define (allontana-pausa grob)
   (let* ((voce (or (hashq-ref voce-di grob #f)
                    ;; una pausa di battuta intera, dopo la divisione in righi,
                    ;; e' una copia: la voce e' quella dell'originale
                    (hashq-ref voce-di (ly:grob-original grob) #f)))
          (sistema (ly:grob-system grob))
          (rigo (rigo-di grob))
          (intera (grob::has-interface grob 'multi-measure-rest-interface))
          (posto-fisso (and (not intera)
                            (number? (ly:grob-property grob 'staff-position))))
          ;; il disegno della pausa di battuta intera decide la riga aggiuntiva
          ;; guardando dove sta: lo si tiene da parte per rifarlo dopo lo
          ;; spostamento
          (disegno (ly:grob-property-data grob 'stencil)))
     (if (and voce (ly:grob? sistema) (ly:grob? rigo)
              (if intera
                  (eqv? 1 (ly:grob-property grob 'measure-count 1))
                  (not (pausa-intonata? grob))))
         (let* ((ss (ly:staff-symbol-staff-space grob))
                (px (* ss (if intera aria-pausa-intera-x aria-pause-x)))
                (py (* ss aria-pause-y))
                (pxg (* ss aria-pause-gambi-x))
                (pyg (* ss aria-pause-gambi-y))
                (xr (ly:grob-extent grob sistema X))
                (yr (ly:grob-extent grob rigo Y))
                ;; pause fuse: contano come una sola, che non appartiene a
                ;; nessuna delle voci che tacciono insieme
                (escluse (if posto-fisso (voci-fuse grob sistema voce) (list voce)))
                (fusa (and posto-fisso (pair? (cdr escluse)))))
           (if (and (intervallo-buono? xr) (intervallo-buono? yr)
                    (or (not posto-fisso) fusa))
               (let* ((d (ly:grob-property grob 'direction))
                      (dir (if (and (number? d) (not fusa)) d 0))
                      (raccogli
                       (lambda (margine quali)
                         (append-map
                          (lambda (nc)
                            (if (and (eq? (rigo-di nc) rigo)
                                     (or intera
                                         (not (memq (hashq-ref voce-di nc #f) escluse))))
                                (altezze-colonna nc sistema rigo
                                                 (- (car xr) margine) (+ (cdr xr) margine)
                                                 quali)
                                '()))
                          (colonne-del-sistema sistema))))
                      ;; teste, alterazioni e punti vogliono piu' aria di gambi,
                      ;; codette e travature: una pausa gia' fuori dal rigo,
                      ;; a un passo da una travatura, si legge bene dov'e'
                      (teste (raccogli px 'teste))
                      (gambi (raccogli pxg 'gambi))
                      (vicino? (lambda (lista dy margine)
                                 (any (lambda (o)
                                        (and (< (car o) (+ (cdr yr) dy margine))
                                             (> (cdr o) (- (+ (car yr) dy) margine))))
                                      lista)))
                      (libero? (lambda (dy)
                                 (not (or (vicino? teste dy py) (vicino? gambi dy pyg)))))
                      ;; una pausa stampata SOPRA un altro segno puo' andare
                      ;; piu' lontano di una che gli sta solo vicina
                      (salto (if (or (vicino? teste 0 0) (vicino? gambi 0 0))
                                 aria-pause-salto-urto
                                 aria-pause-salto)))
                 (if (not (libero? 0))
                     (let cerca ((k 1))
                       (if (<= k salto)
                           (let* ((prove (cond ((> dir 0) (list (* k ss)))
                                               ((< dir 0) (list (* -1 k ss)))
                                               (else (list (* -1 k ss) (* k ss)))))
                                  (ok (find libero? prove)))
                             (if ok
                                 (begin
                                   (ly:grob-translate-axis! grob ok Y)
                                   ;; la riga aggiuntiva va ridisegnata: se il
                                   ;; disegno era gia' stato calcolato (qualcuno
                                   ;; l'ha misurato prima di noi) si rifa' da capo
                                   (if intera
                                       (cond ((procedure? disegno)
                                              (ly:grob-set-property! grob 'stencil disegno))
                                             ((ly:stencil? disegno)
                                              (ly:grob-set-property! grob 'stencil
                                                                     ly:multi-measure-rest::print))))
                                   ;; i segni messi sopra e sotto il rigo (tempo,
                                   ;; dinamiche, parole) devono girare al largo
                                   ;; anche dalla pausa spostata
                                   (ly:grob-set-property! grob 'vertical-skylines
                                                          pausa-con-margine))
                                 (cerca (+ k 1)))))))))))))

\layout {
  \context {
    \Score
    \override Beam.details.collision-padding = #0.5
    \override Rest.after-line-breaking = #allontana-pausa
    \override MultiMeasureRest.after-line-breaking = #allontana-pausa
  }
  \context {
    \Staff
    \consists #segna-voci
  }
}

% Dito scritto a sinistra o a destra della nota, come nei manoscritti:
% nel layer si scrive  s4\sx 3  (a sinistra)  oppure  s4\dx 3  (a destra).
% Sopra e sotto si ottengono con  s4^3  e  s4_3 .
% Negli accordi il lato vale per tutto l'accordo e si sceglie prima dello
% spazio con \ditaSx, \ditaDx o \ditaSuGiu (vale finche' non si cambia).
ditaSx    = \set fingeringOrientations = #'(left)
ditaDx    = \set fingeringOrientations = #'(right)
ditaSuGiu = \set fingeringOrientations = #'(up down)
sx = #(define-event-function (n) (integer?)
        (make-music 'FingeringEvent 'digit n 'tweaks (list (cons 'lato -1))))
dx = #(define-event-function (n) (integer?)
        (make-music 'FingeringEvent 'digit n 'tweaks (list (cons 'lato 1))))

#(define (colloca-dito! s nota in-accordo)
   ;; trasforma il segnaposto 'lato in una posizione accanto alla testa della
   ;; nota (rigo in chiave di violino; vale anche dopo \transpose di un'ottava
   ;; con la chiave "treble_8")
   (let* ((tw (ly:music-property s 'tweaks))
          (lato (and (pair? tw) (assq-ref tw 'lato)))
          (p (ly:music-property nota 'pitch)))
     (if lato
         (set! (ly:music-property s 'tweaks)
               (append
                (if (and (ly:pitch? p) (not in-accordo))
                    (list (cons 'X-offset (if (< lato 0)
                                              (if (zero? (ly:pitch-alteration p)) -1.65 -2.75)
                                              1.85))
                          (cons 'Y-offset (- (/ (- (ly:pitch-steps p) 6) 2.0) 0.55)))
                    '())
                (filter (lambda (c) (not (eq? (car c) 'lato))) tw))))))

#(define (aggiungi-segni! nota nuovi)
   (if (music-is-of-type? nota 'event-chord)
       (let* ((note (filter (lambda (e) (music-is-of-type? e 'note-event))
                            (ly:music-property nota 'elements)))
              (dita (filter (lambda (e) (music-is-of-type? e 'fingering-event)) nuovi))
              (corde (filter (lambda (e) (music-is-of-type? e 'string-number-event)) nuovi))
              (altri (filter (lambda (e) (not (or (memq e dita) (memq e corde)))) nuovi))
              (dai (lambda (lista)
                     (for-each
                      (lambda (n s)
                        (if (music-is-of-type? s 'fingering-event) (colloca-dito! s n #t))
                        (set! (ly:music-property n 'articulations)
                              (append (ly:music-property n 'articulations) (list s))))
                      (list-head note (min (length note) (length lista)))
                      (list-head lista (min (length note) (length lista)))))))
         (dai dita) (dai corde)
         (set! (ly:music-property nota 'elements)
               (append (ly:music-property nota 'elements) altri)))
       (begin
         (for-each (lambda (s) (if (music-is-of-type? s 'fingering-event) (colloca-dito! s nota #f))) nuovi)
         (set! (ly:music-property nota 'articulations)
               (append (ly:music-property nota 'articulations) nuovi)))))

voce =
#(define-music-function (nome) (string?)
   (let* ((originale (ly:parser-lookup (string->symbol nome)))
          (layer (ly:parser-lookup (string->symbol (string-append nome "Dita"))))
          (nome-accordi (ly:parser-lookup 'accordiCorrenti))
          (accordi (and (string? nome-accordi)
                        (ly:parser-lookup (string->symbol nome-accordi))))
          (trasportata (ly:pitch? (ly:parser-lookup 'trasporto))))
     (if (not (ly:music? originale))
         (ly:error "\\voce: la voce ~a non esiste" nome))
     (let ((note (ly:music-deep-copy originale)))
       ;; 1. note strutturali dell'accordo (prima del trasporto)
       (if (and (eq? #t (ly:parser-lookup 'coloriAccordo)) (ly:music? accordi))
           (colora-per-accordo! note accordi))
       (cond
        ;; 2a. trasportata: niente diteggiatura, le corde non varrebbero piu'
        (trasportata (trasporta-se-serve note))
        ;; 2b. senza layer di diteggiatura
        ((not (ly:music? layer)) note)
        ;; 2c. con la diteggiatura
        (else
         (let ((resto (ly:music-deep-copy layer))
               (tabella (make-hash-table)))
           (for-each
            (lambda (p)
              (if (pair? (segni (cdr p)))
                  (hash-set! tabella (car p) (cdr p))))
            (con-istanti layer))
           (for-each
            (lambda (p)
              (let ((sorgente (hash-ref tabella (car p))))
                (if (and sorgente
                         (or (music-is-of-type? (cdr p) 'note-event)
                             (music-is-of-type? (cdr p) 'event-chord)))
                    (begin
                      (aggiungi-segni! (cdr p) (map ly:music-deep-copy (segni sorgente)))
                      (hash-remove! tabella (car p))))))
            (con-istanti note))
           (hash-for-each
            (lambda (chiave ev)
              (ly:music-warning ev (format #f "~aDita: nessuna nota in questo istante" nome)))
            tabella)
           (for-each (lambda (p) (togli-segni! (cdr p))) (con-istanti resto))
           #{ << #note #resto >> #}))))))
