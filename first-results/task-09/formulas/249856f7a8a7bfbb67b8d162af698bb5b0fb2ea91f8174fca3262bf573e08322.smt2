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
 (let (($x92 (not (= invalue_4_rank invalue_9_rank))))
(let (($x69 (<= invalue_7 (- 1))))
(let (($x56 (<= invalue_2 (- 1))))
(or (and (not $x56) $x69 $x92) (and (not $x69) $x56 $x92) (and $x56 $x69 $x92))))))
(check-sat)
