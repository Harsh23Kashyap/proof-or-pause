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
(let (($x30 (>= 0 invalue_9_rank)))
(let (($x101 (>= 0 invalue_4_rank)))
(or (and (not (<= invalue_4_rank 0)) $x30 $x92) (and (not (<= invalue_9_rank 0)) $x101 $x92) (and $x101 $x30 $x92))))))
(check-sat)
