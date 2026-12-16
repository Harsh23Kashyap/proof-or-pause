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
(let (($x58 (<= 11 invalue_9_rank)))
(let (($x77 (not $x58)))
(let (($x83 (<= 11 invalue_4_rank)))
(let (($x75 (not $x83)))
(or (and $x83 $x77 $x54) (and $x58 $x75 $x54) (and $x75 $x77 $x54))))))))
(check-sat)
