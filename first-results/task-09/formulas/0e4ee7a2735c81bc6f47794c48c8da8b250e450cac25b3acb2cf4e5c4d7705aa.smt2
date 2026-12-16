; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_2 () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x54 (not (= invalue_4_rank invalue_9_rank))))
(let (($x72 (<= invalue_7 999)))
(let (($x90 (not $x72)))
(let (($x29 (<= invalue_2 999)))
(let (($x36 (not $x29)))
(or (and $x29 $x90 $x54) (and $x72 $x36 $x54) (and $x36 $x90 $x54))))))))
(check-sat)
