-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFieldPath

def jfields (this : JV) : JM JV := do
    JR.setField this "x" (<- JR.newArray "D" 1 #[(JV.int 32)])
    JR.setField this "y" (<- JR.newArray "D" 1 #[(JV.int 32)])
    JR.setField this "frame" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_append_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.eq (<- JR.getField this "count") (<- JR.alen (<- JR.getField this "x"))) then
        JR.setField this "x" (<- JR.callStatic "Arrays" "copyOf_2" #[(<- JR.getField this "x"), (<- JR.mul (<- JR.getField this "count") (JV.int 2))])
        JR.setField this "y" (<- JR.callStatic "Arrays" "copyOf_2" #[(<- JR.getField this "y"), (<- JR.mul (<- JR.getField this "count") (JV.int 2))])
        pure ()
    if JR.truth (<- JR.gt (<- JR.getField this "count") (JV.int 0)) then
        JR.setField this "length" (JR.asI (JR.toI (<- JR.add (<- JR.getField this "length") (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (<- JR.aget (<- JR.getField this "x") (<- JR.sub (<- JR.getField this "count") (JV.int 1))) l_x), (<- JR.sub (<- JR.aget (<- JR.getField this "y") (<- JR.sub (<- JR.getField this "count") (JV.int 1))) l_y)]))))
        pure ()
    JR.aset (<- JR.getField this "x") (<- JR.getField this "count") (JR.asD l_x)
    JR.aset (<- JR.getField this "y") (<- JR.getField this "count") (JR.asD l_y)
    JR.setField this "count" (JR.inc (<- JR.getField this "count"))
    pure JV.null


def m_reset_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_down : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    JR.setField this "start" (JV.bool false)
    JR.setField this "vertex" (JV.bool false)
    JR.setField this "done" (JV.bool false)
    JR.setField this "drawing" l_down
    JR.setField this "count" (JR.asI (JV.int 0))
    JR.setField this "length" (JR.asI (JV.int 0))
    if JR.truth l_down then
        let _ := (<- JR.call this "append_2" #[l_x, l_y])
        pure ()
    pure JV.null


def m_step_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_down : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (<- JR.eq (<- JR.getField this "frame") l_frame) then
        return (JV.bool false)
    JR.setField this "frame" (JR.asJ l_frame)
    JR.setField this "start" (JV.bool false)
    JR.setField this "vertex" (JV.bool false)
    JR.setField this "done" (JV.bool false)
    if JR.truth (<- JR.cand (JR.not (<- JR.getField this "drawing")) (do pure l_down)) then
        let _ := (<- JR.call this "reset_3" #[(JV.bool true), l_x, l_y])
        JR.setField this "start" (JV.bool true)
        pure ()
    else
        if JR.truth (<- JR.getField this "drawing") then
            let mut l_last : JV := (JR.asI (<- JR.sub (<- JR.getField this "count") (JV.int 1)))
            if JR.truth (<- JR.cor (<- JR.ne (<- JR.callStatic "Math" "floor_1" #[(<- JR.div l_x (<- JR.getField this "width"))]) (<- JR.callStatic "Math" "floor_1" #[(<- JR.div (<- JR.aget (<- JR.getField this "x") l_last) (<- JR.getField this "width"))])) (do pure (<- JR.ne (<- JR.callStatic "Math" "floor_1" #[(<- JR.div l_y (<- JR.getField this "height"))]) (<- JR.callStatic "Math" "floor_1" #[(<- JR.div (<- JR.aget (<- JR.getField this "y") l_last) (<- JR.getField this "height"))])))) then
                let _ := (<- JR.call this "append_2" #[l_x, l_y])
                JR.setField this "vertex" (JV.bool true)
                pure ()
            if JR.truth (JR.not l_down) then
                JR.setField this "drawing" (JV.bool false)
                JR.setField this "done" (<- JR.ge (JR.toD (<- JR.getField this "length")) (<- JR.getField this "minimumLength"))
                JR.setField this "vertex" (JV.bool false)
                pure ()
            pure ()
    return (JV.bool true)


def m_condition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::PathIsStarted")]) then
        return (<- JR.getField this "start")
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::VertexIsAdded")]) then
        return (<- JR.getField this "vertex")
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::PathIsDone")]) then
        return (<- JR.getField this "done")
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::IsDrawingPath")]) then
        return (<- JR.getField this "drawing")
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::PathIsLongEnough")]) then
        return (<- JR.ge (JR.toD (<- JR.getField this "length")) (<- JR.getField this "minimumLength"))
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::HasIntersection")]) then
        return (<- JR.call this "crossed_0" #[])
    return (JV.bool false)


def m_crossed_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_last : JV := (JR.asI (<- JR.sub (<- JR.getField this "count") (JV.int 1)))
    if JR.truth (<- JR.lt l_last (JV.int 3)) then
        return (JV.bool false)
    let mut l_ax : JV := (JR.asD (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_last (JV.int 1))))
    let mut l_ay : JV := (JR.asD (<- JR.aget (<- JR.getField this "y") (<- JR.sub l_last (JV.int 1))))
    let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.getField this "x") l_last) l_ax))
    let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.getField this "y") l_last) l_ay))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.sub l_last (JV.int 1)))) then break
            let mut l_ex : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.getField this "x") l_i) (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1)))))
            let mut l_ey : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.getField this "y") l_i) (<- JR.aget (<- JR.getField this "y") (<- JR.sub l_i (JV.int 1)))))
            let mut l_divisor : JV := (JR.asD (<- JR.sub (<- JR.mul l_dx l_ey) (<- JR.mul l_dy l_ex)))
            if JR.truth (<- JR.eq l_divisor (JV.double 0.0)) then
                continue
            let mut l_ux : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1))) l_ax))
            let mut l_uy : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.getField this "y") (<- JR.sub l_i (JV.int 1))) l_ay))
            let mut l_t : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.mul l_ux l_ey) (<- JR.mul l_uy l_ex))) l_divisor))
            let mut l_u : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.mul l_ux l_dy) (<- JR.mul l_uy l_dx))) l_divisor))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_t (JV.double 0.0)) (do pure (<- JR.le l_t (JV.double 1.0)))) (do pure (<- JR.ge l_u (JV.double 0.0)))) (do pure (<- JR.le l_u (JV.double 1.0)))) then
                JR.setField this "hitX" (JR.asD (<- JR.add l_ax (<- JR.mul l_t l_dx)))
                JR.setField this "hitY" (JR.asD (<- JR.add l_ay (<- JR.mul l_t l_dy)))
                return (JV.bool true)
            pure ()
        pure ()
    return (JV.bool false)


def m_intersects_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_field : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_i (<- JR.getField this "count"))) then break
            let mut l_px : JV := (JR.asD (<- JR.cond (<- JR.eq l_i (<- JR.getField this "count")) (do pure l_x) (do pure (<- JR.aget (<- JR.getField this "x") l_i))))
            let mut l_py : JV := (JR.asD (<- JR.cond (<- JR.eq l_i (<- JR.getField this "count")) (do pure l_y) (do pure (<- JR.aget (<- JR.getField this "y") l_i))))
            if JR.truth (<- JR.call l_field "contains_2" #[l_px, l_py]) then
                JR.setField this "hitX" (JR.asD l_px)
                JR.setField this "hitY" (JR.asD l_py)
                return (JV.bool true)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JV.bool false)


def m_deposit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_field : JV := (JR.arg jargs 0)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.getField this "count"))) then break
            let _ := (<- JR.call l_field "stroke_7" #[(<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1))), (<- JR.aget (<- JR.getField this "y") (<- JR.sub l_i (JV.int 1))), (<- JR.aget (<- JR.getField this "x") l_i), (<- JR.aget (<- JR.getField this "y") l_i), (JV.int 10), (JV.double 1.5), (JV.bool false)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_display_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not ((<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing"))) then
        return JV.null
    let mut l_painter : JV := (<- JR.getField l_layer "primitiveDrawing")
    let _ := (<- JR.call l_painter "clearShapes_0" #[])
    if JR.truth (JR.not (<- JR.getField this "drawing")) then
        return JV.null
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.le l_i (<- JR.getField this "count"))) then break
            let mut l_px : JV := (JR.asD (<- JR.cond (<- JR.eq l_i (<- JR.getField this "count")) (do pure l_x) (do pure (<- JR.aget (<- JR.getField this "x") l_i))))
            let mut l_py : JV := (JR.asD (<- JR.cond (<- JR.eq l_i (<- JR.getField this "count")) (do pure l_y) (do pure (<- JR.aget (<- JR.getField this "y") l_i))))
            let _ := (<- JR.call l_painter "draw_6" #[(JV.bool false), (<- JR.sub (JR.toI (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1)))) (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub (JR.toI (<- JR.aget (<- JR.getField this "y") (<- JR.sub l_i (JV.int 1)))) (<- JR.call l_layer "getYP_0" #[])), (<- JR.sub (JR.toI l_px) (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub (JR.toI l_py) (<- JR.call l_layer "getYP_0" #[])), (JV.int 4)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asD (JR.arg jargs 0))
    let mut l_height : JV := (JR.asD (JR.arg jargs 1))
    let mut l_minimumLength : JV := (JR.asD (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "width" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_width]))
    JR.setField this "height" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_height]))
    JR.setField this "minimumLength" (JR.asD l_minimumLength)
    pure this

initialize JR.registerClass {
    name := "GDFieldPath",
    javaName := "org.allbinary.game.canvas.GDFieldPath",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", (JV.double 0.0)), ("height", (JV.double 0.0)), ("minimumLength", (JV.double 0.0)), ("x", JV.null), ("y", JV.null), ("count", (JV.int 0)), ("frame", (JV.long 0)), ("length", (JV.double 0.0)), ("start", (JV.bool false)), ("vertex", (JV.bool false)), ("done", (JV.bool false)), ("drawing", (JV.bool false)), ("hitX", (JV.double 0.0)), ("hitY", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("append_2", #["double", "double"], false, m_append_2), 
        ("reset_3", #["boolean", "double", "double"], false, m_reset_3), 
        ("step_4", #["long", "boolean", "double", "double"], false, m_step_4), 
        ("condition_1", #["String"], false, m_condition_1), 
        ("crossed_0", #[], false, m_crossed_0), 
        ("intersects_3", #["GDMarchingField", "double", "double"], false, m_intersects_3), 
        ("deposit_1", #["GDMarchingField"], false, m_deposit_1), 
        ("display_3", #["GDGameLayer", "double", "double"], false, m_display_3), 
        ("jinit_3", #["double", "double", "double"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFieldPath


