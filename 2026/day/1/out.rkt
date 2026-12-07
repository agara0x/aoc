#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)
(require advent-of-code/answer)

(define aoc-input
  (map string->number (string-split
                       (fetch-aoc-input (find-session) 2026 1) "\n")))

(define aoc-output
  (for/product
    ([a
      (take-right
       (remove-duplicates
        (sort
         (for/list ([i aoc-input])
           (remove* (list i) aoc-input (negate =)))
         < #:key (lambda (x) (length x)))) 3)])
    (car a)))

(aoc-submit (find-session) 2026 1 1 aoc-output)

;; "That's the right answer!
;; You are one gold star closer to collecting the present supplies. [Continue to Part Two]"

(define aoc-output
  (for/product
    ([a
      (take-right
       (remove-duplicates
        (sort
         (for/list ([i aoc-input])
           (remove* (list i) aoc-input (negate =)))
         > #:key (lambda (x) (length x)))) 3)])
    (car a)))

(aoc-submit (find-session) 2026 1 2 aoc-output)

;; "That's the right answer!
;; You are one gold star closer to collecting the present supplies.You have completed Day 1! You can [Shareon

;; Bluesky

;; Twitter

;; Mastodon] this victory or [Return to Your Advent Calendar]."
