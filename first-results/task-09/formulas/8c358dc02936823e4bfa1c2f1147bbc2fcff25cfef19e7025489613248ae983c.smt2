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
(let (($x85 (>= 13 invalue_9_rank)))
(let (($x32 (<= invalue_4_rank 13)))
(let (($x68 (not $x32)))
(let (($x52 (>= 13 invalue_4_rank)))
(let (($x89 (<= invalue_9_rank 13)))
(let (($x75 (not $x89)))
(or (and $x52 $x85 $x113) (and $x75 $x52 $x113) (and $x68 $x85 $x113))))))))))
(check-sat)
