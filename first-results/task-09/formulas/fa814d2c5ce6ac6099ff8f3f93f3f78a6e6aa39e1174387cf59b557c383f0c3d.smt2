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
(let (($x29 (<= 4 invalue_9_rank)))
(let (($x90 (not $x29)))
(let (($x76 (<= 4 invalue_4_rank)))
(or (and (not $x76) $x90 $x72) (and $x29 (not $x76) $x72) (and $x76 $x90 $x72)))))))
(check-sat)
