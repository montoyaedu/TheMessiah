\version "2.24.0"

% Conta, a impaginazione fatta, i punti in cui due segni di voci DIVERSE
% sullo stesso rigo si toccano o quasi. Non cambia la partitura: scrive una
% riga "URTO tipo ..." per ogni punto trovato.
%
% Si usa attraverso strumenti/conta_urti.py, oppure a mano:
%   lilypond -dinclude-settings=strumenti/urti.ly -I . -o /tmp/prova \
%       brani/.../editions/edizione.ly 2>&1 | grep '^URTO'
%
% Tipi:
%   trave-testa    una travatura a meno di urti-soglia da una testa
%   trave-taglio   una travatura a meno di urti-soglia da un taglio addizionale
%   trave-trave    due travature a meno di urti-soglia l'una dall'altra
%   pausa-sopra    una pausa stampata sopra una testa, un gambo, una codetta
%                  o una travatura
%   pausa-vicina   una pausa a meno di mezzo spazio da uno di quei segni
%   pausa-lontana  una pausa a piu' di quattro spazi dal pentagramma
% Le distanze sono in spazi di rigo. E' un conto meccanico: dice dove
% guardare, non se la pagina si legge bene.
%
% Ha bisogno di lib/opzioni.ly (colonne-del-sistema, altezze-travatura,
% altezze-colonna, voce-di, rigo-di), che ogni brano include.

#(define urti-soglia 0.25)

#(define (urti-distanza a b)
   ;; spazio libero fra due intervalli; negativo se si sovrappongono
   (max (- (car a) (cdr b)) (- (car b) (cdr a))))

#(define (urti-scrivi tipo quando . altro)
   (format (current-error-port) "URTO ~a quando=~a ~a\n" tipo quando
           (string-join (map (lambda (x) (format #f "~a" x)) altro) " ")))

% Battuta e posizione nella battuta di ogni colonna, annotate mentre la
% musica viene letta (a impaginazione fatta non si sanno piu').
#(define urti-battute (make-weak-key-hash-table))

#(define (urti-segna-battute context)
   (make-engraver
    ((stop-translation-timestep engraver)
     (let ((col (ly:context-property context 'currentMusicalColumn)))
       (if (ly:grob? col)
           (hashq-set! urti-battute col
                       (cons (ly:context-property context 'currentBarNumber)
                             (ly:context-property context 'measurePosition))))))))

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
                                        (if (any (lambda (i)
                                                   (let* ((x0 (+ xa (* i passo)))
                                                          (x1 (+ x0 passo))
                                                          (a (trave-fra (cdr (car l)) x0 x1))
                                                          (b (trave-fra (cdr altra) x0 x1)))
                                                     (and a b (< (urti-distanza a b) urti-soglia))))
                                                 '(0 1 2 3))
                                            (urti-scrivi "trave-trave"
                                                         (let ((g (ly:grob-object (cdr (car l)) 'stems)))
                                                           (if (and (ly:grob-array? g)
                                                                    (pair? (ly:grob-array->list g)))
                                                               (urti-quando (car (ly:grob-array->list g)))
                                                               "?")))))))))))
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
                                 (not (member (cons ex ey) gia)))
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
                              (set! gia (cons (cons ex ey) gia))
                              (cond ((vicino? 0 0.05) (urti-scrivi "pausa-sopra" (urti-quando r)))
                                    ((vicino? 0.5 0.5) (urti-scrivi "pausa-vicina" (urti-quando r))))
                              (if (or (> (car ey) (* 6 ss)) (< (cdr ey) (* -6 ss)))
                                  (urti-scrivi "pausa-lontana" (urti-quando r)))))))))
              colonne))))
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
