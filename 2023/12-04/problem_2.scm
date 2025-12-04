(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))

(define (list-set lst k val)
  (if (<= k 0)
    (if (null? lst)
      (cons val '())
      (cons val (cdr lst)))
    (if (null? lst)
      (cons '() (list-set lst (- k 1) val))
      (cons (car lst) (list-set (cdr lst) (- k 1) val)))))

(define (list-add a b)
  (if (and (null? a)
	   (null? b))
    '()
    (if (null? a)
      b
      (if (null? b)
	a
	(cons (+ (car a) (car b))
	      (list-add (cdr a) (cdr b)))))))

(define (count-common a b)
  (if (null? a)
    0
    (if (not (member (car a) b))
      (count-common (cdr a) b)
      (+ 1 (count-common (cdr a) b)))))

(define (numbers card)
  (let* ((num_raw (string-split (cadr (string-split card #\:)) #\|))
	 (winning_numbers (map string->number (filter (lambda (x) (not (string-null? x))) (string-split (car num_raw) #\space))))
	 (found_numbers (map string->number (filter (lambda (x) (not (string-null? x))) (string-split (cadr num_raw) #\space)))))
    (count-common winning_numbers found_numbers)))

(define (points x)
  (if (>= 0 x)
    0
    (expt 2 (- x 1))))



(define (count-cards upcoming card)
  (if (null? (cdr upcoming))
    (cons 1 (make-list card 1))
    (cons (+ 1 (cadr upcoming)) (list-add (cddr upcoming) (make-list card (+ 1 (cadr upcoming)))))))

(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map car
	       (iter-scan count-cards '(0)
	       (iter-map numbers
	       (lines (current-input-port)))))))
