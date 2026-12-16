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
(let (($x65 (<= 13 invalue_4_rank)))
(let (($x38 (not $x65)))
(let (($x73 (<= 13 invalue_9_rank)))
(or (and $x38 (not $x73) $x113) (and $x65 (not $x73) $x113) (and $x73 $x38 $x113)))))))
(check-sat)
