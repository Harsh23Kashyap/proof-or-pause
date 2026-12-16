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
 (let (($x81 (not (= invalue_4_rank invalue_9_rank))))
(let (($x102 (= invalue_9_rank invalue_4_rank)))
(let (($x92 (not (<= invalue_4_rank invalue_9_rank))))
(let (($x16 (not $x102)))
(let (($x78 (or $x16 (not (= invalue_7 invalue_2)) $x81 (not (= invalue_2 invalue_7)))))
(or (and $x92 $x16 $x81 $x78) (and $x92 $x102 $x81))))))))
(check-sat)
