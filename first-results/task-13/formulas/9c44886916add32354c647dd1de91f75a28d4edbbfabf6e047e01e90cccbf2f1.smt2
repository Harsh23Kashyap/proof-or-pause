; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x58 (>= invalue_7 (- 1))))
(let (($x114 (not $x58)))
(let (($x76 (>= invalue_3 (- 1))))
(let (($x60 (not $x76)))
(let (($x88 (and $x60 $x114)))
(let (($x67 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x58 $x60 $x97) (and $x76 $x114 $x67) $x88)))))))))
(check-sat)
