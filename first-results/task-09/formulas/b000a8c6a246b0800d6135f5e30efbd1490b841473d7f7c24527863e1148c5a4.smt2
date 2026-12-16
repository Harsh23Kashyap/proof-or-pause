; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x113 (not (= invalue_4_rank invalue_9_rank))))
(let (($x76 (>= 10 invalue_4_rank)))
(let (($x96 (<= invalue_9_rank 10)))
(let (($x33 (not $x96)))
(let (($x89 (>= 10 invalue_9_rank)))
(let (($x67 (<= invalue_4_rank 10)))
(let (($x27 (not $x67)))
(or (and $x76 $x89 $x113) (and $x27 $x89 $x113) (and $x33 $x76 $x113))))))))))
(check-sat)
