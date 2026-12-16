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
(let (($x112 (<= invalue_2 100)))
(let (($x68 (not $x112)))
(let (($x24 (<= invalue_7 100)))
(or (and $x68 (not $x24) $x113) (and $x112 (not $x24) $x113) (and $x24 $x68 $x113)))))))
(check-sat)
