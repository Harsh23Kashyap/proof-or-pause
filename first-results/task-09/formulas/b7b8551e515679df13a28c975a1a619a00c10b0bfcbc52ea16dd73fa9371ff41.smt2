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
 (let (($x96 (not (= invalue_4_rank invalue_9_rank))))
(let (($x52 (>= invalue_7 (- 20))))
(let (($x102 (not $x52)))
(let (($x81 (>= invalue_2 (- 20))))
(let (($x36 (not $x81)))
(or (and $x52 $x36 $x96) (and $x81 $x102 $x96) (and $x36 $x102 $x96))))))))
(check-sat)
