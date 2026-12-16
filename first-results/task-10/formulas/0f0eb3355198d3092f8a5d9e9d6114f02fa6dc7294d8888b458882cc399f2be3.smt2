; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7_rank () Int)
(declare-fun inkey_4_rank () Int)
(declare-fun inkey_2_rank () Int)
(declare-fun invalue_3_rank () Int)
(assert
 (let (($x27 (>= invalue_7_rank 0)))
 (let (($x25 (not (= inkey_2_rank inkey_4_rank))))
 (let (($x11 (>= inkey_4_rank 0)))
 (let (($x17 (>= invalue_3_rank 0)))
 (let (($x9 (>= inkey_2_rank 0)))
 (and $x9 (not (<= 37 inkey_2_rank)) $x17 (not (<= 37 invalue_3_rank)) $x11 (not (<= 37 inkey_4_rank)) $x25 $x27 (not (<= 37 invalue_7_rank)))))))))
(assert
 (or (and (= 24 inkey_4_rank) (= 24 inkey_2_rank)) (and (= 24 inkey_2_rank) (= 24 inkey_4_rank))))
(check-sat)
