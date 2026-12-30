-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDUpgradePicker

def jfields (this : JV) : JM JV := do
    JR.setField this "cards" (<- JR.new "ArrayList" #[])
    JR.setField this "lastFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "pickedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "rerollFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "picked" (JV.str "")
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "previousScale" (JR.asD (JV.double 1.0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDUpgradePicker" "EMPTY" (<- JR.new "GDUpgradePicker" #[(JV.str ""), (JV.str ""), (JV.str ""), (JV.int 0), (JV.int 0), (JV.bool false), (JV.bool false), (JV.bool false)])
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "clear_0" #[])
    JR.setField this "title" (<- JR.getField this "originalTitle")
    JR.setField this "subtitle" (<- JR.getField this "originalSubtitle")
    JR.setField this "rerollText" (<- JR.getField this "originalRerollText")
    JR.setField this "rerolls" (JR.asI (<- JR.getField this "originalCount"))
    JR.setField this "opened" (JV.bool false)
    JR.setField this "lastFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "pickedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "rerollFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "picked" (JV.str "")
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "cards") "clear_0" #[])
    JR.setField this "focused" (JR.asI (JV.int 0))
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null


def m_add_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_title : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_icon : JV := (JR.arg jargs 3)
    let mut l_rarity : JV := (JR.arg jargs 4)
    let mut l_badge : JV := (JR.arg jargs 5)
    let mut l_stat : JV := (JR.arg jargs 6)
    let _ := (<- JR.call (<- JR.getField this "cards") "add_1" #[(<- JR.new "GDUpgradePicker_Card" #[l_id, l_title, l_description, l_icon, l_rarity, l_badge, l_stat])])
    pure JV.null


def m_count_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "cards") "size_0" #[]))


def m_isOpen_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "opened")


def m_rerolled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "rerollFrame") l_frame)


def m_wasPicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "pickedFrame") l_frame)


def m_picked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_id : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call this "wasPicked_1" #[l_frame]) (do pure (<- JR.call (<- JR.getField this "picked") "equals_1" #[l_id])))


def m_open_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (JR.not (<- JR.getField this "opened")) (do pure (<- JR.getField this "pause"))) then
        JR.setField this "previousScale" (JR.asD (<- JR.getField l_state "timeScale"))
        JR.setField l_state "timeScale" (JR.asD (JV.double 0.0))
        pure ()
    JR.setField this "opened" (JV.bool true)
    JR.setField this "lastFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    JR.setField this "focused" (JR.asI (JV.int 0))
    pure JV.null


def m_close_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.getField this "opened") (do pure (<- JR.getField this "pause"))) then
        JR.setField l_state "timeScale" (JR.asD (<- JR.getField this "previousScale"))
        pure ()
    JR.setField this "opened" (JV.bool false)
    pure JV.null


def m_layout_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_count : JV := (JR.asI (<- JR.call (<- JR.getField this "cards") "size_0" #[]))
    let mut l_length : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) ((<- JR.add l_count (JV.int 1))))))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.alen (<- JR.getField this "bounds")) l_length) (do pure (<- JR.eq (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)) l_width))) (do pure (<- JR.eq (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)) l_height))) then
        return JV.null
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[l_length])
    JR.aset (<- JR.getField this "bounds") (JV.int 0) (JR.asI l_width)
    JR.aset (<- JR.getField this "bounds") (JV.int 1) (JR.asI l_height)
    let mut l_gap : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "spacing"), (<- JR.div l_width ((<- JR.mul (JV.int 3) ((<- JR.add l_count (JV.int 1))))))]))
    let mut l_cardWidth : JV := (JR.asI (<- JR.div ((<- JR.sub l_width (<- JR.mul ((<- JR.add l_count (JV.int 1))) l_gap))) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_count])))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_count)) then break
            let mut l_start : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) l_i)))
            JR.aset (<- JR.getField this "bounds") l_start (JR.asI (<- JR.add l_gap (<- JR.mul l_i ((<- JR.add l_cardWidth l_gap)))))
            JR.aset (<- JR.getField this "bounds") (<- JR.add l_start (JV.int 1)) (JR.asI (<- JR.div l_height (JV.int 5)))
            JR.aset (<- JR.getField this "bounds") (<- JR.add l_start (JV.int 2)) (JR.asI l_cardWidth)
            JR.aset (<- JR.getField this "bounds") (<- JR.add l_start (JV.int 3)) (JR.asI (<- JR.div (<- JR.mul l_height (JV.int 3)) (JV.int 5)))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    JR.aset (<- JR.getField this "bounds") (<- JR.sub l_length (JV.int 4)) (JR.asI (<- JR.div l_width (JV.int 3)))
    JR.aset (<- JR.getField this "bounds") (<- JR.sub l_length (JV.int 3)) (JR.asI (<- JR.div (<- JR.mul l_height (JV.int 5)) (JV.int 6)))
    JR.aset (<- JR.getField this "bounds") (<- JR.sub l_length (JV.int 2)) (JR.asI (<- JR.div l_width (JV.int 3)))
    JR.aset (<- JR.getField this "bounds") (<- JR.sub l_length (JV.int 1)) (JR.asI (<- JR.div l_height (JV.int 8)))
    pure JV.null


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "opened")) (do pure (<- JR.eq (<- JR.getField this "lastFrame") l_frame))) (do pure (<- JR.call (<- JR.getField this "cards") "isEmpty_0" #[]))) (do pure (JR.not (<- JR.call l_layer "isVisible_0" #[])))) then
        return JV.null
    JR.setField this "lastFrame" (JR.asJ l_frame)
    let _ := (<- JR.call this "layout_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "width"), (<- JR.getField (<- JR.getField l_layer "gdObject") "height")])
    let mut l_hit : JV := (JR.asI (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.getField this "bounds")]))
    let mut l_count : JV := (JR.asI (<- JR.call (<- JR.getField this "cards") "size_0" #[]))
    if JR.truth (<- JR.cand (<- JR.getField this "escape") (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Escape")]))) then
        let _ := (<- JR.call this "close_1" #[l_state])
        return JV.null
    let mut l_selection : JV := (JR.asI l_hit)
    if JR.truth (<- JR.lt l_selection (JV.int 0)) then
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.callStatic "Math" "min_2" #[(JV.int 4), l_count]))) then break
                if JR.truth (<- JR.call l_state "justPressed_1" #[(<- JR.concat (JV.str "Num") ((<- JR.add l_i (JV.int 1))))]) then
                    l_selection := (JR.asI l_i)
                    break
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "rerolls") (JV.int 0)) (do pure ((<- JR.cor (<- JR.eq l_hit l_count) (do pure ((<- JR.cand (<- JR.lt l_selection (JV.int 0)) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "r")]))))))))) then
        JR.setField this "rerolls" (JR.dec (<- JR.getField this "rerolls"))
        JR.setField this "rerollFrame" (JR.asJ l_frame)
        return JV.null
    if JR.truth (<- JR.lt l_selection (JV.int 0)) then
        if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Right")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "d")]))) then
            JR.setField this "focused" (JR.asI (<- JR.rem ((<- JR.add (<- JR.getField this "focused") (JV.int 1))) l_count))
            pure ()
        else
            if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Left")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "a")]))) then
                JR.setField this "focused" (JR.asI (<- JR.rem ((<- JR.sub (<- JR.add (<- JR.getField this "focused") l_count) (JV.int 1))) l_count))
                pure ()
        if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Space")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Return")]))) then
            l_selection := (JR.asI (<- JR.getField this "focused"))
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.ge l_selection (JV.int 0)) (do pure (<- JR.lt l_selection l_count))) then
        JR.setField this "picked" (<- JR.getField (<- JR.call (<- JR.getField this "cards") "get_1" #[l_selection]) "id")
        JR.setField this "pickedFrame" (JR.asJ l_frame)
        let _ := (<- JR.call this "close_1" #[l_state])
        pure ()
    pure JV.null


def m_description_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_text : JV := (JR.arg jargs 1)
    let mut l_center : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_start : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt l_row (JV.int 3)) (do pure (<- JR.lt l_start (<- JR.call l_text "length_0" #[]))))) then break
            let mut l_end : JV := (JR.asI (<- JR.call l_text "length_0" #[]))
            repeat
                if !(JR.truth (<- JR.cand (<- JR.gt l_end (<- JR.add l_start (JV.int 1))) (do pure (<- JR.gt (<- JR.call l_font "stringWidth_1" #[(<- JR.call l_text "substring_2" #[l_start, l_end])]) l_width)))) then break
                l_end := (JR.dec l_end)
                pure ()
            if JR.truth (<- JR.lt l_end (<- JR.call l_text "length_0" #[])) then
                let mut l_space : JV := (JR.asI (<- JR.call l_text "lastIndexOf_2" #[(JV.char 32), l_end]))
                if JR.truth (<- JR.gt l_space l_start) then
                    l_end := (JR.asI l_space)
                    pure ()
                pure ()
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.call l_text "substring_2" #[l_start, l_end]), l_center, (<- JR.add l_y (<- JR.mul l_row (<- JR.call l_font "getHeight_0" #[])))])
            l_start := (JR.asI l_end)
            repeat
                if !(JR.truth (<- JR.cand (<- JR.lt l_start (<- JR.call l_text "length_0" #[])) (do pure (<- JR.eq (<- JR.call l_text "charAt_1" #[l_start]) (JV.char 32))))) then break
                l_start := (JR.inc l_start)
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "opened")) (do pure (<- JR.le l_width (JV.int 0)))) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    let _ := (<- JR.call this "layout_2" #[l_width, l_height])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    try
        if JR.truth (<- JR.getField this "darken") then
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_x, l_y, l_width, l_height, (JV.int (JR.wrapI 0x141a30))])
            pure ()
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (<- JR.callStatic "Math" "max_2" #[(JV.int 12), (<- JR.div l_height (JV.int 16))])])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "title"), (<- JR.add l_x (<- JR.div l_width (JV.int 2))), (<- JR.add l_y (<- JR.div l_height (JV.int 15)))])
        let mut l_regular : JV := (<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (<- JR.callStatic "Math" "max_2" #[(JV.int 10), (<- JR.div l_height (JV.int 30))])])
        let _ := (<- JR.call l_graphics "setFont_1" #[l_regular])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "subtitle"), (<- JR.add l_x (<- JR.div l_width (JV.int 2))), (<- JR.add l_y (<- JR.div l_height (JV.int 7)))])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "cards") "size_0" #[]))) then break
                let mut l_card : JV := (<- JR.call (<- JR.getField this "cards") "get_1" #[l_i])
                let mut l_offset : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) l_i)))
                let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") l_offset)))
                let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_offset (JV.int 1)))))
                let mut l_w : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_offset (JV.int 2))))
                let mut l_h : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_offset (JV.int 3))))
                let mut l_center : JV := (JR.asI (<- JR.add l_left (<- JR.div l_w (JV.int 2))))
                let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_left, l_top, l_w, l_h, (<- JR.cond (<- JR.eq l_i (<- JR.getField this "focused")) (do pure (JV.int (JR.wrapI 0xffffff))) (do pure (<- JR.call l_card "color_0" #[])))])
                let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_left (JV.int 4)), (<- JR.add l_top (JV.int 4)), (<- JR.sub l_w (JV.int 8)), (<- JR.sub l_h (JV.int 8)), (<- JR.cond (<- JR.eq l_i (<- JR.getField this "focused")) (do pure (JV.int (JR.wrapI 0x394575))) (do pure (JV.int (JR.wrapI 0x283253))))])
                let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.concat (<- JR.concat ((<- JR.add l_i (JV.int 1))) (JV.str "  ")) (<- JR.getField l_card "rarity")), (<- JR.add l_left (JV.int 14)), (<- JR.add l_top (<- JR.div l_h (JV.int 10))), (<- JR.call l_card "color_0" #[])])
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField l_card "badge"), l_center, (<- JR.add l_top (<- JR.div l_h (JV.int 4)))])
                let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (<- JR.callStatic "Math" "max_2" #[(JV.int 11), (<- JR.callStatic "Math" "min_2" #[(<- JR.div l_w (JV.int 10)), (<- JR.div l_h (JV.int 13))])])])])
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField l_card "title"), l_center, (<- JR.add l_top (<- JR.div (<- JR.mul l_h (JV.int 2)) (JV.int 5)))])
                let _ := (<- JR.call l_graphics "setFont_1" #[l_regular])
                let _ := (<- JR.callStatic "GDUpgradePicker" "description_5" #[l_graphics, (<- JR.getField l_card "description"), l_center, (<- JR.add l_top (<- JR.div (<- JR.mul l_h (JV.int 11)) (JV.int 20))), (<- JR.sub l_w (JV.int 26))])
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField l_card "stat"), l_center, (<- JR.add l_top (<- JR.div (<- JR.mul l_h (JV.int 7)) (JV.int 8)))])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_button : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getField this "bounds")) (JV.int 4)))
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") l_button)), (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_button (JV.int 1)))), (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_button (JV.int 2))), (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_button (JV.int 3))), (<- JR.cond (<- JR.gt (<- JR.getField this "rerolls") (JV.int 0)) (do pure (JV.int (JR.wrapI 0x395d90))) (do pure (JV.int (JR.wrapI 0x3e4353))))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField this "rerollText") (JV.str " (")) (<- JR.getField this "rerolls")) (JV.str ")")), (<- JR.add l_x (<- JR.div l_width (JV.int 2))), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_button (JV.int 1)))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_button (JV.int 3))) (JV.int 2)))])
        pure ()
    finally
        let _ := (<- JR.call l_graphics "setFont_1" #[l_font])
        let _ := (<- JR.call l_graphics "setColor_1" #[l_color])
        pure ()
    pure JV.null


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_subtitle : JV := (JR.arg jargs 1)
    let mut l_rerollText : JV := (JR.arg jargs 2)
    let mut l_rerolls : JV := (JR.asI (JR.arg jargs 3))
    let mut l_spacing : JV := (JR.asI (JR.arg jargs 4))
    let mut l_pause : JV := (JR.arg jargs 5)
    let mut l_darken : JV := (JR.arg jargs 6)
    let mut l_escape : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "originalTitle" l_title
    JR.setField this "originalSubtitle" l_subtitle
    JR.setField this "originalRerollText" l_rerollText
    JR.setField this "originalCount" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_rerolls]))
    JR.setField this "spacing" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_spacing]))
    JR.setField this "pause" l_pause
    JR.setField this "darken" l_darken
    JR.setField this "escape" l_escape
    let _ := (<- JR.call this "reset_0" #[])
    pure this

initialize JR.registerClass {
    name := "GDUpgradePicker",
    javaName := "org.allbinary.game.canvas.GDUpgradePicker",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("cards", JV.null), ("originalTitle", JV.null), ("originalSubtitle", JV.null), ("originalRerollText", JV.null), ("originalCount", (JV.int 0)), ("spacing", (JV.int 0)), ("pause", (JV.bool false)), ("darken", (JV.bool false)), ("escape", (JV.bool false)), ("lastFrame", (JV.long 0)), ("pickedFrame", (JV.long 0)), ("rerollFrame", (JV.long 0)), ("picked", JV.null), ("focused", (JV.int 0)), ("bounds", JV.null), ("opened", (JV.bool false)), ("previousScale", (JV.double 0.0)), ("title", JV.null), ("subtitle", JV.null), ("rerollText", JV.null), ("rerolls", (JV.int 0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("clear_0", #[], false, m_clear_0), 
        ("add_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_add_7), 
        ("count_0", #[], false, m_count_0), 
        ("isOpen_0", #[], false, m_isOpen_0), 
        ("rerolled_1", #["long"], false, m_rerolled_1), 
        ("wasPicked_1", #["long"], false, m_wasPicked_1), 
        ("picked_2", #["long", "String"], false, m_picked_2), 
        ("open_1", #["GDInstructionState"], false, m_open_1), 
        ("close_1", #["GDInstructionState"], false, m_close_1), 
        ("layout_2", #["int", "int"], false, m_layout_2), 
        ("input_2", #["GDInstructionState", "GDGameLayer"], false, m_input_2), 
        ("description_5", #["Graphics", "String", "int", "int", "int"], true, m_description_5), 
        ("paint_5", #["Graphics", "int", "int", "int", "int"], false, m_paint_5), 
        ("jinit_8", #["String", "String", "String", "int", "int", "boolean", "boolean", "boolean"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDUpgradePicker


namespace jclass_GDUpgradePicker_Card

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_color_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (JV.str "Legendary") "equalsIgnoreCase_1" #[(<- JR.getField this "rarity")]) then
        return (JR.asI (JV.int (JR.wrapI 0xffbd42)))
    if JR.truth (<- JR.call (JV.str "Epic") "equalsIgnoreCase_1" #[(<- JR.getField this "rarity")]) then
        return (JR.asI (JV.int (JR.wrapI 0xc48aff)))
    if JR.truth (<- JR.call (JV.str "Rare") "equalsIgnoreCase_1" #[(<- JR.getField this "rarity")]) then
        return (JR.asI (JV.int (JR.wrapI 0x61c9ff)))
    return (JR.asI (JV.int (JR.wrapI 0x7be3b2)))


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_title : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_icon : JV := (JR.arg jargs 3)
    let mut l_rarity : JV := (JR.arg jargs 4)
    let mut l_badge : JV := (JR.arg jargs 5)
    let mut l_stat : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" l_id
    JR.setField this "title" l_title
    JR.setField this "description" l_description
    JR.setField this "icon" l_icon
    JR.setField this "rarity" l_rarity
    JR.setField this "badge" l_badge
    JR.setField this "stat" l_stat
    pure this

initialize JR.registerClass {
    name := "GDUpgradePicker_Card",
    javaName := "org.allbinary.game.canvas.GDUpgradePicker$Card",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", JV.null), ("title", JV.null), ("description", JV.null), ("icon", JV.null), ("rarity", JV.null), ("badge", JV.null), ("stat", JV.null)],
    statics := #[],
    methods := #[
        ("color_0", #[], false, m_color_0), 
        ("jinit_7", #["String", "String", "String", "String", "String", "String", "String"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDUpgradePicker_Card


