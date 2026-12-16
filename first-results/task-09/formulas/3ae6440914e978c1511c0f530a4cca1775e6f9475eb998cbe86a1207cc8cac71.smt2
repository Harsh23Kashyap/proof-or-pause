; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_2 () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x92 (not (= invalue_4_rank invalue_9_rank))))
(let (($x98 (>= invalue_7 (- 100))))
(let (($x109 (not $x98)))
(let (($x110 (>= invalue_2 (- 100))))
(or (and (not $x110) $x109 $x92) (and $x98 (not $x110) $x92) (and $x110 $x109 $x92)))))))
(check-sat)
