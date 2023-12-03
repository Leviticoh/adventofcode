(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))


(define (find-adjacent num symbols)
  (if (null? symbols)
    #f
    (or (and (<= (- (caar num) 1) (car symbols))
	     (>= (+ (caar num) (cdar num)) (car symbols)))
	(find-adjacent num (cdr symbols)))))

(define (part-numbers window)
  (if (null? (cadr window))
    '(())
    (iter-filter (lambda (num)
		       (or (and (not (null? (car window)))
				(find-adjacent num (caar window)))
			   (find-adjacent num (caadr window))
			   (find-adjacent num (caaddr window))))
		     (iterate (cadadr window)))))

(define (get-symbols row)
  (collect (iter-map car
		     (iter-filter (lambda (x)
				    (not (or (char-numeric? (cdr x))
					     (char=? (cdr x) #\.))))
				  (enumerate (iterate (string->list row)))))))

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
	       (iter-map cdr
	       (iter-concat
	       (iter-map part-numbers
	       (iter-window 3
	       (iter-concat (iterate (list (iter-map get-values
						     (lines (current-input-port)))
					   (iterate '((() ()))))))))))))
