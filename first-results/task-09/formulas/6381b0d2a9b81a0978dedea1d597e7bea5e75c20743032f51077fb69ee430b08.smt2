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
 (let (($x81 (not (= invalue_4_rank invalue_9_rank))))
(let (($x113 (<= invalue_2 (- 500))))
(or (and $x113 (<= invalue_7 (- 500)) $x81) (and (not $x113) (<= invalue_7 (- 500)) $x81) (and (not (<= invalue_7 (- 500))) $x113 $x81)))))
(check-sat)
