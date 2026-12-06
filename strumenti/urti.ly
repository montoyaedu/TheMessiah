\version "2.24.0"

% Conta, a impaginazione fatta, i punti in cui due segni di voci DIVERSE
% sullo stesso rigo si toccano o quasi. Non cambia la partitura: scrive una
% riga "URTO tipo ..." per ogni punto trovato.
%
% Si usa attraverso strumenti/conta_urti.py, oppure a mano:
%   lilypond -dinclude-settings=strumenti/urti.ly -I . -o /tmp/prova \
%       brani/.../editions/edizione.ly 2>&1 | grep -o 'URTO.*'
%
% Tipi:
%   trave-testa    una travatura a meno di urti-soglia da una testa
%   trave-taglio   una travatura a meno di urti-soglia da un taglio addizionale
%   codetta-coperta la codetta di una croma sciolta sovrapposta a una travatura,
%                  a un gambo o a una testa di un'altra voce
%   trave-trave    due travature a meno di urti-soglia l'una dall'altra
%   trave-accanto  due travature fra urti-soglia e urti-accanto l'una dall'altra
%                  (si possono leggere come una travatura doppia)
%   pausa-sopra    una pausa stampata sopra una testa, un gambo, una codetta
%                  o una travatura
%   pausa-vicina   una pausa a meno di mezzo spazio, in linea d'aria, da uno
%                  di quei segni (misurato sui rettangoli che li contengono)
%   pausa-lontana  una pausa a piu' di quattro spazi dal pentagramma
% Le distanze sono in spazi di rigo. E' un conto meccanico: dice dove
% guardare, non se la pagina si legge bene.
%
% Ha bisogno di lib/opzioni.ly (colonne-del-sistema, altezze-travatura,
% altezze-colonna, voce-di, rigo-di), che ogni brano include.

% La soglia si puo' cambiare da fuori: URTI_SOGLIA=0.45 (lo fa conta_urti.py
% con --soglia=0.45).
#(define urti-soglia
   (let ((v (getenv "URTI_SOGLIA")))
     (or (and v (string->number v)) 0.25)))
#(define urti-accanto 0.7)

#(define (urti-distanza a b)
   ;; spazio libero fra due intervalli; negativo se si sovrappongono
   (max (- (car a) (cdr b)) (- (car b) (cdr a))))

% Ogni riga esce intera e subito: altrimenti i messaggi di LilyPond
% ("Converting to...") possono finirle in mezzo e spezzarla.
#(define (urti-riga testo)
   (let ((p (current-error-port)))
     (display testo p)
     (newline p)
     (force-output p)))

#(define (urti-scrivi tipo quando . altro)
   (urti-riga (format #f "URTO ~a quando=~a ~a" tipo quando
                      (string-join (map (lambda (x) (format #f "~a" x)) altro) " "))))

% Battuta e posizione nella battuta di ogni colonna, annotate mentre la
% musica viene letta (a impaginazione fatta non si sanno piu').
#(define urti-battute (make-weak-key-hash-table))

#(define (urti-segna-battute context)
   (make-engraver
    ((stop-translation-timestep engraver)
     (for-each
      (lambda (nome)
        (let ((col (ly:context-property context nome)))
          (if (ly:grob? col)
              (hashq-set! urti-battute col
                          (cons (ly:context-property context 'currentBarNumber)
                                (ly:context-property context 'measurePosition))))))
      '(currentMusicalColumn currentCommandColumn)))))

% "b.31+3/4": battuta 31, a tre quarti dall'inizio della battuta.
#(define (urti-quando g)
   (let* ((c (and (ly:grob? g) (ly:item? g) (ly:item-get-column g)))
          (b (and (ly:grob? c) (hashq-ref urti-battute c #f))))
     (if (and b (number? (car b)) (ly:moment? (cdr b)))
         (format #f "b.~a+~a" (car b) (ly:moment-main (cdr b)))
         "?")))

#(define (urti-del-rigo simbolo)
   (let* ((sistema (ly:grob-system simbolo))
          (rigo (rigo-di simbolo)))
     (if (and (ly:grob? sistema) (ly:grob? rigo))
         (let* ((ss (ly:staff-symbol-staff-space simbolo))
                (colonne (filter (lambda (nc) (eq? (rigo-di nc) rigo))
                                 (colonne-del-sistema sistema)))
                ;; teste: (voce estensione-x estensione-y posto grob)
                (teste
                 (append-map
                  (lambda (nc)
                    (let ((hs (ly:grob-object nc 'note-heads))
                          (v (hashq-ref voce-di nc #f)))
                      (if (ly:grob-array? hs)
                          (filter-map
                           (lambda (h)
                             (let ((ex (ly:grob-extent h sistema X))
                                   (ey (ly:grob-extent h rigo Y)))
                               (and (intervallo-buono? ex) (intervallo-buono? ey)
                                    (list v ex ey (ly:grob-property h 'staff-position 0) h))))
                           (ly:grob-array->list hs))
                          '())))
                  colonne))
                ;; travature: (voce . grob), una volta sola ciascuna
                (travi
                 (let ciclo ((resto colonne) (viste '()) (ris '()))
                   (if (null? resto)
                       (reverse ris)
                       (let* ((nc (car resto))
                              (g (ly:grob-object nc 'stem))
                              (b (and (ly:grob? g) (ly:grob-object g 'beam))))
                         (if (and (ly:grob? b) (not (memq b viste)))
                             (ciclo (cdr resto) (cons b viste)
                                    (cons (cons (hashq-ref voce-di nc #f) b) ris))
                             (ciclo (cdr resto) viste ris))))))
                (trave-fra (lambda (b xa xb)
                             (let ((l (altezze-travatura b sistema rigo xa xb)))
                               (and (pair? l) (car l))))))
           ;; il rigo viene disegnato presto: prima di misurare si lascia che
           ;; la libreria sposti le pause (lo fa una volta sola)
           (for-each
            (lambda (nc)
              (let ((r (ly:grob-object nc 'rest)))
                (if (ly:grob? r) (ly:grob-property r 'after-line-breaking))))
            colonne)
           ;; travatura contro teste e tagli addizionali delle altre voci
           (for-each
            (lambda (tb)
              (for-each
               (lambda (t)
                 (if (not (eq? (car t) (car tb)))
                     (let* ((ex (cadr t)) (ey (caddr t)) (pos (cadddr t))
                            (iv (trave-fra (cdr tb) (car ex) (cdr ex))))
                       (if (and iv (< (urti-distanza iv ey) urti-soglia))
                           (urti-scrivi "trave-testa" (urti-quando (list-ref t 4))))
                       (if (>= (abs pos) 6)
                           (let* ((segno (if (> pos 0) 1 -1))
                                  (iv2 (trave-fra (cdr tb) (- (car ex) 0.35) (+ (cdr ex) 0.35))))
                             (if (and iv2
                                      (any (lambda (q)
                                             (let ((y (* segno q 0.5 ss)))
                                               (< (urti-distanza iv2 (cons (- y 0.05) (+ y 0.05)))
                                                  urti-soglia)))
                                           (filter (lambda (q) (<= q (abs pos)))
                                                   '(6 8 10 12 14 16 18 20))))
                                 (urti-scrivi "trave-taglio" (urti-quando (list-ref t 4)))))))))
               teste))
            travi)
           ;; codetta (croma sciolta) di una voce coperta da una travatura,
           ;; da un gambo o da una testa di un'altra voce: la nota sembra un quarto
           (for-each
            (lambda (nc)
              (let* ((g (ly:grob-object nc 'stem))
                     (f (and (ly:grob? g) (ly:grob-object g 'flag)))
                     (v (hashq-ref voce-di nc #f)))
                (if (ly:grob? f)
                    (let ((ex (ly:grob-extent f sistema X))
                          (ey (ly:grob-extent f rigo Y)))
                      (if (and (intervallo-buono? ex) (intervallo-buono? ey))
                          (if (any (lambda (c2)
                                     (and (not (eq? (hashq-ref voce-di c2 #f) v))
                                          (any (lambda (o) (< (urti-distanza o ey) -0.2))
                                               (altezze-colonna c2 sistema rigo
                                                                (+ (car ex) 0.1) (- (cdr ex) 0.1)))))
                                   colonne)
                              (urti-scrivi "codetta-coperta" (urti-quando g))))))))
            colonne)
           ;; travatura contro travatura
           (let coppie ((l travi))
             (if (pair? l)
                 (begin
                   (for-each
                    (lambda (altra)
                      (if (not (eq? (car altra) (car (car l))))
                          (let ((e1 (ly:grob-extent (cdr (car l)) sistema X))
                                (e2 (ly:grob-extent (cdr altra) sistema X)))
                            (if (and (intervallo-buono? e1) (intervallo-buono? e2))
                                (let ((xa (max (car e1) (car e2)))
                                      (xb (min (cdr e1) (cdr e2))))
                                  (if (< xa xb)
                                      (let ((passo (/ (- xb xa) 4.0)))
                                        (let* ((minimo
                                                (apply min 100.0
                                                       (filter-map
                                                        (lambda (i)
                                                          (let* ((x0 (+ xa (* i passo)))
                                                                 (x1 (+ x0 passo))
                                                                 (a (trave-fra (cdr (car l)) x0 x1))
                                                                 (b (trave-fra (cdr altra) x0 x1)))
                                                            (and a b (urti-distanza a b))))
                                                        '(0 1 2 3))))
                                               (g (ly:grob-object (cdr (car l)) 'stems))
                                               (dove (if (and (ly:grob-array? g)
                                                              (pair? (ly:grob-array->list g)))
                                                         (urti-quando (car (ly:grob-array->list g)))
                                                         "?")))
                                          (cond ((< minimo urti-soglia)
                                                 (urti-scrivi "trave-trave" dove))
                                                ((< minimo urti-accanto)
                                                 (urti-scrivi "trave-accanto" dove)))))))))))
                    (cdr l))
                   (coppie (cdr l)))))
           ;; pause
           (let ((gia '()))
             (for-each
              (lambda (nc)
                (let ((r (ly:grob-object nc 'rest)))
                  (if (and (ly:grob? r)
                           (not (eq? #t (ly:grob-property r 'transparent)))
                           (ly:stencil? (ly:grob-property r 'stencil)))
                      (let ((ex (ly:grob-extent r sistema X))
                            (ey (ly:grob-extent r rigo Y)))
                        (if (and (intervallo-buono? ex) (intervallo-buono? ey)
                                 (not (member (list (ly:item-get-column r) ex ey) gia)))
                            (let* ((col (ly:item-get-column r))
                                   ;; le voci che tacciono insieme qui
                                   (zitte (filter-map
                                           (lambda (c2)
                                             (let ((r2 (ly:grob-object c2 'rest)))
                                               (and (ly:grob? r2)
                                                    (eq? (ly:item-get-column r2) col)
                                                    (equal? (ly:grob-extent r2 rigo Y) ey)
                                                    (hashq-ref voce-di c2 #f))))
                                           colonne))
                                   (ostacoli (lambda (margine)
                                               (append-map
                                                (lambda (c2)
                                                  (if (memq (hashq-ref voce-di c2 #f) zitte)
                                                      '()
                                                      (altezze-colonna c2 sistema rigo
                                                                       (- (car ex) margine)
                                                                       (+ (cdr ex) margine))))
                                                colonne)))
                                   (vicino? (lambda (margine soglia)
                                              (any (lambda (o) (< (urti-distanza o ey) soglia))
                                                   (ostacoli margine)))))
                              (set! gia (cons (list col ex ey) gia))
                              ;; URTI_PAUSE=1: elenca anche dove sta ogni pausa
                              ;; (serve a confrontare due regolazioni)
                              (if (getenv "URTI_PAUSE")
                                  (urti-riga (format #f "PAUSA quando=~a da=~,2f a=~,2f"
                                                     (urti-quando r) (/ (car ey) ss) (/ (cdr ey) ss))))
                              ;; "vicina": a meno di mezzo spazio in linea d'aria
                              ;; (un segno di lato conta solo se e' anche alla
                              ;; stessa altezza)
                              (cond ((vicino? 0 0.05) (urti-scrivi "pausa-sopra" (urti-quando r)))
                                    ((any (lambda (m)
                                            (vicino? m (sqrt (- 0.25 (* m m)))))
                                          '(0 0.1 0.2 0.3 0.4 0.45))
                                     (urti-scrivi "pausa-vicina" (urti-quando r))))
                              (if (or (> (car ey) (* 6 ss)) (< (cdr ey) (* -6 ss)))
                                  (urti-scrivi "pausa-lontana" (urti-quando r)))))))))
              colonne))
           ;; URTI_PAUSE=1: anche le pause di battuta intera di questo rigo
           (if (getenv "URTI_PAUSE")
               (let ((tutti (ly:grob-object sistema 'all-elements)))
                 (if (ly:grob-array? tutti)
                     (for-each
                      (lambda (g)
                        (if (and (grob::has-interface g 'multi-measure-rest-interface)
                                 (eq? (rigo-di g) rigo))
                            (begin
                              (ly:grob-property g 'after-line-breaking)
                              (let ((ey (ly:grob-extent g rigo Y))
                                    (b (hashq-ref urti-battute (ly:spanner-bound g LEFT) #f)))
                                (if (intervallo-buono? ey)
                                    (urti-riga
                                     (format #f "PAUSA-INTERA quando=b.~a da=~,2f a=~,2f"
                                             (if (and b (number? (car b))) (car b) "?")
                                             (/ (car ey) ss) (/ (cdr ey) ss))))))))
                      (ly:grob-array->list tutti)))))))
     (ly:staff-symbol::print simbolo)))

\layout {
  \context {
    \Score
    \consists #urti-segna-battute
  }
  \context {
    \Staff
    \override StaffSymbol.stencil = #urti-del-rigo
  }
}
