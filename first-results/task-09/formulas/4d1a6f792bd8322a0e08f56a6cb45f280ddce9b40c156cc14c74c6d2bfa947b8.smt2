; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_9_rank () Int)
(declare-fun invalue_4_rank () Int)
(assert
 (let (($x12 (>= invalue_9_rank 0)))
 (let (($x8 (>= invalue_4_rank 0)))
 (and $x8 (not (<= 24 invalue_4_rank)) $x12 (not (<= 24 invalue_9_rank))))))
(assert
 (let (($x102 (not (= invalue_4_rank invalue_9_rank))))
(let (($x58 (>= 13 invalue_9_rank)))
(let (($x67 (>= 13 invalue_4_rank)))
(or (and (not (<= invalue_9_rank 13)) $x67 $x102) (and (not (<= invalue_4_rank 13)) $x58 $x102) (and $x67 $x58 $x102))))))
(check-sat)
