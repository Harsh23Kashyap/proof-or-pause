; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x115 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x58 (<= invalue_7 999)))
(let (($x61 (not $x58)))
(let (($x91 (<= invalue_3 999)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x88 (not $x91)))
(let (($x67 (and $x88 $x61)))
(or $x67 (and $x58 $x88 $x97) (and $x91 $x61 $x115))))))))))
(check-sat)
