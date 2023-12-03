(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))
(define (parse-set s)
  (map (lambda (k)
	 (normalize cols
	 (map (lambda (q)
		(cons (cadr q) (string->number (car q))))
	 (sort (map (lambda (x)
		(filter (lambda (y)
			  (not (string-null? y)))
			(string-split (string-trim-both x) #\space)))
		    (string-split k #\,))
	       (lambda (x y)
		 (string<? (cadr x) (cadr y)))))))
       (map string-trim-both
	    (string-split s #\;))))

(define cols
  (list
    "blue"
    "green"
    "red"))

(define (normalize colours set)
  (if (null? colours)
    '()
    (if (null? set)
      (cons 0
	    (normalize (cdr colours) set))
      (if (string=? (car colours) (caar set))
	(cons (cdar set)
	      (normalize (cdr colours) (cdr set)))
	(cons 0
	      (normalize (cdr colours) set))))))

(define limit
  (list 14 13 12))

(define (possible? sets)
  (if (null? sets)
    #t
    (if (and (<= (caar sets) (car limit))
	     (<= (cadar sets) (cadr limit))
	     (<= (caddar sets) (caddr limit)))
      (possible? (cdr sets))
      #f)))


(define (min-balls set)
  (if (null? set)
    (list 0 0 0)
    (map max (car set) (min-balls (cdr set)))))

(define (power-ball ballz)
  (if (null? ballz)
    1
    (* (car ballz) (power-ball (cdr ballz)))))

(define (process game)
  (let* ((nopref (string-drop game (string-prefix-length game "Game   ")))
	 (game_raw (string-split nopref #\:))
	 (sets (parse-set (cadr game_raw)))
	 (id (string->number (car game_raw))))
    (power-ball (min-balls sets))))

(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map process
	       (lines (current-input-port)))))
