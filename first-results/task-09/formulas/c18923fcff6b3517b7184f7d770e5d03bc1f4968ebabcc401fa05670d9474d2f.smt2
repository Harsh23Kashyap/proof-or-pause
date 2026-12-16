; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x96 (not (= invalue_4_rank invalue_9_rank))))
(let (($x57 (>= 0 invalue_9_rank)))
(let (($x101 (<= invalue_4_rank 0)))
(let (($x73 (not $x101)))
(let (($x52 (>= 0 invalue_4_rank)))
(let (($x104 (<= invalue_9_rank 0)))
(let (($x68 (not $x104)))
(or (and $x52 $x57 $x96) (and $x68 $x52 $x96) (and $x73 $x57 $x96))))))))))
(check-sat)
