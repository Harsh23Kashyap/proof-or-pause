; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x72 (not (= invalue_4_rank invalue_9_rank))))
(let (($x75 (<= 13 invalue_4_rank)))
(let (($x84 (not $x75)))
(let (($x24 (<= 13 invalue_9_rank)))
(or (and $x75 (not $x24) $x72) (and $x84 (not $x24) $x72) (and $x24 $x84 $x72)))))))
(check-sat)
