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
(let (($x25 (>= 11 invalue_9_rank)))
(let (($x76 (<= invalue_4_rank 11)))
(let (($x102 (not $x76)))
(let (($x72 (>= 11 invalue_4_rank)))
(let (($x57 (<= invalue_9_rank 11)))
(let (($x85 (not $x57)))
(or (and $x72 $x25 $x96) (and $x85 $x72 $x96) (and $x102 $x25 $x96))))))))))
(check-sat)
