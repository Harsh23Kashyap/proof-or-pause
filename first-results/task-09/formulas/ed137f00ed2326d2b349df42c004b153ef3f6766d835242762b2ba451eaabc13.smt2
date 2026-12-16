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
 (let (($x94 (not (= invalue_4_rank invalue_9_rank))))
(let (($x108 (<= invalue_7 1000)))
(let (($x32 (not $x108)))
(let (($x88 (<= invalue_2 1000)))
(or (and (not $x88) $x32 $x94) (and $x108 (not $x88) $x94) (and $x88 $x32 $x94)))))))
(check-sat)
