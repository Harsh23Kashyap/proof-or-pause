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
 (let (($x96 (not (= invalue_4_rank invalue_9_rank))))
(let (($x111 (<= invalue_7 100)))
(let (($x68 (not $x111)))
(let (($x69 (<= invalue_2 100)))
(or (and (not $x69) $x68 $x96) (and $x111 (not $x69) $x96) (and $x69 $x68 $x96)))))))
(check-sat)
