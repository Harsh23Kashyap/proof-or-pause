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
(let (($x16 (>= 10 invalue_9_rank)))
(let (($x99 (<= invalue_4_rank 10)))
(let (($x95 (not $x99)))
(let (($x100 (>= 10 invalue_4_rank)))
(let (($x81 (<= invalue_9_rank 10)))
(let (($x88 (not $x81)))
(or (and $x88 $x100 $x92) (and $x100 $x16 $x92) (and $x95 $x16 $x92))))))))))
(check-sat)
