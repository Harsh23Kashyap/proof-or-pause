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
(let (($x72 (<= invalue_7 100)))
(let (($x105 (not $x72)))
(let (($x37 (<= invalue_3 100)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x100 (not $x37)))
(let (($x24 (and $x100 $x105)))
(or $x24 (and $x72 $x100 $x97) (and $x37 $x105 $x63))))))))))
(check-sat)
