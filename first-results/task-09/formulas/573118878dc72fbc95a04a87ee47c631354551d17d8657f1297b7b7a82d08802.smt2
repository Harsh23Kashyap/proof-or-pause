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
 (let (($x81 (not (= invalue_4_rank invalue_9_rank))))
(let (($x69 (>= invalue_2 (- 1))))
(let (($x92 (not $x69)))
(let (($x97 (>= invalue_7 (- 1))))
(or (and $x69 (not $x97) $x81) (and $x92 (not $x97) $x81) (and $x97 $x92 $x81)))))))
(check-sat)
