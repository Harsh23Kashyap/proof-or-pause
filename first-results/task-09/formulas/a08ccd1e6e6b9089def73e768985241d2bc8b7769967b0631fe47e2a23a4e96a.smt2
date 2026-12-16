; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(declare-fun invalue_2 () Int)
(declare-fun invalue_7 () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x113 (not (= invalue_4_rank invalue_9_rank))))
(let (($x46 (<= invalue_2 (- 1))))
(or (and $x46 (<= invalue_7 (- 1)) $x113) (and (not $x46) (<= invalue_7 (- 1)) $x113) (and (not (<= invalue_7 (- 1))) $x46 $x113)))))
(check-sat)
