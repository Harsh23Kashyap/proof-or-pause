; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x81 (not (= invalue_4_rank invalue_9_rank))))
(let (($x109 (<= 10 invalue_9_rank)))
(let (($x76 (not $x109)))
(let (($x113 (<= 10 invalue_4_rank)))
(or (and $x109 (not $x113) $x81) (and (not $x113) $x76 $x81) (and $x113 $x76 $x81)))))))
(check-sat)
