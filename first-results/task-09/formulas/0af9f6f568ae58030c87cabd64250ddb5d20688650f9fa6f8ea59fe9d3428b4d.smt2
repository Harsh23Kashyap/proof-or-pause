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
(let (($x36 (>= 4 invalue_4_rank)))
(let (($x38 (<= invalue_9_rank 4)))
(let (($x70 (not $x38)))
(let (($x59 (>= 4 invalue_9_rank)))
(let (($x67 (<= invalue_4_rank 4)))
(let (($x29 (not $x67)))
(or (and $x29 $x59 $x54) (and $x36 $x59 $x54) (and $x70 $x36 $x54))))))))))
(check-sat)
