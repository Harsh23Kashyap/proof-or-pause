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
 (let (($x92 (not (= invalue_4_rank invalue_9_rank))))
(let (($x64 (>= invalue_2 (- 999))))
(let (($x54 (not $x64)))
(let (($x102 (>= invalue_7 (- 999))))
(or (and $x54 (not $x102) $x92) (and $x64 (not $x102) $x92) (and $x102 $x54 $x92)))))))
(check-sat)
