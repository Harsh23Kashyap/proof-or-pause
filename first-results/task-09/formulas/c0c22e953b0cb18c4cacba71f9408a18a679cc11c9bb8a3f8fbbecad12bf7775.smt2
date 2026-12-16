; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x96 (not (= invalue_4_rank invalue_9_rank))))
(let (($x111 (<= 11 invalue_4_rank)))
(let (($x29 (not $x111)))
(let (($x78 (<= 11 invalue_9_rank)))
(or (and $x29 (not $x78) $x96) (and $x111 (not $x78) $x96) (and $x78 $x29 $x96)))))))
(check-sat)
