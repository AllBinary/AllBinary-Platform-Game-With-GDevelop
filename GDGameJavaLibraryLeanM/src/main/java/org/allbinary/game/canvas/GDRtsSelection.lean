-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRtsSelection

def jfields (this : JV) : JM JV := do
    JR.setField this "selected" (<- JR.new "HashSet" #[])
    JR.setField this "preview" (<- JR.new "HashSet" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "selected") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "preview") "clear_0" #[])
    JR.setField this "dragging" (JV.bool false)
    pure JV.null


def m_contains_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unit : JV := (JR.arg jargs 0)
    let mut l_pending : JV := (JR.arg jargs 1)
    return (<- JR.call ((<- JR.cond l_pending (do pure (<- JR.getField this "preview")) (do pure (<- JR.getField this "selected")))) "contains_1" #[l_unit])


def m_update_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_units : JV := (JR.arg jargs 1)
    let mut l_painter : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_button : JV := (JR.arg jargs 5)
    let mut l_add : JV := (JR.arg jargs 6)
    let mut l_subtract : JV := (JR.arg jargs 7)
    let mut l_color : JV := (JR.asI (JR.arg jargs 8))
    let _ := (<- JR.call (<- JR.call l_painter "control_0" #[]) "beginFrame_0" #[])
    let mut l_pressed : JV := (<- JR.call l_state "pointerDown_1" #[l_button])
    if JR.truth (<- JR.cand l_pressed (do pure (JR.not (<- JR.getField this "dragging")))) then
        JR.setField this "dragging" (JV.bool true)
        JR.setField this "startX" (JR.asI l_x)
        JR.setField this "startY" (JR.asI l_y)
        JR.setField this "additive" (<- JR.call l_state "held_1" #[l_add])
        JR.setField this "subtractive" (<- JR.call l_state "held_1" #[l_subtract])
        if JR.truth (<- JR.cand (JR.not (<- JR.getField this "additive")) (do pure (JR.not (<- JR.getField this "subtractive")))) then
            let _ := (<- JR.call (<- JR.getField this "selected") "clear_0" #[])
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.getField this "dragging")) then
        return JV.null
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "startX"), l_x]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "startX"), l_x]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "startY"), l_y]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "startY"), l_y]))
    let mut l_box : JV := (<- JR.cand (<- JR.ne l_left l_right) (do pure (<- JR.ne l_top l_bottom)))
    if JR.truth (<- JR.cand l_pressed (do pure l_box)) then
        let _ := (<- JR.call (<- JR.call l_painter "control_0" #[]) "rectangle_5" #[l_left, l_top, l_right, l_bottom, l_color])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "preview") "clear_0" #[])
    for jeach0 in (<- JR.elements l_units) do
        let mut l_unit : JV := jeach0
        if JR.truth (<- JR.call l_unit "isDestroyed_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "selected") "remove_1" #[l_unit])
            continue
        let mut l_anyType : JV := (<- JR.getField l_unit "gdObject")
        let mut l_centerX : JV := (JR.asI (<- JR.sub (<- JR.call l_anyType "CenterX_0" #[]) (<- JR.call l_unit "spriteOriginX_0" #[])))
        let mut l_centerY : JV := (JR.asI (<- JR.sub (<- JR.call l_anyType "CenterY_0" #[]) (<- JR.call l_unit "spriteOriginY_0" #[])))
        let mut l_contains : JV := (<- JR.cond l_box (do pure (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_centerX l_left) (do pure (<- JR.le l_centerX l_right))) (do pure (<- JR.ge l_centerY l_top))) (do pure (<- JR.le l_centerY l_bottom)))) (do pure (<- JR.call l_unit "pathContains_2" #[l_x, l_y])))
        if JR.truth l_contains then
            let _ := (<- JR.call (<- JR.getField this "preview") "add_1" #[l_unit])
            pure ()
        pure ()
    if JR.truth (JR.not l_pressed) then
        if JR.truth (<- JR.getField this "subtractive") then
            let _ := (<- JR.call (<- JR.getField this "selected") "removeAll_1" #[(<- JR.getField this "preview")])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "selected") "addAll_1" #[(<- JR.getField this "preview")])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "preview") "clear_0" #[])
        JR.setField this "dragging" (JV.bool false)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRtsSelection",
    javaName := "org.allbinary.game.canvas.GDRtsSelection",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("selected", JV.null), ("preview", JV.null), ("startX", (JV.int 0)), ("startY", (JV.int 0)), ("dragging", (JV.bool false)), ("additive", (JV.bool false)), ("subtractive", (JV.bool false))],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("contains_2", #["GDGameLayer", "boolean"], false, m_contains_2), 
        ("update_9", #["GDInstructionState", "ArrayList", "GDGameLayer", "int", "int", "String", "String", "String", "int"], false, m_update_9), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRtsSelection


