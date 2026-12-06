;; the ideal stocking stuffer
(import aoc
        simple-md5
        (srfi 13))


(define (parse s) s)

;; number appended to the string where
;; there are 5 leading zeros in the md5 hash
(define (part1 data)
  (define (check-hash s)
    (string-prefix? "00000" (string->md5sum s)))
  (let loop ((i 0))
    (if (check-hash
         (string-append data (number->string i)))
        i
        (loop (+ i 1)))))

;; check for 6 leading zeroes
(define (part2 data) -1)

(define (assert-part part sample expected)
  (assert (= (part (parse sample)) expected)))

(define sample1 "abcdef")
(define sample2 "pqrstuv")

(assert-part part1 sample1 609043)
(assert-part part1 sample2 1048970)

(define (main)
  (let ((data (parse (aoc-input 2015 4))))
    (print "part 1 " (part1 data))))

(main)
