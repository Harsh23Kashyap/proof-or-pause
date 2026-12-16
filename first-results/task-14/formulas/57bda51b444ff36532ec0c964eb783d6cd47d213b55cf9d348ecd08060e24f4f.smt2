; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_12_rank () Int)
(declare-fun invalue_10_rank () Int)
(declare-fun invalue_8_rank () Int)
(declare-fun invalue_6_rank () Int)
(declare-fun invalue_4_rank () Int)
(declare-fun invalue_2_rank () Int)
(assert
 (let (($x20 (>= invalue_12_rank 0)))
 (let (($x28 (>= invalue_10_rank 0)))
 (let (($x21 (>= invalue_8_rank 0)))
 (let (($x9 (>= invalue_6_rank 0)))
 (let (($x15 (>= invalue_4_rank 0)))
 (let (($x7 (>= invalue_2_rank 0)))
 (and $x7 (not (<= 26 invalue_2_rank)) $x15 (not (<= 26 invalue_4_rank)) $x9 (not (<= 26 invalue_6_rank)) $x21 (not (<= 26 invalue_8_rank)) $x28 (not (<= 26 invalue_10_rank)) $x20 (not (<= 26 invalue_12_rank))))))))))
(assert
 false)
(check-sat)
