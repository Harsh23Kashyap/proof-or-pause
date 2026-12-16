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
(let (($x46 (>= 11 invalue_9_rank)))
(let (($x27 (<= invalue_4_rank 11)))
(let (($x87 (not $x27)))
(let (($x85 (>= 11 invalue_4_rank)))
(let (($x68 (<= invalue_9_rank 11)))
(let (($x91 (not $x68)))
(or (and $x91 $x85 $x81) (and $x85 $x46 $x81) (and $x87 $x46 $x81))))))))))
(check-sat)
