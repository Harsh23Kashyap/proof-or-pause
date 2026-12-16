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
 (let (($x25 (= invalue_9_rank invalue_4_rank)))
(let (($x108 (not $x25)))
(let (($x92 (not (= invalue_4_rank invalue_9_rank))))
(let (($x58 (or (not (= invalue_2 invalue_7)) $x92 $x108 (not (= invalue_7 invalue_2)))))
(let (($x67 (not (<= invalue_4_rank invalue_9_rank))))
(or (and $x67 $x25 $x92) (and $x67 $x108 $x92 $x58))))))))
(check-sat)
