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
(let (($x68 (>= invalue_7 (- 20))))
(let (($x30 (not $x68)))
(let (($x32 (>= invalue_2 (- 20))))
(or (and (not $x32) $x30 $x94) (and $x68 (not $x32) $x94) (and $x32 $x30 $x94)))))))
(check-sat)
