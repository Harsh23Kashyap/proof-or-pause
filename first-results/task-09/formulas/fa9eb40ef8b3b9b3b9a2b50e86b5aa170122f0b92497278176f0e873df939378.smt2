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
(let (($x116 (>= 4 invalue_9_rank)))
(let (($x123 (<= invalue_4_rank 4)))
(let (($x88 (not $x123)))
(let (($x46 (>= 4 invalue_4_rank)))
(let (($x110 (<= invalue_9_rank 4)))
(let (($x54 (not $x110)))
(or (and $x46 $x116 $x72) (and $x54 $x46 $x72) (and $x88 $x116 $x72))))))))))
(check-sat)
