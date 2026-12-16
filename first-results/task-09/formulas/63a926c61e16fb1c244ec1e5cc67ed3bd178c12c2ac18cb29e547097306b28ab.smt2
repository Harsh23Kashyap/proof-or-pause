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
(let (($x27 (<= 13 invalue_4_rank)))
(let (($x91 (not $x27)))
(let (($x46 (<= 13 invalue_9_rank)))
(or (and $x91 (not $x46) $x81) (and $x27 (not $x46) $x81) (and $x46 $x91 $x81)))))))
(check-sat)
