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
(let (($x36 (>= invalue_7 (- 100))))
(let (($x102 (not $x36)))
(let (($x16 (>= invalue_2 (- 100))))
(let (($x106 (not $x16)))
(or (and $x16 $x102 $x92) (and $x36 $x106 $x92) (and $x106 $x102 $x92))))))))
(check-sat)
