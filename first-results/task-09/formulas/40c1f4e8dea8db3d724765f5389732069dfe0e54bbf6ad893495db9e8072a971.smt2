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
(let (($x86 (<= 4 invalue_9_rank)))
(let (($x75 (not $x86)))
(let (($x95 (<= 4 invalue_4_rank)))
(let (($x109 (not $x95)))
(or (and $x95 $x75 $x92) (and $x86 $x109 $x92) (and $x109 $x75 $x92))))))))
(check-sat)
