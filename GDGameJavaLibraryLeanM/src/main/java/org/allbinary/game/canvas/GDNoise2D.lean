-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDNoise2D

def jfields (this : JV) : JM JV := do
    JR.setField this "permutation" (<- JR.newArray "I" 1 #[(JV.int 256)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDNoise2D" "SKEW" (JR.asD (<- JR.div ((<- JR.sub (<- JR.callStatic "Math" "sqrt_1" #[(JV.int 3)]) (JV.double 1.0))) (JV.double 2.0)))
    JR.setStatic "GDNoise2D" "UNSKEW" (JR.asD (<- JR.div ((<- JR.sub (JV.double 3.0) (<- JR.callStatic "Math" "sqrt_1" #[(JV.int 3)]))) (JV.double 6.0)))
    JR.setStatic "GDNoise2D" "X" (<- JR.arrayOf "I" #[(JV.int 1), (JV.int (-1)), (JV.int 1), (JV.int (-1)), (JV.int 1), (JV.int (-1)), (JV.int 1), (JV.int (-1)), (JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])
    JR.setStatic "GDNoise2D" "Y" (<- JR.arrayOf "I" #[(JV.int 1), (JV.int 1), (JV.int (-1)), (JV.int (-1)), (JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0), (JV.int 1), (JV.int (-1)), (JV.int 1), (JV.int (-1))])
    pure JV.null


def m_seed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "seed"))


def m_setSeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seed : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "seed" (JR.asI l_seed)
    let mut l_random : JV := (<- JR.new "Random" #[l_seed])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "permutation")))) then break
            let mut l_j : JV := (JR.asI (<- JR.call l_random "nextInt_1" #[(<- JR.add l_i (JV.int 1))]))
            JR.aset (<- JR.getField this "permutation") l_i (JR.asI (<- JR.aget (<- JR.getField this "permutation") l_j))
            JR.aset (<- JR.getField this "permutation") l_j (JR.asI l_i)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_contribution_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_i : JV := (JR.asI (JR.arg jargs 0))
    let mut l_j : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_weight : JV := (JR.asD (<- JR.sub (<- JR.sub (JV.double 0.5) (<- JR.mul l_x l_x)) (<- JR.mul l_y l_y)))
    if JR.truth (<- JR.le l_weight (JV.double 0.0)) then
        return (JR.asD (JV.double 0.0))
    let mut l_gradient : JV := (JR.asI (<- JR.rem (<- JR.aget (<- JR.getField this "permutation") (<- JR.band ((<- JR.add l_i (<- JR.aget (<- JR.getField this "permutation") (<- JR.band l_j (JV.int 255))))) (JV.int 255))) (<- JR.alen (<- JR.getStatic "GDNoise2D" "X"))))
    let mut l_square : JV := (JR.asD (<- JR.mul l_weight l_weight))
    return (JR.asD (<- JR.mul (<- JR.mul l_square l_square) ((<- JR.add (<- JR.mul l_x (<- JR.aget (<- JR.getStatic "GDNoise2D" "X") l_gradient)) (<- JR.mul l_y (<- JR.aget (<- JR.getStatic "GDNoise2D" "Y") l_gradient))))))


def m_value_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_skew : JV := (JR.asD (<- JR.mul ((<- JR.add l_x l_y)) (<- JR.getStatic "GDNoise2D" "SKEW")))
    let mut l_i : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.add l_x l_skew)])))
    let mut l_j : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.add l_y l_skew)])))
    let mut l_unskew : JV := (JR.asD (<- JR.mul (JR.toD ((<- JR.add l_i l_j))) (<- JR.getStatic "GDNoise2D" "UNSKEW")))
    let mut l_a : JV := (JR.asD (<- JR.add (<- JR.sub l_x (JR.toD l_i)) l_unskew))
    let mut l_b : JV := (JR.asD (<- JR.add (<- JR.sub l_y (JR.toD l_j)) l_unskew))
    let mut l_stepX : JV := (JR.asI (<- JR.cond (<- JR.gt l_a l_b) (do pure (JV.int 1)) (do pure (JV.int 0))))
    let mut l_stepY : JV := (JR.asI (<- JR.sub (JV.int 1) l_stepX))
    let mut l_far : JV := (JR.asD (<- JR.sub (<- JR.mul (JV.double 2.0) (<- JR.getStatic "GDNoise2D" "UNSKEW")) (JV.double 1.0)))
    let mut l_total : JV := (JR.asD (<- JR.add (<- JR.add (<- JR.call this "contribution_4" #[l_i, l_j, l_a, l_b]) (<- JR.call this "contribution_4" #[(<- JR.add l_i l_stepX), (<- JR.add l_j l_stepY), (<- JR.add (<- JR.sub l_a (JR.toD l_stepX)) (<- JR.getStatic "GDNoise2D" "UNSKEW")), (<- JR.add (<- JR.sub l_b (JR.toD l_stepY)) (<- JR.getStatic "GDNoise2D" "UNSKEW"))])) (<- JR.call this "contribution_4" #[(<- JR.add l_i (JV.int 1)), (<- JR.add l_j (JV.int 1)), (<- JR.add l_a l_far), (<- JR.add l_b l_far)])))
    return (JR.asD (<- JR.callStatic "Math" "max_2" #[(JR.neg (JV.double 1.0)), (<- JR.callStatic "Math" "min_2" #[(JV.double 1.0), (<- JR.mul (JV.double 70.0) l_total)])]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setSeed_1" #[(JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "GDNoise2D",
    javaName := "org.allbinary.game.canvas.GDNoise2D",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("permutation", JV.null), ("seed", (JV.int 0))],
    statics := #[("SKEW", (JV.double 0.0)), ("UNSKEW", (JV.double 0.0)), ("X", JV.null), ("Y", JV.null)],
    methods := #[
        ("seed_0", #[], false, m_seed_0), 
        ("setSeed_1", #["int"], false, m_setSeed_1), 
        ("contribution_4", #["int", "int", "double", "double"], false, m_contribution_4), 
        ("value_2", #["double", "double"], false, m_value_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDNoise2D


