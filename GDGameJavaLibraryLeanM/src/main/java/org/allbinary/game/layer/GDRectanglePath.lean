-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRectanglePath

def jfields (this : JV) : JM JV := do
    JR.setField this "easing" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRectanglePath" "EMPTY" (<- JR.new "GDRectanglePath" #[])
    pure JV.null


def m_duration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.mul (JV.double 2.0) ((<- JR.add (<- JR.getField this "horizontal") (<- JR.getField this "vertical")))))


def m_nearestCorner_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_rightSide : JV := (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.getField this "right") l_x)]) (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.getField this "left") l_x)]))
    let mut l_bottomSide : JV := (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.getField this "bottom") l_y)]) (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.getField this "top") l_y)]))
    if JR.truth l_bottomSide then
        let _ := (<- JR.call this "corner_1" #[(<- JR.cond l_rightSide (do pure (JV.str "Bottom-right corner")) (do pure (JV.str "Bottom-left corner")))])
        pure ()
    else
        let _ := (<- JR.call this "corner_1" #[(<- JR.cond l_rightSide (do pure (JV.str "Top-right corner")) (do pure (JV.str "Top-left corner")))])
        pure ()
    pure JV.null


def m_corner_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_corner : JV := (JR.arg jargs 0)
    let jsw0 : JV := l_corner
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Top-right corner")] then
            jfall0 := true
            JR.setField this "progress" (JR.asD (<- JR.div (<- JR.getField this "horizontal") (<- JR.call this "duration_0" #[])))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Bottom-right corner")] then
            jfall0 := true
            JR.setField this "progress" (JR.asD (JV.double 0.5))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Bottom-left corner")] then
            jfall0 := true
            JR.setField this "progress" (JR.asD (<- JR.add (JV.double 0.5) (<- JR.div (<- JR.getField this "horizontal") (<- JR.call this "duration_0" #[]))))
            break
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "Top-right corner"), (JV.str "Bottom-right corner"), (JV.str "Bottom-left corner")]) then
            jfall0 := true
            JR.setField this "progress" (JR.asD (JV.double 0.0))
            pure ()
        break
    pure JV.null


def m_edge_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_t : JV := (JR.asD (<- JR.mul (<- JR.getField this "progress") (<- JR.call this "duration_0" #[])))
    if JR.truth (<- JR.lt l_t (<- JR.getField this "horizontal")) then
        return (JR.asI (JV.int 0))
    if JR.truth (<- JR.lt l_t (<- JR.add (<- JR.getField this "horizontal") (<- JR.getField this "vertical"))) then
        return (JR.asI (JV.int 1))
    if JR.truth (<- JR.lt l_t (<- JR.add (<- JR.mul (JV.double 2.0) (<- JR.getField this "horizontal")) (<- JR.getField this "vertical"))) then
        return (JR.asI (JV.int 2))
    return (JR.asI (JV.int 3))


def m_matches_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_condition : JV := (JR.arg jargs 0)
    let mut l_edge : JV := (JR.asI (<- JR.call this "edge_0" #[]))
    let mut l_moving : JV := (JR.asI (<- JR.rem ((<- JR.add l_edge ((<- JR.cond (<- JR.getField this "clockwise") (do pure (JV.int 0)) (do pure (JV.int 2)))))) (JV.int 4)))
    let jsw1 : JV := l_condition
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsMovingClockwise")] then
            jfall1 := true
            return (<- JR.getField this "clockwise")
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsMovingRight")] then
            jfall1 := true
            return (<- JR.eq l_moving (JV.int 0))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsMovingDown")] then
            jfall1 := true
            return (<- JR.eq l_moving (JV.int 1))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsMovingLeft")] then
            jfall1 := true
            return (<- JR.eq l_moving (JV.int 2))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsMovingUp")] then
            jfall1 := true
            return (<- JR.eq l_moving (JV.int 3))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsOnTop")] then
            jfall1 := true
            return (<- JR.eq l_edge (JV.int 0))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsOnRight")] then
            jfall1 := true
            return (<- JR.eq l_edge (JV.int 1))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsOnBottom")] then
            jfall1 := true
            return (<- JR.eq l_edge (JV.int 2))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "IsOnLeft")] then
            jfall1 := true
            return (<- JR.eq l_edge (JV.int 3))
        if jfall1 || !(JR.caseOf jsw1 #[(JV.str "IsMovingClockwise"), (JV.str "IsMovingRight"), (JV.str "IsMovingDown"), (JV.str "IsMovingLeft"), (JV.str "IsMovingUp"), (JV.str "IsOnTop"), (JV.str "IsOnRight"), (JV.str "IsOnBottom"), (JV.str "IsOnLeft")]) then
            jfall1 := true
            throw (<- JR.new "IllegalArgumentException" #[l_condition])
        break
    pure JV.null


def m_value_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_property : JV := (JR.arg jargs 0)
    let jsw2 : JV := l_property
    let mut jfall2 := false
    repeat
        if jfall2 || JR.caseOf jsw2 #[(JV.str "HorizontalEdgeDuration")] then
            jfall2 := true
            return (JR.asD (<- JR.getField this "horizontal"))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "VerticalEdgeDuration")] then
            jfall2 := true
            return (JR.asD (<- JR.getField this "vertical"))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "Left")] then
            jfall2 := true
            return (JR.asD (<- JR.getField this "left"))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "Right")] then
            jfall2 := true
            return (JR.asD (<- JR.getField this "right"))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "Top")] then
            jfall2 := true
            return (JR.asD (<- JR.getField this "top"))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "Bottom")] then
            jfall2 := true
            return (JR.asD (<- JR.getField this "bottom"))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "Width")] then
            jfall2 := true
            return (JR.asD (<- JR.sub (<- JR.getField this "right") (<- JR.getField this "left")))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "Height")] then
            jfall2 := true
            return (JR.asD (<- JR.sub (<- JR.getField this "bottom") (<- JR.getField this "top")))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "LoopDuration")] then
            jfall2 := true
            return (JR.asD (<- JR.call this "duration_0" #[]))
        if jfall2 || JR.caseOf jsw2 #[(JV.str "CurrentTime")] then
            jfall2 := true
            return (JR.asD (<- JR.mul (<- JR.getField this "progress") (<- JR.call this "duration_0" #[])))
        if jfall2 || !(JR.caseOf jsw2 #[(JV.str "HorizontalEdgeDuration"), (JV.str "VerticalEdgeDuration"), (JV.str "Left"), (JV.str "Right"), (JV.str "Top"), (JV.str "Bottom"), (JV.str "Width"), (JV.str "Height"), (JV.str "LoopDuration"), (JV.str "CurrentTime")]) then
            jfall2 := true
            throw (<- JR.new "IllegalArgumentException" #[l_property])
        break
    pure JV.null


def m_toggle_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "clockwise" (JR.not (<- JR.getField this "clockwise"))
    pure JV.null


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_property : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let jsw3 : JV := l_property
    let mut jfall3 := false
    repeat
        if jfall3 || JR.caseOf jsw3 #[(JV.str "SetLeft")] then
            jfall3 := true
            JR.setField this "left" (JR.asD l_value)
            break
        if jfall3 || JR.caseOf jsw3 #[(JV.str "SetRight")] then
            jfall3 := true
            JR.setField this "right" (JR.asD l_value)
            break
        if jfall3 || JR.caseOf jsw3 #[(JV.str "SetTop")] then
            jfall3 := true
            JR.setField this "top" (JR.asD l_value)
            break
        if jfall3 || JR.caseOf jsw3 #[(JV.str "SetBottom")] then
            jfall3 := true
            JR.setField this "bottom" (JR.asD l_value)
            break
        if jfall3 || JR.caseOf jsw3 #[(JV.str "SetHorizontalEdgeDuration")] then
            jfall3 := true
            JR.setField this "horizontal" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.double 0.001), l_value]))
            break
        if jfall3 || JR.caseOf jsw3 #[(JV.str "SetVerticalEdgeDuration")] then
            jfall3 := true
            JR.setField this "vertical" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.double 0.001), l_value]))
            break
        if jfall3 || !(JR.caseOf jsw3 #[(JV.str "SetLeft"), (JV.str "SetRight"), (JV.str "SetTop"), (JV.str "SetBottom"), (JV.str "SetHorizontalEdgeDuration"), (JV.str "SetVerticalEdgeDuration")]) then
            jfall3 := true
            throw (<- JR.new "IllegalArgumentException" #[l_property])
        break
    pure JV.null


def m_ease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_t : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.call (JV.str "easeInOutSine") "equals_1" #[(<- JR.getField this "easing")]) then
        return (JR.asD (<- JR.mul ((<- JR.sub (JV.double 1.0) (<- JR.callStatic "Math" "cos_1" #[(<- JR.mul (<- JR.getStatic "Math" "PI") l_t)]))) (JV.double 0.5)))
    if JR.truth (<- JR.call (JV.str "easeInOutBack") "equals_1" #[(<- JR.getField this "easing")]) then
        let mut l_s : JV := (JR.asD (<- JR.mul (JV.double 1.70158) (JV.double 1.525)))
        let mut l_x : JV := (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.mul (JV.double 2.0) l_t)) (do pure (<- JR.sub (<- JR.mul (JV.double 2.0) l_t) (JV.double 2.0)))))
        return (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.div (<- JR.mul (<- JR.mul l_x l_x) ((<- JR.sub (<- JR.mul ((<- JR.add l_s (JV.double 1.0))) l_x) l_s))) (JV.double 2.0))) (do pure (<- JR.div ((<- JR.add (<- JR.mul (<- JR.mul l_x l_x) ((<- JR.add (<- JR.mul ((<- JR.add l_s (JV.double 1.0))) l_x) l_s))) (JV.double 2.0))) (JV.double 2.0)))))
    if JR.truth (<- JR.call (JV.str "easeInOutQuad") "equals_1" #[(<- JR.getField this "easing")]) then
        return (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.mul (<- JR.mul (JV.double 2.0) l_t) l_t)) (do pure (<- JR.sub (JV.double 1.0) (<- JR.mul (<- JR.mul (JV.double 2.0) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t)))))))
    return (JR.asD l_t)


def m_step_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_millis : JV := (JR.asJ (JR.arg jargs 1))
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDRectanglePath" "EMPTY")) then
        return JV.null
    let mut l_dx : JV := (JR.asI (<- JR.sub (<- JR.call l_layer "getXP_0" #[]) (<- JR.getField this "previousX")))
    let mut l_dy : JV := (JR.asI (<- JR.sub (<- JR.call l_layer "getYP_0" #[]) (<- JR.getField this "previousY")))
    JR.setField this "left" (JR.castLike (<- JR.getField this "left") (<- JR.add (<- JR.getField this "left") (JR.toD l_dx)))
    JR.setField this "right" (JR.castLike (<- JR.getField this "right") (<- JR.add (<- JR.getField this "right") (JR.toD l_dx)))
    JR.setField this "top" (JR.castLike (<- JR.getField this "top") (<- JR.add (<- JR.getField this "top") (JR.toD l_dy)))
    JR.setField this "bottom" (JR.castLike (<- JR.getField this "bottom") (<- JR.add (<- JR.getField this "bottom") (JR.toD l_dy)))
    let mut l_time : JV := (JR.asD (<- JR.mul (<- JR.call this "duration_0" #[]) (<- JR.getField this "progress")))
    let mut l_edge : JV := (JR.asI (<- JR.call this "edge_0" #[]))
    let mut l_x : JV := (JR.asD (<- JR.getField this "left"))
    let mut l_y : JV := (JR.asD (<- JR.getField this "top"))
    let mut l_width : JV := (JR.asD (<- JR.sub (<- JR.getField this "right") (<- JR.getField this "left")))
    let mut l_height : JV := (JR.asD (<- JR.sub (<- JR.getField this "bottom") (<- JR.getField this "top")))
    let jsw4 : JV := l_edge
    let mut jfall4 := false
    repeat
        if jfall4 || JR.caseOf jsw4 #[(JV.int 0)] then
            jfall4 := true
            l_x := (JR.castLike l_x (<- JR.add l_x (<- JR.mul l_width (<- JR.call this "ease_1" #[(<- JR.div l_time (<- JR.getField this "horizontal"))]))))
            break
        if jfall4 || JR.caseOf jsw4 #[(JV.int 1)] then
            jfall4 := true
            l_x := (JR.asD (<- JR.getField this "right"))
            l_y := (JR.castLike l_y (<- JR.add l_y (<- JR.mul l_height (<- JR.call this "ease_1" #[(<- JR.div ((<- JR.sub l_time (<- JR.getField this "horizontal"))) (<- JR.getField this "vertical"))]))))
            break
        if jfall4 || JR.caseOf jsw4 #[(JV.int 2)] then
            jfall4 := true
            l_y := (JR.asD (<- JR.getField this "bottom"))
            l_x := (JR.asD (<- JR.sub (<- JR.getField this "right") (<- JR.mul l_width (<- JR.call this "ease_1" #[(<- JR.div ((<- JR.sub (<- JR.sub l_time (<- JR.getField this "horizontal")) (<- JR.getField this "vertical"))) (<- JR.getField this "horizontal"))]))))
            break
        if jfall4 || JR.caseOf jsw4 #[(JV.int 3)] then
            jfall4 := true
            l_y := (JR.asD (<- JR.sub (<- JR.getField this "bottom") (<- JR.mul l_height (<- JR.call this "ease_1" #[(<- JR.div ((<- JR.sub (<- JR.sub l_time (<- JR.mul (JV.double 2.0) (<- JR.getField this "horizontal"))) (<- JR.getField this "vertical"))) (<- JR.getField this "vertical"))]))))
            break
        if jfall4 || !(JR.caseOf jsw4 #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3)]) then
            jfall4 := true
            throw (<- JR.new "IllegalStateException" #[])
        break
    JR.setField this "previousX" (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[l_x])))
    JR.setField this "previousY" (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[l_y])))
    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setX_1" #[(<- JR.getField this "previousX")])
    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setY_1" #[(<- JR.getField this "previousY")])
    let _ := (<- JR.call l_layer "updatePosition_0" #[])
    JR.setField this "progress" (JR.castLike (<- JR.getField this "progress") (<- JR.add (<- JR.getField this "progress") (<- JR.div (JR.toD (<- JR.mul (JR.toJ ((<- JR.cond (<- JR.getField this "clockwise") (do pure (JV.int 1)) (do pure (JV.int (-1)))))) l_millis)) ((<- JR.mul (JV.double 1000.0) (<- JR.call this "duration_0" #[]))))))
    JR.setField this "progress" (JR.castLike (<- JR.getField this "progress") (<- JR.sub (<- JR.getField this "progress") (<- JR.callStatic "Math" "floor_1" #[(<- JR.getField this "progress")])))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asD (JR.arg jargs 1))
    let mut l_height : JV := (JR.asD (JR.arg jargs 2))
    let mut l_horizontal : JV := (JR.asD (JR.arg jargs 3))
    let mut l_vertical : JV := (JR.asD (JR.arg jargs 4))
    let mut l_clockwise : JV := (JR.arg jargs 5)
    let mut l_corner : JV := (JR.arg jargs 6)
    let mut l_easing : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "previousX" (JR.asI (<- JR.call l_layer "getXP_0" #[]))
    JR.setField this "previousY" (JR.asI (<- JR.call l_layer "getYP_0" #[]))
    JR.setField this "left" (JR.asD (<- JR.sub (<- JR.getField this "previousX") ((<- JR.cond (<- JR.call l_corner "contains_1" #[(JV.str "right")]) (do pure l_width) (do pure (JV.int 0))))))
    JR.setField this "top" (JR.asD (<- JR.sub (<- JR.getField this "previousY") ((<- JR.cond (<- JR.call l_corner "startsWith_1" #[(JV.str "Bottom")]) (do pure l_height) (do pure (JV.int 0))))))
    JR.setField this "right" (JR.asD (<- JR.add (<- JR.getField this "left") l_width))
    JR.setField this "bottom" (JR.asD (<- JR.add (<- JR.getField this "top") l_height))
    JR.setField this "horizontal" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.double 0.001), l_horizontal]))
    JR.setField this "vertical" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.double 0.001), l_vertical]))
    JR.setField this "clockwise" l_clockwise
    JR.setField this "easing" l_easing
    let _ := (<- JR.call this "corner_1" #[l_corner])
    pure this

initialize JR.registerClass {
    name := "GDRectanglePath",
    javaName := "org.allbinary.game.layer.GDRectanglePath",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("left", (JV.double 0.0)), ("right", (JV.double 0.0)), ("top", (JV.double 0.0)), ("bottom", (JV.double 0.0)), ("horizontal", (JV.double 0.0)), ("vertical", (JV.double 0.0)), ("progress", (JV.double 0.0)), ("easing", JV.null), ("previousX", (JV.int 0)), ("previousY", (JV.int 0)), ("clockwise", (JV.bool false))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("duration_0", #[], false, m_duration_0), 
        ("nearestCorner_2", #["double", "double"], false, m_nearestCorner_2), 
        ("corner_1", #["String"], false, m_corner_1), 
        ("edge_0", #[], false, m_edge_0), 
        ("matches_1", #["String"], false, m_matches_1), 
        ("value_1", #["String"], false, m_value_1), 
        ("toggle_0", #[], false, m_toggle_0), 
        ("set_2", #["String", "double"], false, m_set_2), 
        ("ease_1", #["double"], false, m_ease_1), 
        ("step_2", #["GDGameLayer", "long"], false, m_step_2), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_8", #["GDGameLayer", "double", "double", "double", "double", "boolean", "String", "String"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRectanglePath


