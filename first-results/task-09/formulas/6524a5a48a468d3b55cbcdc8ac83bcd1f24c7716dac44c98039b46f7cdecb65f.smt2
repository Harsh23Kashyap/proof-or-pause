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
 (let (($x81 (not (= invalue_4_rank invalue_9_rank))))
(let (($x113 (>= invalue_7 (- 1))))
(let (($x118 (not $x113)))
(let (($x114 (>= invalue_2 (- 1))))
(let (($x24 (not $x114)))
(or (and $x114 $x118 $x81) (and $x113 $x24 $x81) (and $x24 $x118 $x81))))))))
(check-sat)
