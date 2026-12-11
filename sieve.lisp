;; sieve of eratosthenes

(defun generateSeq (n)
  (let ((seq '())) ;;declare local variable seq, which is a list, the ' means that lisp doesn't treat it as an already defined variable
    (dotimes (i n) ;;for loop from 0 to n-1, yes dotimes excludes the n
      (push (+ i 2) seq)) ;;push i + 2 onto the seq list, so we do something like (2 3 4 ...)
    (setq seq (reverse seq)) ;;reverse that thang (push prepends)
  ))

(defun getPrimes (seq)
  (dotimes (i (length seq)) ;;iterate from 0 to the length of the sequence
    (when seq ;;only remove stuff when seq has stuff in it to remove
      (setq seq 
        (remove-if 
          (lambda (x) ;;we want to remove when some x is not equal to our current number AND it's a multiple of our current number
            (and (/= x (first seq)) ;;this algorithm will always take the item at index 0 and then perform this lambda expression
                 (= 0 (mod x (first seq)))))
          seq))))
  seq)

(defun main ()
  (format t "n: ")
  (finish-output)
  (let* ((n (read)) ;;declare n, and the sequence, the reason we star the let is so that we can declare multiple vars that depend on each other (seq depends on n)
         (seq (generateSeq (- n 1))))
    (print (getPrimes seq))))

(main) ;;call the main function
