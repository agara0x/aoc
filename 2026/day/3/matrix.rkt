#lang racket

(define ex1 '((1 2 3)(4 5 6)))

(define (mat-rows a)
  (length a))

(define (mat-cols a)
  (length (car a)))

(define (mat-ref a y x)
  (list-ref (list-ref a y) x))

(define (mat-add a b)
  (map (λ (l n)
         (map + l n))
       a b))

(define (mat-scale a b)
  (for/list ([row b])
    (map (λ (x) (* a x)) row)
    ))

(define (mat-sub a b)
  (map (λ (l n)
         (map (λ (x y)
                (+ x (* y -1)))
              l n))
       a b))

(define (mat-indexes-of a f)
  (append*
   (for/list ([x a]
         [i (in-naturals)]
         #:when (member f x))
     (map (λ(a) (cons i a)) (indexes-of x f)))))

(define (mat-transpose m)
  (for/list ([n (mat-cols m)])
    (for/list ([i m])
      (list-ref i n))))

(define (dot a b)
  (apply + (map * a b)))

(define (mat-vec a b)
  (for/list ([row a])
    (dot row b)))

(define swap   '((0 1) (1 0)))
(define double '((2 0) (0 2)))
(define sum-copy '((1 1) (1 0)))
(define sum-copy-swap '((1 0) (1 1)))
(define swap-sum-copy '((1 1) (0 1)))

(define (mat-identity n)
  (for/list ([i n])
    (for/list ([j n])
      (if (= i j) 1 0))))

(define (mat-mul b a)
  (let ([cols (mat-cols b)]
        [rows (mat-rows a)])
  (cond [(not (= cols rows))
   (error 'mat-mul "shape mismatch: ~a columns in b, ~a rows in a" cols rows)]))
  (mat-transpose
   (for/list ([col (mat-transpose a)])
     (mat-vec b col))))

(define three-out '((1 0) (0 1) (1 1)))
(define sum-all   '((1 1 1)))

(define halve '((1/2 0) (0 1/2)))
