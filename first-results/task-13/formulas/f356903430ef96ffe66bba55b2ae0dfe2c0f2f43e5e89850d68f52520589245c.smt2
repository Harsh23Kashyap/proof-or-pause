; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x96 (<= invalue_7 2)))
(let (($x36 (<= invalue_3 2)))
(let (($x47 (not $x36)))
(let (($x122 (and $x47 $x96 (or (not (= 0 invalue_5)) (not (= 0 invalue_7))))))
(let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x86 (not $x96)))
(let (($x39 (and $x36 $x96)))
(or $x39 (and $x86 $x36 $x116) $x122)))))))))
(check-sat)
