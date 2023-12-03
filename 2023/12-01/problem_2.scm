(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))

(define words
  (list
    (cons 1 "one")
    (cons 2 "two")
    (cons 3 "three")
    (cons 4 "four")
    (cons 5 "five")
    (cons 6 "six")
    (cons 7 "seven")
    (cons 8 "eight")
    (cons 9 "nine")))

(define (match-digit names garbage)
  (if (string-null? garbage)
    '()
    (if (char-numeric? (string-ref garbage 0))
      (cons (- (char->integer (string-ref garbage 0)) (char->integer #\0))
	    (match-digit words (string-drop garbage 1)))
      (if (null? names)
	(match-digit words (string-drop garbage 1))
	(let ((start (if (>= (string-length garbage) (string-length (cdar names)))
		      (string-take garbage (string-length (cdar names)))
		      "")))
	  (if (string=? start (cdar names))
	    (cons (caar names)
		  (match-digit words (string-drop garbage 1)))
	    (match-digit (cdr names) garbage)))))))


(define first car)
(define (last lst)
  (if (null? lst)
    '()
    (if (null? (cdr lst))
      (car lst)
      (last (cdr lst)))))

(define (filter s) 
  (let* ((num (match-digit words s))
	 (ch1 (first num))
	 (ch2 (last num))
	 (val (+ (* 10 ch1)
		 ch2)))
    val))

(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map filter
	       (lines (current-input-port)))))
