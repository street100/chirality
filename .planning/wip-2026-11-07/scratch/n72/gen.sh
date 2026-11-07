#!/usr/bin/env bash
# gen.sh <kernel> <N> <out.prog>
K=$1; N=$2; O=$3
hdr='(import "prelude/prelude")
(import "ports/stdio")
(import "ports/process")
(data P () (mk (x I64) (y I64)))'
case $K in
k1) body='(def k1 (-> I64 I64 I64)
  (lam (a i) (case (<i 0 i) (true (k1 (bxor (+ a i) 7) (- i 1))) (false a))))'
    call="(k1 n (* n $N))";;
k2) body='(def k2 (-> I64 (List I64) (List I64))
  (lam (i acc) (case (<i 0 i) (true (k2 (- i 1) (cons i acc))) (false acc))))
(def hd0 (-> (List I64) I64) (lam (l) (case l ((cons h t) h) (nil 0))))'
    call="(hd0 (k2 (* n $N) nil))";;
k3) body='(def k3 (-> I64 I64 I64)
  (lam (a i) (case (<i 0 i)
    (true (case (mk a i) ((mk x y) (k3 (+ (bxor x 3) y) (- i 1)))))
    (false a))))'
    call="(k3 n (* n $N))";;
k4) body='(def k4 (-> I64 I64 I64)
  (lam (a i) (case (<i 0 i)
    (true (k4 (bxor (+ (bxor (+ (bxor (+ a i) 7) i) 5) i) 3) (- i 1)))
    (false a))))'
    call="(k4 n (* n $N))";;
esac
cat > "$O" <<CH
$hdr
$body
(def compile-main (=> I64 I64)
  (lam (n0) (let ((n (bget (pack-u32 256) 1)))
    (let ((a0 (heap-allocated unit)))
      (let ((r $call))
        (let ((a1 (heap-allocated unit)))
          (let ((_ (put (str-cat "heap " (str-cat (i64->str (- a1 a0)) (str-cat " r " (str-cat (i64->str r) "\n")))))))
            0)))))))
CH
