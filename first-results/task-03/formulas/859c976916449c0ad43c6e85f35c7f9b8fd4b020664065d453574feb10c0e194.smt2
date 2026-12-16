; benchmark generated from python API
(set-info :status unknown)
(declare-fun inkey_2_rank () Int)
(declare-fun inkey_0_rank () Int)
(declare-fun invalue_3_rank () Int)
(declare-fun invalue_1_rank () Int)
(assert
 (let (($x29 (not (= inkey_0_rank inkey_2_rank))))
 (let (($x16 (>= invalue_3_rank 0)))
 (let (($x9 (>= inkey_2_rank 0)))
 (let (($x15 (>= invalue_1_rank 0)))
 (let (($x7 (>= inkey_0_rank 0)))
 (and $x7 (not (<= 32 inkey_0_rank)) $x15 (not (<= 32 invalue_1_rank)) $x9 (not (<= 32 inkey_2_rank)) $x16 (not (<= 32 invalue_3_rank)) $x29)))))))
(assert
 (or (and (<= 17 inkey_0_rank) (not (<= 17 inkey_2_rank))) (and (<= 17 inkey_2_rank) (not (<= 17 inkey_0_rank))) (and (not (<= 17 inkey_0_rank)) (not (<= 17 inkey_2_rank)))))
(check-sat)
