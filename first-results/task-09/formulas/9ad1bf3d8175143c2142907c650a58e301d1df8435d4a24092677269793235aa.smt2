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
 (let (($x113 (not (= invalue_4_rank invalue_9_rank))))
(let (($x101 (>= invalue_2 1)))
(let (($x114 (not $x101)))
(let (($x106 (>= invalue_7 1)))
(or (and $x114 (not $x106) $x113) (and $x101 (not $x106) $x113) (and $x106 $x114 $x113)))))))
(check-sat)
