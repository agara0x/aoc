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

(define ex (string-split"#...#
.....
.....
.....
#...#"))

(define ex2 (string-split".#...
....#
.....
#....
...#."))

(define ex3 (string-split"....#..
.......
#......
.......
......#
.......
..#...."))



;; (aoc-submit (find-session) 2026 3 2
            (squares (grid ex))
            ;; )"


