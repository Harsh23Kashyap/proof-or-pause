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
 (let (($x94 (not (= invalue_4_rank invalue_9_rank))))
(let (($x33 (<= invalue_7 100)))
(let (($x74 (not $x33)))
(let (($x78 (<= invalue_2 100)))
(let (($x72 (not $x78)))
(or (and $x33 $x72 $x94) (and $x78 $x74 $x94) (and $x72 $x74 $x94))))))))
(check-sat)
