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
(let (($x76 (>= 4 invalue_4_rank)))
(let (($x85 (<= invalue_9_rank 4)))
(let (($x84 (not $x85)))
(let (($x83 (>= 4 invalue_9_rank)))
(let (($x68 (<= invalue_4_rank 4)))
(let (($x77 (not $x68)))
(or (and $x77 $x83 $x113) (and $x76 $x83 $x113) (and $x84 $x76 $x113))))))))))
(check-sat)
