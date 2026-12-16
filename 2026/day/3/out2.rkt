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

(define (d x1 x2)
    (cons (+ (- (cdr x2) (cdr x1)) (car x1))
          (+ (- (car x1) (car x2)) (cdr x1))))

(define (e x1 x2)
    (cons (+ (- (cdr x2) (cdr x1)) (car x2))
          (+ (- (car x1) (car x2)) (cdr x2))))

(define (f b a)
  (cons (abs (- (car b) (car a)))
        (abs (- (cdr a) (cdr b)))))

(define (squares2 a)
  (define grid (mat-indexes-of a #\#))
  (remove-duplicates
   ;; (sort
    (for*/list ([x1 grid]
                [x2 grid]
                #:do [(define x3 (d x1 x2))
                      (define x4 (e x1 x2))]
                #:when (and
                        (member x3 grid)
                        (member x4 grid))
                #:when (< (car x1) (car x2))
                ;; #:when (and
                ;;         (eq? (car (f x3 x2)) (cdr (f x4 x1)))
                ;;         (eq? (cdr (f x3 x2)) (car (f x4 x1))))
                )
      
      (sort
       (sort
        (list x1 x2 x3 x4)
        #:key car <)
       #:key cdr <))
    ;; #:key caar <)
   ))

;; (aoc-submit (find-session) 2026 3 2
;;             (length (squares2 aoc-input))
;;             )
2467
