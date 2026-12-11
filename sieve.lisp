;; sieve of eratosthenes

(defun generateSeq (n)
  (let ((seq '()))
    (dotimes (i n)
      (push (+ i 2) seq))
    (setq seq (reverse seq))
  ))

(generateSeq 5)


(defun getPrimes (seq)
  (dotimes (i (length seq))
    (when seq
      (setq seq
        (remove-if
          (lambda (x)
            (and (/= x (first seq))
                 (= 0 (mod x (first seq)))))
          seq))))
  seq)

(defun main ()
  (format t "n: ")
  (finish-output)
  (let* ((n (read))
         (seq (generateSeq (- n 1))))
    (print (getPrimes seq))))

(main)
