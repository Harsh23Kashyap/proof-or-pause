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
 (let (($x81 (not (= invalue_4_rank invalue_9_rank))))
(let (($x83 (>= invalue_2 (- 1))))
(let (($x99 (not $x83)))
(let (($x101 (>= invalue_7 (- 1))))
(or (and $x83 (not $x101) $x81) (and $x99 (not $x101) $x81) (and $x101 $x99 $x81)))))))
(check-sat)
