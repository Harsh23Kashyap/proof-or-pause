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
(let (($x52 (>= 13 invalue_4_rank)))
(let (($x58 (<= invalue_9_rank 13)))
(let (($x71 (not $x58)))
(let (($x74 (>= 13 invalue_9_rank)))
(let (($x46 (<= invalue_4_rank 13)))
(let (($x27 (not $x46)))
(or (and $x52 $x74 $x54) (and $x27 $x74 $x54) (and $x71 $x52 $x54))))))))))
(check-sat)
