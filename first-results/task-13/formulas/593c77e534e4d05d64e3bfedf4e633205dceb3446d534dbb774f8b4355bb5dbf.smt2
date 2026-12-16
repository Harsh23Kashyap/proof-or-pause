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
(let (($x12 (<= invalue_7 50)))
(let (($x67 (not $x12)))
(let (($x79 (<= invalue_3 50)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x11 (not $x79)))
(let (($x72 (and $x11 $x67)))
(or $x72 (and $x12 $x11 $x97) (and $x79 $x67 $x63))))))))))
(check-sat)
