-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFlashTransition

def jfields (this : JV) : JM JV := do
    JR.setField this "row" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDFlashTransition" "NONE" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_ended_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.ge (<- JR.sub (<- JR.call (<- JR.getField this "clock") "sceneTime_0" #[]) (<- JR.getField this "start")) (<- JR.getField this "duration"))


def m_progress_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.sub (<- JR.call (<- JR.getField this "clock") "sceneTime_0" #[]) (<- JR.getField this "start"))]))
    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.eq (<- JR.getField this "duration") (JV.long 0)) (do pure (JV.int 1)) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.double 1.0), (<- JR.div (JR.toD l_elapsed) (JR.toD (<- JR.getField this "duration")))]))))
    if JR.truth (<- JR.call (<- JR.getField this "direction") "equals_1" #[(JV.str "Backward")]) then
        return (JR.asD (<- JR.sub (JV.double 1.0) l_t))
    if JR.truth (<- JR.call (<- JR.getField this "direction") "equals_1" #[(JV.str "Both")]) then
        return (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.mul (JV.double 2.0) l_t), (<- JR.mul (JV.double 2.0) ((<- JR.sub (JV.double 1.0) l_t)))]))
    return (JR.asD l_t)


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_progress : JV := (JR.asD (<- JR.call this "progress_0" #[]))
    if JR.truth (<- JR.le l_progress (JV.double 0.0)) then
        return JV.null
    let mut l_left : JV := (JR.asI (<- JR.call l_graphics "getClipX_0" #[]))
    let mut l_top : JV := (JR.asI (<- JR.call l_graphics "getClipY_0" #[]))
    let mut l_width : JV := (JR.asI (<- JR.call l_graphics "getClipWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_graphics "getClipHeight_0" #[]))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    let mut l_alpha : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Flash")]) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_progress (JR.toD (<- JR.getField this "opacity")))]))) (do pure (<- JR.getField this "opacity"))))
    if JR.truth (<- JR.eq l_alpha (JV.int 0)) then
        return JV.null
    let mut l_w : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Horizontal")]) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_progress (JR.toD l_width))]))) (do pure l_width)))
    let mut l_h : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Vertical")]) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_progress (JR.toD l_height))]))) (do pure l_height)))
    if JR.truth (<- JR.cor (<- JR.eq l_w (JV.int 0)) (do pure (<- JR.eq l_h (JV.int 0)))) then
        return JV.null
    let mut l_circle : JV := (<- JR.cand (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Circular")]) (do pure (<- JR.lt l_progress (JV.double 1.0))))
    let mut l_radius : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul ((<- JR.add (<- JR.mul (<- JR.callStatic "Math" "hypot_2" #[l_width, l_height]) (JV.double 0.5)) (JV.double 1.0))) l_progress)])))
    if JR.truth (<- JR.eq l_alpha (JV.int 255)) then
        let mut l_original : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
        try
            let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "color"))])
            if JR.truth l_circle then
                let _ := (<- JR.call l_graphics "fillArc_6" #[(<- JR.sub (<- JR.add l_left (<- JR.div l_width (JV.int 2))) l_radius), (<- JR.sub (<- JR.add l_top (<- JR.div l_height (JV.int 2))) l_radius), (<- JR.mul l_radius (JV.int 2)), (<- JR.mul l_radius (JV.int 2)), (JV.int 0), (JV.int 360)])
                pure ()
            else
                let _ := (<- JR.call l_graphics "fillRect_4" #[l_left, l_top, l_w, l_h])
                pure ()
            pure ()
        finally
            let _ := (<- JR.call l_graphics "setColor_1" #[l_original])
            pure ()
        return JV.null
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "row")) l_w) then
        JR.setField this "row" (<- JR.newArray "I" 1 #[l_w])
        pure ()
    let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField this "row"), (<- JR.bor ((<- JR.shl l_alpha (JV.int 24))) (<- JR.getField this "color"))])
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_y := (JR.inc l_y)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_y l_h)) then break
            let mut l_inset : JV := (JR.asI (JV.int 0))
            if JR.truth l_circle then
                let mut l_dy : JV := (JR.asI (<- JR.sub l_y (<- JR.div l_height (JV.int 2))))
                if JR.truth (<- JR.ge (<- JR.callStatic "Math" "abs_1" #[l_dy]) l_radius) then
                    continue
                let mut l_half : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.sub (<- JR.mul (JR.toD l_radius) (JR.toD l_radius)) (<- JR.mul (JR.toD l_dy) (JR.toD l_dy)))])))
                l_inset := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.div l_width (JV.int 2)) l_half)]))
                pure ()
            let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "row"), (JV.int 0), l_w, (<- JR.add l_left l_inset), (<- JR.add l_top l_y), (<- JR.sub l_w (<- JR.mul (JV.int 2) l_inset)), (JV.int 1), (JV.bool true)])
            pure ()
        pure ()
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clock : JV := (JR.arg jargs 0)
    let mut l_color : JV := (JR.asI (JR.arg jargs 1))
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 2))
    let mut l_type : JV := (JR.arg jargs 3)
    let mut l_direction : JV := (JR.arg jargs 4)
    let mut l_opacity : JV := (JR.asI (JR.arg jargs 5))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "clock" l_clock
    JR.setField this "start" (JR.asJ (<- JR.call l_clock "sceneTime_0" #[]))
    JR.setField this "duration" (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_seconds (JV.double 1000.0))])]))
    JR.setField this "color" (JR.asI (<- JR.band l_color (JV.int (JR.wrapI 0xffffff))))
    JR.setField this "opacity" (JR.asI (<- JR.cond (<- JR.le l_opacity (JV.int 0)) (do pure (JV.int 255)) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.int 255), l_opacity]))))
    JR.setField this "type" (<- JR.cond (<- JR.call l_type "isEmpty_0" #[]) (do pure (JV.str "Flash")) (do pure l_type))
    JR.setField this "direction" l_direction
    pure this

initialize JR.registerClass {
    name := "GDFlashTransition",
    javaName := "org.allbinary.game.canvas.GDFlashTransition",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("clock", JV.null), ("start", (JV.long 0)), ("duration", (JV.long 0)), ("color", (JV.int 0)), ("opacity", (JV.int 0)), ("type", JV.null), ("direction", JV.null), ("row", JV.null)],
    statics := #[("NONE", JV.null)],
    methods := #[
        ("ended_0", #[], false, m_ended_0), 
        ("progress_0", #[], false, m_progress_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_6", #["GDInstructionState", "int", "double", "String", "String", "int"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFlashTransition


