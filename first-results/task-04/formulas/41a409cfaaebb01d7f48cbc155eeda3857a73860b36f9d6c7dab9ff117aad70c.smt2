; benchmark generated from python API
(set-info :status unknown)
(declare-fun inkey_5_rank () Int)
(declare-fun inkey_3_rank () Int)
(declare-fun invalue_1_rank () Int)
(declare-fun invalue_6 () Int)
(declare-fun invalue_4 () Int)
(assert
 (let (($x27 (not (= inkey_3_rank inkey_5_rank))))
 (let (($x17 (>= inkey_5_rank 0)))
 (let (($x11 (>= inkey_3_rank 0)))
 (let (($x8 (>= invalue_1_rank 0)))
 (and $x8 (not (<= 18 invalue_1_rank)) $x11 (not (<= 18 inkey_3_rank)) $x17 (not (<= 18 inkey_5_rank)) $x27))))))
(assert
 (let (($x110 (not (= invalue_4 invalue_6))))
(let (($x31 (= 12 inkey_5_rank)))
(let (($x15 (= 12 inkey_3_rank)))
(or (and $x31 $x15 (not (= invalue_6 invalue_4))) (and $x15 $x31 $x110))))))
(check-sat)
