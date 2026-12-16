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
(let (($x30 (<= invalue_7 999)))
(let (($x27 (not $x30)))
(let (($x115 (<= invalue_2 999)))
(or (and $x30 (not $x115) $x81) (and (not $x115) $x27 $x81) (and $x115 $x27 $x81)))))))
(check-sat)
