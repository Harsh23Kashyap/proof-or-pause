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
(let (($x32 (<= 13 invalue_9_rank)))
(let (($x81 (not $x32)))
(let (($x63 (<= 13 invalue_4_rank)))
(or (and $x32 (not $x63) $x54) (and (not $x63) $x81 $x54) (and $x63 $x81 $x54)))))))
(check-sat)
