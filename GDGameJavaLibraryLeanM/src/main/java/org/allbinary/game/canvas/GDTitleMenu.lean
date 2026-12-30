-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTitleMenu

def jfields (this : JV) : JM JV := do
    JR.setField this "clicked" (JV.str "")
    JR.setField this "lastFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDTitleMenu" "EMPTY" (<- JR.new "GDTitleMenu" #[(JV.bool false), (JV.bool false), (<- JR.newArray "L" 1 #[(JV.int 0)]), (<- JR.newArray "I" 1 #[(JV.int 0)])])
    pure JV.null


def m_clicked_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "clicked")


def m_move_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_step : JV := (JR.asI (JR.arg jargs 0))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "names")))) then break
            JR.setField this "selected" (JR.asI (<- JR.rem ((<- JR.add (<- JR.add (<- JR.getField this "selected") l_step) (<- JR.alen (<- JR.getField this "names")))) (<- JR.alen (<- JR.getField this "names"))))
            if JR.truth (JR.not (<- JR.aget (<- JR.getField this "disabled") (<- JR.getField this "selected"))) then
                break
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_enable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_enabled : JV := (JR.arg jargs 1)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "names")))) then break
            if JR.truth (<- JR.call (<- JR.aget (<- JR.getField this "names") l_i) "equals_1" #[l_name]) then
                JR.aset (<- JR.getField this "disabled") l_i (JR.not l_enabled)
                if JR.truth (<- JR.cand (JR.not l_enabled) (do pure (<- JR.eq (<- JR.getField this "selected") l_i))) then
                    let _ := (<- JR.call this "move_1" #[(JV.int 1)])
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_show_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_visible : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.getField this "initialized")) then
        JR.setField this "initialVisibility" l_visible
        JR.setField this "initialized" (JV.bool true)
        pure ()
    let _ := (<- JR.call l_layer "setVisible_1" #[l_visible])
    JR.setField this "clicked" (JV.str "")
    JR.setField this "focused" (JV.bool false)
    JR.setField this "selected" (JR.asI (JV.int 0))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getField this "disabled")) (JV.int 0)) (do pure (<- JR.aget (<- JR.getField this "disabled") (JV.int 0)))) then
        let _ := (<- JR.call this "move_1" #[(JV.int 1)])
        pure ()
    pure JV.null


def m_reset_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    JR.setField this "lastFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "disabled")))) then break
            JR.aset (<- JR.getField this "disabled") l_i (JV.bool false)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call this "show_2" #[l_layer, (<- JR.getField this "initialVisibility")])
    pure JV.null


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (JR.not (<- JR.call l_layer "isVisible_0" #[])) (do pure (<- JR.eq (<- JR.alen (<- JR.getField this "names")) (JV.int 0)))) then
        return (JV.bool false)
    if JR.truth (<- JR.eq (<- JR.getField this "lastFrame") (<- JR.call l_state "frameIndex_0" #[])) then
        return (JR.not (<- JR.call (<- JR.getField this "clicked") "isEmpty_0" #[]))
    JR.setField this "lastFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    JR.setField this "clicked" (JV.str "")
    let mut l_hit : JV := (JR.asI (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.getField this "bounds")]))
    if JR.truth (<- JR.cand (<- JR.ge l_hit (JV.int 0)) (do pure (JR.not (<- JR.aget (<- JR.getField this "disabled") l_hit)))) then
        JR.setField this "selected" (JR.asI l_hit)
        JR.setField this "focused" (JV.bool true)
        JR.setField this "clicked" (<- JR.aget (<- JR.getField this "names") l_hit)
        pure ()
    else
        if JR.truth (<- JR.getField this "keyboard") then
            let mut l_next : JV := (<- JR.cor (<- JR.call l_state "justPressed_1" #[(<- JR.cond (<- JR.getField this "horizontal") (do pure (JV.str "Right")) (do pure (JV.str "Down")))]) (do pure (<- JR.call l_state "justPressed_1" #[(<- JR.cond (<- JR.getField this "horizontal") (do pure (JV.str "d")) (do pure (JV.str "s")))])))
            let mut l_previous : JV := (<- JR.cor (<- JR.call l_state "justPressed_1" #[(<- JR.cond (<- JR.getField this "horizontal") (do pure (JV.str "Left")) (do pure (JV.str "Up")))]) (do pure (<- JR.call l_state "justPressed_1" #[(<- JR.cond (<- JR.getField this "horizontal") (do pure (JV.str "a")) (do pure (JV.str "w")))])))
            if JR.truth (<- JR.cor l_next (do pure l_previous)) then
                let _ := (<- JR.call this "move_1" #[(<- JR.cond l_next (do pure (JV.int 1)) (do pure (JV.int (-1))))])
                JR.setField this "focused" (JV.bool true)
                pure ()
            if JR.truth (<- JR.cand (JR.not (<- JR.aget (<- JR.getField this "disabled") (<- JR.getField this "selected"))) (do pure ((<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Return")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Space")])))))) then
                JR.setField this "clicked" (<- JR.aget (<- JR.getField this "names") (<- JR.getField this "selected"))
                pure ()
            pure ()
    return (JR.not (<- JR.call (<- JR.getField this "clicked") "isEmpty_0" #[]))


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "names")))) then break
            let mut l_index : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) l_i)))
            let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") l_index)))
            let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_index (JV.int 1)))))
            let mut l_width : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_index (JV.int 2))))
            let mut l_height : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_index (JV.int 3))))
            if JR.truth (<- JR.aget (<- JR.getField this "disabled") l_i) then
                let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int (JR.wrapI 0x393939))])
                if true then
                    let mut l_row : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_row l_height)) then break
                        let _ := (<- JR.call l_graphics "fillRect_4" #[l_left, (<- JR.add l_top l_row), l_width, (JV.int 1)])
                        l_row := (JR.castLike l_row (<- JR.add l_row (JV.int 3)))
                        pure ()
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.getField this "focused") (do pure (<- JR.eq l_i (<- JR.getField this "selected")))) then
                    let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int (JR.wrapI 0xffffff))])
                    let _ := (<- JR.call l_graphics "drawRect_4" #[(<- JR.sub l_left (JV.int 2)), (<- JR.sub l_top (JV.int 2)), (<- JR.add l_width (JV.int 3)), (<- JR.add l_height (JV.int 3))])
                    pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_horizontal : JV := (JR.arg jargs 0)
    let mut l_keyboard : JV := (JR.arg jargs 1)
    let mut l_names : JV := (JR.arg jargs 2)
    let mut l_bounds : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "horizontal" l_horizontal
    JR.setField this "keyboard" l_keyboard
    JR.setField this "names" l_names
    JR.setField this "disabled" (<- JR.newArray "Z" 1 #[(<- JR.alen l_names)])
    JR.setField this "bounds" l_bounds
    pure this

initialize JR.registerClass {
    name := "GDTitleMenu",
    javaName := "org.allbinary.game.canvas.GDTitleMenu",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("horizontal", (JV.bool false)), ("keyboard", (JV.bool false)), ("names", JV.null), ("disabled", JV.null), ("bounds", JV.null), ("selected", (JV.int 0)), ("clicked", JV.null), ("lastFrame", (JV.long 0)), ("focused", (JV.bool false)), ("initialized", (JV.bool false)), ("initialVisibility", (JV.bool false))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("clicked_0", #[], false, m_clicked_0), 
        ("move_1", #["int"], false, m_move_1), 
        ("enable_2", #["String", "boolean"], false, m_enable_2), 
        ("show_2", #["GDGameLayer", "boolean"], false, m_show_2), 
        ("reset_1", #["GDGameLayer"], false, m_reset_1), 
        ("input_2", #["GDInstructionState", "GDGameLayer"], false, m_input_2), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_4", #["boolean", "boolean", "StringArr", "intArr"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTitleMenu


