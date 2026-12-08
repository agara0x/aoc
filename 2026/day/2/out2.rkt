#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)
(require advent-of-code/answer)


(define waypoints (apply string-append
                         (for/list ([a (string-length aoc-input)])
                           "roygbv")))

(define furthest '("r" "v" "b" "g" "y" "o"))

(define aoc-input (apply string-append
                   (sort
                    
                    (map (lambda (c)
                           (string c))
                     (string->list
                     (car
                      (string-split
                       (fetch-aoc-input
                        (find-session) 2026 2) "\n"))))
                    <
                    #:key (lambda (x) (index-of furthest x)))))

(define aoc-output
  (for/fold ([sum 0])
            ([i (string-length aoc-input)]
             [a (in-naturals)])
    (+ sum
       (string-find
        (string-append "z" (substring waypoints (+ sum 1)
                                      (string-length waypoints)))
        (substring aoc-input a (+ a 1))))))

(aoc-submit (find-session) 2026 2 2 aoc-output)

;"That's the right answer!
;You are one gold star closer to collecting the present supplies.
;You have completed Day 2!"

