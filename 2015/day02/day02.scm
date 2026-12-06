
;; I was told there would be no math

(import (chicken string))
(import aoc)

(define (parse s)
  (define (parse-line s) (string-split s "\n"))
  (map (lambda (s) (map string->number (string-split s "x")))
       (parse-line s)
       )
  )

(define testinput0 "2x3x4\n1x1x10")
(assert (equal? (parse testinput0) '((2 3 4) (1 1 10))))

;; calculate how much wrapping paper
;; length width height
;; box forms a right rectangular prism
;; have extra with the area of the smallest side
(define (part1 data)
  (define (surface-area l w h)
    (+ (* 2 l w)
       (* 2 l h)
       (* 2 w h)))
  (define (extra-paper l w h)
    (min (* l w)
         (* l h)
         (* w h)))
  (define (how-much-paper box)
    (+ (apply surface-area box)
       (apply extra-paper box)))
  (apply + (map how-much-paper data)))

(define sample1 "2x3x4")
(define sample2 "1x1x10")

(assert (= (part1 (parse sample1)) 58))
(assert (= (part1 (parse sample2)) 43))

;; ribbon - perimeter of the smallest side and volume of the box
(define (part2 data)
  (define (perimeter x y) (* (+ x y) 2))
  (define (ribbon-perimeter l w h)
    (min (perimeter l w)
         (perimeter l h)
         (perimeter w h)))
  (define (volume l w h) (* l w h))
  (define (total-ribbon box)
     (+ (apply ribbon-perimeter box)
        (apply volume box)))
  (apply + (map total-ribbon data)))

(assert (= (part2 (parse sample1)) 34))
(assert (= (part2 (parse sample2)) 14))

(define (main)
  (let ((data (parse (aoc-input 2015 2))))
    (print "part 1 " (part1 data))
    (print "part 2 " (part2 data))
    ))

(main)
