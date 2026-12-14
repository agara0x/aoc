#lang racket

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


