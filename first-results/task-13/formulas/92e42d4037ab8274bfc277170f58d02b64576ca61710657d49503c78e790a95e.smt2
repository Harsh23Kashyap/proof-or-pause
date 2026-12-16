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
(let (($x111 (<= invalue_5 (- 20))))
(let (($x86 (<= invalue_1 (- 20))))
(let (($x93 (not $x86)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x62 (not $x111)))
(let (($x64 (and $x86 $x111)))
(or $x64 (and $x62 $x86 $x97) (and $x93 $x111 $x67))))))))))
(check-sat)
