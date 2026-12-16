; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_55_rank () Int)
(declare-fun invalue_32_rank () Int)
(declare-fun invalue_30_rank () Int)
(declare-fun invalue_7_rank () Int)
(assert
 (let (($x44 (>= invalue_55_rank 0)))
 (let (($x16 (>= invalue_32_rank 0)))
 (let (($x25 (>= invalue_30_rank 0)))
 (let (($x9 (>= invalue_7_rank 0)))
 (and $x9 (not (<= 37 invalue_7_rank)) $x25 (not (<= 37 invalue_30_rank)) $x16 (not (<= 37 invalue_32_rank)) $x44 (not (<= 37 invalue_55_rank))))))))
(assert
 false)
(check-sat)
