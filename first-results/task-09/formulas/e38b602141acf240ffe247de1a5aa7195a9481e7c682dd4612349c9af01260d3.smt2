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
(let (($x72 (>= invalue_7 (- 500))))
(let (($x29 (not $x72)))
(let (($x77 (>= invalue_2 (- 500))))
(let (($x68 (not $x77)))
(or (and $x77 $x29 $x96) (and $x72 $x68 $x96) (and $x68 $x29 $x96))))))))
(check-sat)
