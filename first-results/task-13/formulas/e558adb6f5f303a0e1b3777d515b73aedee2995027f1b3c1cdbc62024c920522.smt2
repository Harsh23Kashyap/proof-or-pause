; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x59 (>= invalue_5 (- 1))))
(let (($x122 (not $x59)))
(let (($x90 (>= invalue_1 (- 1))))
(let (($x63 (not $x90)))
(let (($x96 (and $x63 $x122)))
(let (($x52 (and $x90 $x122 (or (not (= 0 invalue_7)) (not (= 0 invalue_5))))))
(let (($x24 (and $x59 $x63 (or (not (= 0 invalue_3)) (not (= 0 invalue_1))))))
(or $x24 $x52 $x96)))))))))
(check-sat)
