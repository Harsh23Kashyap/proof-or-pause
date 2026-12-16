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
(let (($x85 (>= 4 invalue_9_rank)))
(let (($x97 (<= invalue_4_rank 4)))
(let (($x87 (not $x97)))
(let (($x99 (>= 4 invalue_4_rank)))
(let (($x94 (<= invalue_9_rank 4)))
(let (($x86 (not $x94)))
(or (and $x99 $x85 $x92) (and $x86 $x99 $x92) (and $x87 $x85 $x92))))))))))
(check-sat)
