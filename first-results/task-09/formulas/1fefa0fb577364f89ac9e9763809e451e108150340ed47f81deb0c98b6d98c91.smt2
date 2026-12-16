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
(let (($x58 (>= invalue_7 1)))
(let (($x29 (not $x58)))
(let (($x64 (>= invalue_2 1)))
(let (($x24 (not $x64)))
(or (and $x58 $x24 $x92) (and $x64 $x29 $x92) (and $x24 $x29 $x92))))))))
(check-sat)
