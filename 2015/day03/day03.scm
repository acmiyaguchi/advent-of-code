(import (srfi 69) (srfi 1) (chicken base))
(import aoc)

;; perfectly spherical houses in a vacuum
;; each arrow is movement on a 2d grid
(define sample1 ">")
(define sample2 "^>v<")
(define sample3 "^v^v^v^v^v")
(define sample4 "^v")

(define (parse s) (string->list s))

;; how many houses get at least one present
(define (part1 data)
  (define seen (make-hash-table equal?))
  (let loop ((cmd data) (x 0) (y 0))
    (hash-table-set! seen (cons x y) #t)
    (if (null? cmd) (hash-table-size seen)
        (loop (cdr cmd)
              (case (car cmd)
                ((#\>) (+ x 1))
                ((#\<) (- x 1))
                (else x))
              (case (car cmd)
                ((#\^) (+ y 1))
                ((#\v) (- y 1))
                (else y))))))

(define (part2 data)
  (define seen (make-hash-table equal?))
  (define (go-path cmd x y)
    (case cmd
      ((#\>) (values (+ x 1) y))
      ((#\<) (values (- x 1) y))
      ((#\^) (values x (+ y 1)))
      ((#\v) (values x (- y 1)))
      (else (values x y))))
  (define (santa-path seen data)
    (let loop ((cmd data) (x 0) (y 0))
      (hash-table-set! seen (cons x y) #t)
      (if (null? cmd)
          (hash-table-size seen)
          (receive (nx ny) (go-path (car cmd) x y)
            (loop (cdr cmd) nx ny)))))
  (define (deinterlace data mod-value)
     (map cadr
      (filter (lambda (pair)
                (= mod-value (modulo (car pair) 2)))
              (zip (iota (length data)) data))))
  (santa-path seen (deinterlace data 0))
  (santa-path seen (deinterlace data 1))
  (hash-table-size seen)
  )


(define (assert-part part sample expected)
  (assert (= (part (parse sample)) expected)))

(assert-part part1 sample1 2)
(assert-part part1 sample2 4)
(assert-part part1 sample3 2)

(assert-part part2 sample4 3)
(assert-part part2 sample2 3)
(assert-part part2 sample3 11)

(define (main)
  (let ((data (parse (aoc-input 2015 3))))
    (print "part 1 " (part1 data))
    (print "part 2 " (part2 data))))

(main)
