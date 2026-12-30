-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameOverDialog

def jfields (this : JV) : JM JV := do
    JR.setField this "scoreLabel" (JV.str "")
    JR.setField this "challenge" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameOverDialog" "EMPTY" (<- JR.new "GDGameOverDialog" #[(JV.str ""), (JV.str ""), (JV.str ""), (JV.int 0), (<- JR.newArray "I" 1 #[(JV.int 0)])])
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "ready" (JV.bool false)
    pure JV.null


def m_setScore_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_score : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "scoreLabel" (<- JR.concat (<- JR.concat (JV.str "You got ") l_score) (JV.str " points!"))
    JR.setField this "challenge" (<- JR.cond (<- JR.lt l_score (<- JR.getField this "maximum")) (do pure (<- JR.concat (<- JR.concat (JV.str "Can you get ") (<- JR.getField this "maximum")) (JV.str " points?"))) (do pure (<- JR.getField this "highScore")))
    JR.setField this "ready" (JV.bool true)
    pure JV.null


def m_retryClicked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.cand (<- JR.getField this "ready") (do pure (<- JR.call l_layer "isVisible_0" #[]))) (do pure (<- JR.eq (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.getField this "bounds")]) (JV.int 0))))


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "ready")) (do pure (<- JR.le l_width (JV.int 0)))) (do pure (<- JR.le l_height (JV.int 0)))) (do pure (<- JR.le (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)) (JV.int 0)))) (do pure (<- JR.le (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)) (JV.int 0)))) then
        return JV.null
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    try
        let mut l_center : JV := (JR.asI (<- JR.add l_x (<- JR.div l_width (JV.int 2))))
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_x, l_y, l_width, l_height, (JV.int (JR.wrapI 0x20213b))])
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (<- JR.callStatic "Math" "max_2" #[(JV.int 12), (<- JR.div l_height (JV.int 11))])])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "header"), l_center, (<- JR.add l_y (<- JR.div l_height (JV.int 4)))])
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (<- JR.callStatic "Math" "max_2" #[(JV.int 10), (<- JR.div l_height (JV.int 16))])])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "scoreLabel"), l_center, (<- JR.add l_y (<- JR.div (<- JR.mul l_height (JV.int 2)) (JV.int 5)))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "challenge"), l_center, (<- JR.add l_y (<- JR.div (<- JR.mul l_height (JV.int 3)) (JV.int 5)))])
        let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.div (<- JR.mul (<- JR.aget (<- JR.getField this "bounds") (JV.int 2)) l_width) (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)))))
        let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.div (<- JR.mul (<- JR.aget (<- JR.getField this "bounds") (JV.int 3)) l_height) (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)))))
        let mut l_w : JV := (JR.asI (<- JR.div (<- JR.mul (<- JR.aget (<- JR.getField this "bounds") (JV.int 4)) l_width) (<- JR.aget (<- JR.getField this "bounds") (JV.int 0))))
        let mut l_h : JV := (JR.asI (<- JR.div (<- JR.mul (<- JR.aget (<- JR.getField this "bounds") (JV.int 5)) l_height) (<- JR.aget (<- JR.getField this "bounds") (JV.int 1))))
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_left, l_top, l_w, l_h, (JV.int (JR.wrapI 0x783ac2))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "retry"), (<- JR.add l_left (<- JR.div l_w (JV.int 2))), (<- JR.add l_top (<- JR.div l_h (JV.int 2)))])
        pure ()
    finally
        let _ := (<- JR.call l_graphics "setFont_1" #[l_font])
        let _ := (<- JR.call l_graphics "setColor_1" #[l_color])
        pure ()
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_header : JV := (JR.arg jargs 0)
    let mut l_highScore : JV := (JR.arg jargs 1)
    let mut l_retry : JV := (JR.arg jargs 2)
    let mut l_maximum : JV := (JR.asI (JR.arg jargs 3))
    let mut l_bounds : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "header" l_header
    JR.setField this "highScore" l_highScore
    JR.setField this "retry" l_retry
    JR.setField this "maximum" (JR.asI l_maximum)
    JR.setField this "bounds" l_bounds
    pure this

initialize JR.registerClass {
    name := "GDGameOverDialog",
    javaName := "org.allbinary.game.canvas.GDGameOverDialog",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("header", JV.null), ("highScore", JV.null), ("retry", JV.null), ("maximum", (JV.int 0)), ("bounds", JV.null), ("ready", (JV.bool false)), ("scoreLabel", JV.null), ("challenge", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("setScore_1", #["int"], false, m_setScore_1), 
        ("retryClicked_2", #["GDInstructionState", "GDGameLayer"], false, m_retryClicked_2), 
        ("paint_5", #["Graphics", "int", "int", "int", "int"], false, m_paint_5), 
        ("jinit_5", #["String", "String", "String", "int", "intArr"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameOverDialog


