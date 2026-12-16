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
(let (($x72 (<= 11 invalue_9_rank)))
(let (($x24 (not $x72)))
(let (($x88 (<= 11 invalue_4_rank)))
(let (($x90 (not $x88)))
(or (and $x72 $x90 $x54) (and $x88 $x24 $x54) (and $x90 $x24 $x54))))))))
(check-sat)
