; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x92 (not (= invalue_4_rank invalue_9_rank))))
(let (($x104 (<= 13 invalue_4_rank)))
(let (($x102 (not $x104)))
(let (($x57 (<= 13 invalue_9_rank)))
(or (and $x102 (not $x57) $x92) (and $x104 (not $x57) $x92) (and $x57 $x102 $x92)))))))
(check-sat)
