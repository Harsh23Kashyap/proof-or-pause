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
(let (($x73 (>= invalue_2 0)))
(let (($x58 (not $x73)))
(let (($x70 (>= invalue_7 0)))
(or (and $x73 (not $x70) $x96) (and $x58 (not $x70) $x96) (and $x70 $x58 $x96)))))))
(check-sat)
