; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x67 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x93 (>= invalue_5 (- 1))))
(let (($x10 (not $x93)))
(let (($x82 (>= invalue_1 (- 1))))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x47 (not $x82)))
(let (($x70 (and $x47 $x10)))
(or $x70 (and $x93 $x47 $x97) (and $x82 $x10 $x67))))))))))
(check-sat)
