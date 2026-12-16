; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x60 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x92 (<= invalue_5 (- 1))))
(let (($x115 (<= invalue_1 (- 1))))
(let (($x70 (not $x115)))
(let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x46 (not $x92)))
(let (($x36 (and $x115 $x92)))
(or $x36 (and $x46 $x115 $x116) (and $x70 $x92 $x60))))))))))
(check-sat)
