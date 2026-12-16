; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(assert
 true)
(assert
 (let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x91 (<= invalue_3 (- 999))))
(let (($x109 (<= invalue_7 (- 999))))
(let (($x69 (not $x109)))
(let (($x105 (and $x91 $x109)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x77 (not $x91)))
(or (and $x77 $x109 $x63) $x105 (and $x69 $x91 $x97))))))))))
(check-sat)
