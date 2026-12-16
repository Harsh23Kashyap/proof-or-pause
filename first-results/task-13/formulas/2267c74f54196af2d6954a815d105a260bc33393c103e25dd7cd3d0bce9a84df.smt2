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
(let (($x84 (>= invalue_3 (- 20))))
(let (($x109 (not $x84)))
(let (($x113 (>= invalue_7 (- 20))))
(let (($x64 (not $x113)))
(let (($x77 (and $x109 $x64)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(or (and $x84 $x64 $x63) $x77 (and $x113 $x109 $x97))))))))))
(check-sat)
