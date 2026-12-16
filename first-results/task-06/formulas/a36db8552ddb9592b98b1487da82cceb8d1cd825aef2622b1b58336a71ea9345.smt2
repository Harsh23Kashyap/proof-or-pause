; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_6_rank () Int)
(declare-fun inkey_1_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x23 (>= invalue_6_rank 0)))
 (let (($x16 (>= invalue_4_rank 0)))
 (let (($x8 (>= inkey_1_rank 0)))
 (and $x8 (not (<= 28 inkey_1_rank)) $x16 (not (<= 28 invalue_4_rank)) (not (= 22 inkey_1_rank)) $x23 (not (<= 28 invalue_6_rank)))))))
(assert
 false)
(check-sat)
