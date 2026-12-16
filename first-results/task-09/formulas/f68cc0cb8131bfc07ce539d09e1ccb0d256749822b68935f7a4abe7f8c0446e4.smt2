; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x72 (not (= invalue_4_rank invalue_9_rank))))
(let (($x91 (>= 11 invalue_4_rank)))
(let (($x46 (<= invalue_9_rank 11)))
(let (($x116 (not $x46)))
(let (($x29 (>= 11 invalue_9_rank)))
(let (($x81 (<= invalue_4_rank 11)))
(let (($x68 (not $x81)))
(or (and $x68 $x29 $x72) (and $x91 $x29 $x72) (and $x116 $x91 $x72))))))))))
(check-sat)
