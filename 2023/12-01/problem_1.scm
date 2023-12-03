(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))

(define (digits lst)
  (if (null? lst)
    '()
    (if (char-numeric? (car lst))
      (cons (car lst)
	    (digits (cdr lst)))
      (digits (cdr lst)))))

(define first car)
(define (last lst)
  (if (null? lst)
    '()
    (if (null? (cdr lst))
      (car lst)
      (last (cdr lst)))))

(define (filter s) 
  (let* ((lst (string->list s))
	 (num (digits lst))
	 (ch1 (first num))
	 (ch2 (last num))
	 (val (+ (* 10 (- (char->integer ch1) (char->integer #\0)))
		 (- (char->integer ch2) (char->integer #\0)))))
    val))

(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map filter
	       (lines (current-input-port)))))
