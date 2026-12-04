#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)

(define (aoc-input)
  (fetch-aoc-input (find-session) 2026 1))

(define (my-length lst)
  (cond
    [(empty? lst) 0]
    [else (+ 1 (my-length (rest lst)))]))

