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
(let (($x58 (= invalue_9_rank invalue_4_rank)))
(let (($x64 (not (<= invalue_4_rank invalue_9_rank))))
(let (($x94 (not $x58)))
(let (($x114 (or $x92 $x94 (not (= invalue_7 invalue_2)) (not (= invalue_2 invalue_7)))))
(or (and $x64 $x94 $x92 $x114) (and $x64 $x58 $x92))))))))
(check-sat)
