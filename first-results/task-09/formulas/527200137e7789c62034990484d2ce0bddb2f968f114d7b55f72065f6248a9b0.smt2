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
 (let (($x102 (not (= invalue_4_rank invalue_9_rank))))
(let (($x91 (<= invalue_2 0)))
(or (and $x91 (<= invalue_7 0) $x102) (and (not $x91) (<= invalue_7 0) $x102) (and (not (<= invalue_7 0)) $x91 $x102)))))
(check-sat)
