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
(let (($x68 (>= 4 invalue_4_rank)))
(let (($x89 (<= invalue_9_rank 4)))
(let (($x75 (not $x89)))
(let (($x32 (>= 4 invalue_9_rank)))
(let (($x65 (<= invalue_4_rank 4)))
(let (($x85 (not $x65)))
(or (and $x85 $x32 $x81) (and $x68 $x32 $x81) (and $x75 $x68 $x81))))))))))
(check-sat)
