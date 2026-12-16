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
(let (($x29 (>= 10 invalue_9_rank)))
(let (($x91 (<= invalue_4_rank 10)))
(let (($x46 (not $x91)))
(let (($x32 (>= 10 invalue_4_rank)))
(let (($x104 (<= invalue_9_rank 10)))
(let (($x64 (not $x104)))
(or (and $x64 $x32 $x72) (and $x32 $x29 $x72) (and $x46 $x29 $x72))))))))))
(check-sat)
