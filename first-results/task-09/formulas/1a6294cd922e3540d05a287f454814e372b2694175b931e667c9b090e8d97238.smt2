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
(let (($x52 (>= invalue_7 (- 20))))
(let (($x29 (not $x52)))
(let (($x24 (>= invalue_2 (- 20))))
(or (and $x52 (not $x24) $x92) (and (not $x24) $x29 $x92) (and $x24 $x29 $x92)))))))
(check-sat)
