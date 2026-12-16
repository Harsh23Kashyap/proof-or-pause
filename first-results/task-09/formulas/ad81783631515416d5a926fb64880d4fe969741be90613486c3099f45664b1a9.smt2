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
 (let (($x113 (not (= invalue_4_rank invalue_9_rank))))
(let (($x52 (>= invalue_7 (- 500))))
(let (($x27 (not $x52)))
(let (($x30 (>= invalue_2 (- 500))))
(let (($x76 (not $x30)))
(or (and $x30 $x27 $x113) (and $x52 $x76 $x113) (and $x76 $x27 $x113))))))))
(check-sat)
