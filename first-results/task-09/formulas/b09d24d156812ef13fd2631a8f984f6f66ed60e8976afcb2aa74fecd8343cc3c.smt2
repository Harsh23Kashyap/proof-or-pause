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
(let (($x36 (<= invalue_7 (- 999))))
(or (and (not $x36) (<= invalue_2 (- 999)) $x113) (and (<= invalue_2 (- 999)) $x36 $x113) (and (not (<= invalue_2 (- 999))) $x36 $x113)))))
(check-sat)
