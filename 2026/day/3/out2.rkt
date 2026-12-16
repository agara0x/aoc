#lang racket

(require advent-of-code/input)
(require advent-of-code/meta)
(require advent-of-code/answer)

(define (mat-indexes-of a f)
  (append*
   (for/list ([x (map string->list (string-split a))]
         [i (in-naturals)]
         #:when (member f x))
     (map (λ(a) (cons i a)) (indexes-of x f)))))

(define (listrn a)
   (remove* (list #\newline)
            (string->list a)))


(define aoc-input (fetch-aoc-input (find-session) 2026 3))

(define (points a) (indexes-of a #\#))

(define (squares grid)
  (define str (listrn grid))
  (define grit (points str))
  (define sl (sqrt (length str)))
  (for*/fold
          ([sum 0])
          ([a grit]
           [b grit]
           #:when (and
                   (< a b)
                   ))
    
    (define dist (- b a))
    (define y1 (* sl
                  (- dist
                     (* (quotient dist sl) sl))))
    
    (when
        (and
         (and
          (member y1 grit)
          (member (+ y1 dist) grit))
         (and
          (> y1 b)
          (> y1 a)
          ))
      (set! sum (+ sum 1))
      (display (list a b y1 (+ y1 dist)))
      (display "\n")
      )
    sum
    ))

(define ex "
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#")

(define ex2 "
....#..
.......
#......
.......
......#
.......
..#....")

(define ex3 "
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..")

;; (define (squares2 a)
;;   (define grid (mat-indexes-of a #\#))
;;   (define (d x1 x2)(- (cdr x2) (cdr x1))
;;     (cons (+ (- (cdr x2) (cdr x1)) (car x1))
;;           (+ (- (car x1) (car x2)) (cdr x1))))
;;   (define (e x1 x2)
;;     (cons ()))
;;   (for/list ([b grid])
;;     (for/list ([c grid])
;;       )))

;; (aoc-submit (find-session) 2026 3 2 (squares aoc-input))

