#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)
(require advent-of-code/answer)

(define aoc-input (car (string-split (fetch-aoc-input (find-session) 2026 2) "\n")))

(define waypoints (apply string-append
       (for/list ([a (string-length aoc-input)])
         "roygbv")))


(define aoc-output
  (for/fold ([sum 0])
            ([i (string-length aoc-input)]
             [a (in-naturals)])
    (+ sum
       (string-find
        (string-append "z" (substring waypoints (+ sum 1)
                                      (string-length waypoints)))
        (substring aoc-input a (+ a 1))))))

(aoc-submit (find-session) 2026 2 1 aoc-output)

;"That's the right answer!
;You are one gold star closer to collecting the present supplies.
