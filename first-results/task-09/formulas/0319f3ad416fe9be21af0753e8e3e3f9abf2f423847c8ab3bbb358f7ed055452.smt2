; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x33 (not (= invalue_4_rank invalue_9_rank))))
(let (($x22 (>= 13 invalue_4_rank)))
(let (($x29 (<= invalue_9_rank 13)))
(let (($x30 (not $x29)))
(let (($x24 (>= 13 invalue_9_rank)))
(let (($x25 (<= invalue_4_rank 13)))
(let (($x27 (not $x25)))
(or (and $x22 $x24 $x33) (and $x27 $x24 $x33) (and $x30 $x22 $x33))))))))))
(check-sat)
