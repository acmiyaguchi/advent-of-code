;; aoc 2015, day 1
;; not quite list
;; open paren means go up one level, close means go down

(import aoc)

(define (part1 data)
  (let loop ((parens (string->list data)) (acc 0))
    (if (null? parens)
        acc
        (loop (cdr parens)
              (let ((front (car parens)))
                (if (char=? front #\()
                    (+ acc 1)
                    (if (char=? front #\))
                        (- acc 1)
                        acc)))))))

;; super basic test
(assert (= (part1 "()()") 0))

;; first position that enters the basement
(define (part2 data)
  (let loop ((parens (string->list data)) (acc 0) (step 0))
    (let ((front (car parens)))
      (cond
       ((char=? front #\() (loop (cdr parens) (+ acc 1) (+ step 1)))
       ((char=? front #\)) (let ((acc1 (- acc 1)))
                             (if (= acc1 -1)
                                 (+ step 1)
                                 (loop (cdr parens) acc1 (+ step 1)))))
       (else step)))))

(assert (= (part2 ")") 1))
(assert (= (part2 "()())") 5))

(define (main)
  (let ((data (aoc-input 2015 1)))
    (print "part 1 " (part1 data))
    (print "part 2 " (part2 data))
    ))
