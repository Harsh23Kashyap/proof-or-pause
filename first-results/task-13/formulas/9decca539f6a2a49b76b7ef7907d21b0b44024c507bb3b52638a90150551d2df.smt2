; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x67 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x47 (>= invalue_7 2)))
(let (($x13 (not $x47)))
(let (($x57 (>= invalue_3 2)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x14 (not $x57)))
(let (($x64 (and $x14 $x13)))
(or $x64 (and $x47 $x14 $x97) (and $x57 $x13 $x67))))))))))
(check-sat)
