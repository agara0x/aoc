#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)
(require advent-of-code/answer)

(define aoc-input (string-split (fetch-aoc-input (find-session) 2026 3) "\n"))

(define (grid a)
  (for*/list ([x (range (string-length (car a)))]
              [y (range (length a))]
              #:when (char=? (string-ref (list-ref a y) x) #\#))
    (cons x y)))

(define (squares b)
  (for*/fold
        ([sum 0])
        ([x b]
         [y b]
         #:when (and
                 (and (= (car x) (car y)) (< (cdr x) (cdr y)))
                 (and
                  (member (cons (+ (car x) (- (cdr y) (cdr x))) (cdr x)) b)
                  (member (cons (+ (car x) (- (cdr y) (cdr x))) (cdr y)) b))))
    (values (+ sum 1))
    )
  )

(aoc-submit (find-session) 2026 3 1 (squares (grid aoc-input)))

