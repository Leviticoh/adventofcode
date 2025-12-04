(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))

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

(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map points
	       (iter-map numbers
	       (lines (current-input-port))))))
