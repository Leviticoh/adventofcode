(add-to-load-path (dirname (dirname (current-filename))))
(use-modules (ice-9 textual-ports) (ice-9 pretty-print) (util iterator))



(iter-for-each pretty-print
	       (iter-scan + 0
	       (iter-map points
	       (iter-map numbers
	       (lines (current-input-port))))))
