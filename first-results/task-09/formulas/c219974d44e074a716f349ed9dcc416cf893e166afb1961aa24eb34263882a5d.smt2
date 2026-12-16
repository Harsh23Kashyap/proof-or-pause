; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(declare-fun invalue_2 () Int)
(declare-fun invalue_7 () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x96 (not (= invalue_4_rank invalue_9_rank))))
(let (($x25 (<= 100 invalue_2)))
(or (and $x25 (<= 100 invalue_7) $x96) (and (not $x25) (<= 100 invalue_7) $x96) (and (not (<= 100 invalue_7)) $x25 $x96)))))
(check-sat)
