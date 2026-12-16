; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x58 (<= invalue_7 1)))
(let (($x100 (<= invalue_3 1)))
(let (($x11 (not $x100)))
(let (($x44 (and $x100 $x58)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x90 (not $x58)))
(or (and $x90 $x100 $x97) $x44 (and $x11 $x58 $x63))))))))))
(check-sat)
