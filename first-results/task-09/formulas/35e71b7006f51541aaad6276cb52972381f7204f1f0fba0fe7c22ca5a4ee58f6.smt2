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
(let (($x36 (>= 13 invalue_9_rank)))
(let (($x32 (>= 13 invalue_4_rank)))
(or (and (not (<= invalue_9_rank 13)) $x32 $x92) (and (not (<= invalue_4_rank 13)) $x36 $x92) (and $x32 $x36 $x92))))))
(check-sat)
