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
 (let (($x92 (not (= invalue_4_rank invalue_9_rank))))
(let (($x84 (>= invalue_7 (- 1000))))
(let (($x78 (not $x84)))
(let (($x81 (>= invalue_2 (- 1000))))
(let (($x36 (not $x81)))
(or (and $x84 $x36 $x92) (and $x81 $x78 $x92) (and $x36 $x78 $x92))))))))
(check-sat)
