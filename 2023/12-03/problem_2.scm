(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))


(define (find-adjacent g numbers)
  (if (null? numbers)
    '()
    (if (and (>= (car g) (- (caaar numbers) 1))
	     (>= (+ (caaar numbers) (cdaar numbers)) (car g)))
      (cons (car numbers) (find-adjacent g (cdr numbers)))
      (find-adjacent g (cdr numbers)))))

(define (gear-numbers window)
  (if (null? (cadr window))
    (repeat '())
    (iter-map (lambda (g) 
		        (append (find-adjacent g (if (null? (car window)) '() (cadar window)))
				(find-adjacent g (cadadr window))
				(find-adjacent g (car (cdaddr window)))))
		     (iterate (caadr window)))))

(define (get-symbols row)
  (collect 
		     (iter-filter (lambda (x)
					     (char=? (cdr x) #\*))
				  (enumerate (iterate (string->list row))))))

(define (get-numbers base-index row)
  (if (string-null? row)
    '()
    (if (char-numeric? (string-ref row 0))
      (let ((len (if (not (string-skip row char-numeric?))
		   (string-length row)
		   (string-skip row char-numeric?))))
	(cons (cons (cons base-index len)
		    (string->number (string-take row len)))
	      (get-numbers (+ base-index len)
			   (string-drop row len))))
      (get-numbers (+ base-index 1)
		   (string-drop row 1)))))

(define (get-values row)
  (list (get-symbols row)
	(get-numbers 0 row)))

(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map (lambda (vals) (* (cdar vals) (cdadr vals)))
	       (iter-filter (lambda (lst) (= (length lst) 2))
	       (iter-concat
	       (iter-map gear-numbers
	       (iter-window 3
	       (iter-concat (iterate (list (iter-map get-values
						     (lines (current-input-port)))
					   (iterate '((() ())))))))))))))
