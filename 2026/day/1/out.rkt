#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)

(define aoc-input
  (map string->number (string-split
                       (fetch-aoc-input (find-session) 2026 1) "\n")))

 (for ([i aoc-input])
   (display (length (remove* (list i) aoc-input (negate =))))
   
   )

