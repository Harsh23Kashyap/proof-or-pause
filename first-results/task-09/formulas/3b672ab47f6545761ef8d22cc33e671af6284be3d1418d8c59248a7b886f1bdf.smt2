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
(let (($x59 (<= invalue_2 (- 20))))
(or (and (not $x59) (<= invalue_7 (- 20)) $x92) (and $x59 (<= invalue_7 (- 20)) $x92) (and (not (<= invalue_7 (- 20))) $x59 $x92)))))
(check-sat)
