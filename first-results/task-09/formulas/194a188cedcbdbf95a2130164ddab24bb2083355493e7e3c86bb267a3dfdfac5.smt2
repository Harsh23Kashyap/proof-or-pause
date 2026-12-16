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
(let (($x77 (>= invalue_7 1)))
(let (($x91 (not $x77)))
(let (($x16 (>= invalue_2 1)))
(let (($x86 (not $x16)))
(or (and $x16 $x91 $x92) (and $x77 $x86 $x92) (and $x86 $x91 $x92))))))))
(check-sat)
