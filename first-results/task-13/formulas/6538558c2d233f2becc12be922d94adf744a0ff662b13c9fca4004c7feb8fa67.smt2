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
(let (($x93 (<= invalue_7 (- 1000))))
(let (($x91 (<= invalue_3 (- 1000))))
(let (($x59 (not $x91)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x102 (not $x93)))
(let (($x90 (and $x91 $x93)))
(or $x90 (and $x102 $x91 $x97) (and $x59 $x93 $x63))))))))))
(check-sat)
