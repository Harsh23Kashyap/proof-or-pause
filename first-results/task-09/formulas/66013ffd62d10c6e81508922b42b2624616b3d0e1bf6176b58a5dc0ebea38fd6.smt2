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
(let (($x76 (>= 11 invalue_4_rank)))
(let (($x46 (<= invalue_9_rank 11)))
(let (($x84 (not $x46)))
(let (($x30 (>= 11 invalue_9_rank)))
(let (($x115 (<= invalue_4_rank 11)))
(let (($x106 (not $x115)))
(or (and $x106 $x30 $x81) (and $x76 $x30 $x81) (and $x84 $x76 $x81))))))))))
(check-sat)
