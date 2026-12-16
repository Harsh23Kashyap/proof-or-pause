; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x70 (>= invalue_7 (- 1000))))
(let (($x108 (not $x70)))
(let (($x101 (>= invalue_3 (- 1000))))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x20 (not $x101)))
(let (($x58 (and $x20 $x108)))
(or $x58 (and $x70 $x20 $x97) (and $x101 $x108 $x63))))))))))
(check-sat)
