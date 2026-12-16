; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x54 (not (= invalue_4_rank invalue_9_rank))))
(let (($x69 (<= 10 invalue_4_rank)))
(let (($x56 (not $x69)))
(let (($x95 (<= 10 invalue_9_rank)))
(or (and $x69 (not $x95) $x54) (and $x56 (not $x95) $x54) (and $x95 $x56 $x54)))))))
(check-sat)
