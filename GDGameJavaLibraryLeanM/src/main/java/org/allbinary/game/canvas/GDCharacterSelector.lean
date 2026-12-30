-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCharacterSelector

def jfields (this : JV) : JM JV := do
    JR.setField this "cards" (<- JR.new "ArrayList" #[])
    JR.setField this "selected" (JV.str "")
    JR.setField this "lockedChoice" (JV.str "")
    JR.setField this "selectedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lockedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "inputFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDCharacterSelector" "EMPTY" (<- JR.new "GDCharacterSelector" #[(<- JR.newArray "L" 1 #[(JV.int 0)]), (<- JR.newArray "I" 1 #[(JV.int 0)]), (<- JR.newArray "L" 2 #[(JV.int 0)])])
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "cards") "clear_0" #[])
    JR.setField this "focused" (JR.asI (JV.int 0))
    JR.setField this "selected" (JV.str "")
    JR.setField this "lockedChoice" (JV.str "")
    JR.setField this "selectedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lockedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "inputFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null


def m_find_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "cards") "size_0" #[]))) then break
            if JR.truth (<- JR.call l_id "equals_1" #[(<- JR.getField (<- JR.call (<- JR.getField this "cards") "get_1" #[l_index]) "id")]) then
                return (JR.asI l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asI (JV.int (-1)))


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_card : JV := (JR.arg jargs 1)
    for jeach0 in (<- JR.elements (<- JR.getField this "animations")) do
        let mut l_frames : JV := jeach0
        if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen l_frames) (JV.int 1)) (do pure (<- JR.call (<- JR.aget l_frames (JV.int 0)) "equals_1" #[(<- JR.getField l_card "animation")]))) then
            JR.setField l_card "images" (<- JR.newArray "L" 1 #[(<- JR.sub (<- JR.alen l_frames) (JV.int 1))])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen l_frames))) then break
                    JR.aset (<- JR.getField l_card "images") (<- JR.sub l_i (JV.int 1)) (<- JR.aget (<- JR.call l_state "worldImage_1" #[(<- JR.aget l_frames l_i)]) (JV.int 0))
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            break
        pure ()
    let mut l_index : JV := (JR.asI (<- JR.call this "find_1" #[(<- JR.getField l_card "id")]))
    if JR.truth (<- JR.lt l_index (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "cards") "add_1" #[l_card])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "cards") "set_2" #[l_index, l_card])
        pure ()
    pure JV.null


def m_confirm_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_card : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    if JR.truth (<- JR.getField l_card "locked") then
        JR.setField this "lockedChoice" (<- JR.getField l_card "id")
        JR.setField this "lockedFrame" (JR.asJ l_frame)
        pure ()
    else
        JR.setField this "selected" (<- JR.getField l_card "id")
        JR.setField this "selectedFrame" (JR.asJ l_frame)
        pure ()
    pure JV.null


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "inputFrame") l_frame) (do pure (<- JR.call (<- JR.getField this "cards") "isEmpty_0" #[]))) (do pure (JR.not (<- JR.call l_layer "isVisible_0" #[])))) then
        return JV.null
    JR.setField this "inputFrame" (JR.asJ l_frame)
    let mut l_hit : JV := (JR.asI (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.getField this "bounds")]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_hit (JV.int 0)) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Left")]))) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "a")]))) then
        JR.setField this "focused" (JR.asI (<- JR.rem ((<- JR.sub (<- JR.add (<- JR.getField this "focused") (<- JR.call (<- JR.getField this "cards") "size_0" #[])) (JV.int 1))) (<- JR.call (<- JR.getField this "cards") "size_0" #[])))
        pure ()
    else
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_hit (JV.int 1)) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Right")]))) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "d")]))) then
            JR.setField this "focused" (JR.asI (<- JR.rem ((<- JR.add (<- JR.getField this "focused") (JV.int 1))) (<- JR.call (<- JR.getField this "cards") "size_0" #[])))
            pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_hit (JV.int 2)) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Return")]))) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Space")]))) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "NumpadReturn")]))) then
        let _ := (<- JR.call this "confirm_2" #[(<- JR.call (<- JR.getField this "cards") "get_1" #[(<- JR.getField this "focused")]), l_frame])
        pure ()
    pure JV.null


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_operation : JV := (JR.arg jargs 2)
    let mut l_frame : JV := (JR.asJ (<- JR.call (<- JR.getField l_data "state") "frameIndex_0" #[]))
    if JR.truth (<- JR.cor (<- JR.call (JV.str "WasItemSelected") "equals_1" #[l_operation]) (do pure (<- JR.call (JV.str "WasLockedItemChosen") "equals_1" #[l_operation]))) then
        let _ := (<- JR.call this "input_2" #[(<- JR.getField l_data "state"), l_layer])
        return (<- JR.cond (<- JR.call (JV.str "WasItemSelected") "equals_1" #[l_operation]) (do pure (<- JR.eq (<- JR.getField this "selectedFrame") l_frame)) (do pure (<- JR.eq (<- JR.getField this "lockedFrame") l_frame)))
    let mut l_id : JV := (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])])
    if JR.truth (<- JR.call (JV.str "AddItem") "equals_1" #[l_operation]) then
        let _ := (<- JR.call this "add_2" #[(<- JR.getField l_data "state"), (<- JR.new "GDCharacterSelector_Card" #[l_id, (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])]), (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 3)])]), (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 4)])])])])
        return (JV.bool true)
    let mut l_index : JV := (JR.asI (<- JR.call this "find_1" #[l_id]))
    if JR.truth (<- JR.lt l_index (JV.int 0)) then
        return (JV.bool false)
    let mut l_card : JV := (<- JR.call (<- JR.getField this "cards") "get_1" #[l_index])
    let jsw0 : JV := l_operation
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SetItemStats")] then
            jfall0 := true
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField l_card "stats")))) then break
                    JR.aset (<- JR.getField l_card "stats") l_i (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call l_data "n_1" #[(<- JR.add l_i (JV.int 2))])]))])])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "LockItem")] then
            jfall0 := true
            JR.setField l_card "locked" (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])])))
            JR.setField l_card "price" (JR.toI (<- JR.call l_data "n_1" #[(JV.int 3)]))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SelectItem")] then
            jfall0 := true
            JR.setField this "selected" l_id
            JR.setField this "focused" (JR.asI l_index)
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "FocusItem")] then
            jfall0 := true
            JR.setField this "focused" (JR.asI l_index)
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "ChooseItem")] then
            jfall0 := true
            let _ := (<- JR.call this "confirm_2" #[l_card, l_frame])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "IsItemLocked")] then
            jfall0 := true
            return (<- JR.getField l_card "locked")
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "SetItemStats"), (JV.str "LockItem"), (JV.str "SelectItem"), (JV.str "FocusItem"), (JV.str "ChooseItem"), (JV.str "IsItemLocked")]) then
            jfall0 := true
            return (JV.bool false)
        break
    return (JV.bool true)


def m_selected_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selected")


def m_lockedChoice_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lockedChoice")


def m_focused_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cond (<- JR.call (<- JR.getField this "cards") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "cards") "get_1" #[(<- JR.getField this "focused")]) "id")))


def m_button_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_bounds : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_label : JV := (JR.arg jargs 5)
    let mut l_start : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul l_index (JV.int 4))))
    let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.aget l_bounds l_start)))
    let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.aget l_bounds (<- JR.add l_start (JV.int 1)))))
    let mut l_width : JV := (JR.asI (<- JR.aget l_bounds (<- JR.add l_start (JV.int 2))))
    let mut l_height : JV := (JR.asI (<- JR.aget l_bounds (<- JR.add l_start (JV.int 3))))
    let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_left, l_top, l_width, l_height, (JV.int (JR.wrapI 0x3967a0))])
    let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, l_label, (<- JR.add l_left (<- JR.div l_width (JV.int 2))), (<- JR.add l_top (<- JR.div l_height (JV.int 2)))])
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.call (<- JR.getField this "cards") "isEmpty_0" #[]) then
        return JV.null
    let mut l_original : JV := (<- JR.call l_g "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_g "getColor_0" #[]))
    try
        let mut l_center : JV := (JR.asI (<- JR.add l_x (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)) (JV.int 2))))
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_x, l_y, (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)), (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)), (JV.int (JR.wrapI 0x14263e))])
        let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 32)])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.aget (<- JR.getField this "labels") (JV.int 0)), l_center, (<- JR.add l_y (JV.int 66))])
        if true then
            let mut l_delta : JV := (JR.asI (JV.int (-1)))
            let mut jfor3 := true
            repeat
                if !jfor3 then
                    l_delta := (JR.inc l_delta)
                    pure ()
                jfor3 := false
                if !(JR.truth (<- JR.le l_delta (JV.int 1))) then break
                if JR.truth (<- JR.ge (<- JR.callStatic "Math" "abs_1" #[l_delta]) (<- JR.call (<- JR.getField this "cards") "size_0" #[])) then
                    continue
                let mut l_card : JV := (<- JR.call (<- JR.getField this "cards") "get_1" #[(<- JR.callStatic "Math" "floorMod_2" #[(<- JR.add (<- JR.getField this "focused") l_delta), (<- JR.call (<- JR.getField this "cards") "size_0" #[])])])
                let mut l_mid : JV := (JR.asI (<- JR.add l_center (<- JR.mul l_delta (JV.int 258))))
                let mut l_top : JV := (JR.asI (<- JR.add (<- JR.add l_y (JV.int 128)) (<- JR.mul (JV.int 28) (<- JR.callStatic "Math" "abs_1" #[l_delta]))))
                let mut l_width : JV := (JR.asI (<- JR.cond (<- JR.eq l_delta (JV.int 0)) (do pure (JV.int 268)) (do pure (JV.int 190))))
                let mut l_height : JV := (JR.asI (<- JR.cond (<- JR.eq l_delta (JV.int 0)) (do pure (JV.int 362)) (do pure (JV.int 304))))
                let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.sub (<- JR.sub l_mid (<- JR.div l_width (JV.int 2))) (JV.int 3)), (<- JR.sub l_top (JV.int 3)), (<- JR.add l_width (JV.int 6)), (<- JR.add l_height (JV.int 6)), (<- JR.cond (<- JR.eq l_delta (JV.int 0)) (do pure (JV.int (JR.wrapI 0xe9c064))) (do pure (JV.int (JR.wrapI 0x344869))))])
                let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.sub l_mid (<- JR.div l_width (JV.int 2))), l_top, l_width, l_height, (JV.int (JR.wrapI 0x223957))])
                if JR.truth (<- JR.gt (<- JR.alen (<- JR.getField l_card "images")) (JV.int 0)) then
                    let mut l_image : JV := (<- JR.aget (<- JR.getField l_card "images") (JR.toI ((<- JR.rem ((<- JR.div (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (JV.long 120))) (JR.toJ (<- JR.alen (<- JR.getField l_card "images")))))))
                    let mut l_size : JV := (JR.asI (<- JR.cond (<- JR.eq l_delta (JV.int 0)) (do pure (JV.int 128)) (do pure (JV.int 92))))
                    let mut l_imageWidth : JV := (JR.asI (<- JR.call (<- JR.call l_image "getSource_0" #[]) "getWidth_0" #[]))
                    let mut l_imageHeight : JV := (JR.asI (<- JR.call (<- JR.call l_image "getSource_0" #[]) "getHeight_0" #[]))
                    let mut l_largest : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "max_2" #[l_imageWidth, l_imageHeight])]))
                    let mut l_w : JV := (JR.asI (<- JR.div (<- JR.mul l_imageWidth l_size) l_largest))
                    let mut l_h : JV := (JR.asI (<- JR.div (<- JR.mul l_imageHeight l_size) l_largest))
                    let _ := (<- JR.call l_image "draw_6" #[l_g, (<- JR.sub l_mid (<- JR.div l_w (JV.int 2))), (<- JR.add (<- JR.add l_top (JV.int 20)) (<- JR.div ((<- JR.sub l_size l_h)) (JV.int 2))), (JV.int 0), l_w, l_h])
                    pure ()
                let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 21)])])
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.getField l_card "name"), l_mid, (<- JR.sub (<- JR.add l_top l_height) (JV.int 176))])
                let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (JV.int 15)])])
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.getField l_card "description"), l_mid, (<- JR.sub (<- JR.add l_top l_height) (JV.int 148))])
                if true then
                    let mut l_i : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField l_card "stats")))) then break
                        let mut l_row : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.add l_top l_height) (JV.int 112)) (<- JR.mul (JV.int 27) l_i)))
                        let mut l_start : JV := (JR.asI (<- JR.add (<- JR.sub l_mid (<- JR.div l_width (JV.int 2))) (JV.int 82)))
                        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.aget (<- JR.getField this "labels") (<- JR.add l_i (JV.int 1))), (<- JR.add (<- JR.sub l_mid (<- JR.div l_width (JV.int 2))) (JV.int 44)), l_row])
                        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_start, (<- JR.sub l_row (JV.int 5)), (<- JR.sub l_width (JV.int 100)), (JV.int 10), (JV.int (JR.wrapI 0x14263e))])
                        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_start, (<- JR.sub l_row (JV.int 5)), (<- JR.div (<- JR.mul ((<- JR.sub l_width (JV.int 100))) (<- JR.aget (<- JR.getField l_card "stats") l_i)) (JV.int 100)), (JV.int 10), (JV.int (JR.wrapI 0x50d6bc))])
                        l_i := (JR.inc l_i)
                        pure ()
                    pure ()
                if JR.truth (<- JR.cor (<- JR.getField l_card "locked") (do pure (<- JR.call (<- JR.getField this "selected") "equals_1" #[(<- JR.getField l_card "id")]))) then
                    let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.cond (<- JR.getField l_card "locked") (do pure (<- JR.concat (<- JR.concat (<- JR.aget (<- JR.getField this "labels") (JV.int 6)) (JV.str " ")) (<- JR.getField l_card "price"))) (do pure (<- JR.aget (<- JR.getField this "labels") (JV.int 5)))), l_mid, (<- JR.sub (<- JR.add l_top l_height) (JV.int 24))])
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 23)])])
        let _ := (<- JR.callStatic "GDCharacterSelector" "button_6" #[l_g, (<- JR.getField this "bounds"), (JV.int 0), l_x, l_y, (JV.str "<")])
        let _ := (<- JR.callStatic "GDCharacterSelector" "button_6" #[l_g, (<- JR.getField this "bounds"), (JV.int 1), l_x, l_y, (JV.str ">")])
        let _ := (<- JR.callStatic "GDCharacterSelector" "button_6" #[l_g, (<- JR.getField this "bounds"), (JV.int 2), l_x, l_y, (<- JR.cond (<- JR.getField (<- JR.call (<- JR.getField this "cards") "get_1" #[(<- JR.getField this "focused")]) "locked") (do pure (<- JR.aget (<- JR.getField this "labels") (JV.int 6))) (do pure (<- JR.aget (<- JR.getField this "labels") (JV.int 4))))])
        pure ()
    finally
        let _ := (<- JR.call l_g "setFont_1" #[l_original])
        let _ := (<- JR.call l_g "setColor_1" #[l_color])
        pure ()
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_labels : JV := (JR.arg jargs 0)
    let mut l_bounds : JV := (JR.arg jargs 1)
    let mut l_animations : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "labels" l_labels
    JR.setField this "bounds" l_bounds
    JR.setField this "animations" l_animations
    pure this

initialize JR.registerClass {
    name := "GDCharacterSelector",
    javaName := "org.allbinary.game.canvas.GDCharacterSelector",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("cards", JV.null), ("labels", JV.null), ("bounds", JV.null), ("animations", JV.null), ("focused", (JV.int 0)), ("selected", JV.null), ("lockedChoice", JV.null), ("selectedFrame", (JV.long 0)), ("lockedFrame", (JV.long 0)), ("inputFrame", (JV.long 0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("find_1", #["String"], false, m_find_1), 
        ("add_2", #["GDInstructionState", "Card"], false, m_add_2), 
        ("confirm_2", #["Card", "long"], false, m_confirm_2), 
        ("input_2", #["GDInstructionState", "GDGameLayer"], false, m_input_2), 
        ("process_3", #["GDInstruction", "GDGameLayer", "String"], false, m_process_3), 
        ("selected_0", #[], false, m_selected_0), 
        ("lockedChoice_0", #[], false, m_lockedChoice_0), 
        ("focused_0", #[], false, m_focused_0), 
        ("button_6", #["Graphics", "intArr", "int", "int", "int", "String"], true, m_button_6), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_3", #["StringArr", "intArr", "StringArrArr"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCharacterSelector


namespace jclass_GDCharacterSelector_Card

def jfields (this : JV) : JM JV := do
    JR.setField this "stats" (<- JR.newArray "I" 1 #[(JV.int 3)])
    JR.setField this "images" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_animation : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" l_id
    JR.setField this "name" l_name
    JR.setField this "description" l_description
    JR.setField this "animation" l_animation
    pure this

initialize JR.registerClass {
    name := "GDCharacterSelector_Card",
    javaName := "org.allbinary.game.canvas.GDCharacterSelector$Card",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", JV.null), ("name", JV.null), ("description", JV.null), ("animation", JV.null), ("stats", JV.null), ("images", JV.null), ("locked", (JV.bool false)), ("price", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCharacterSelector_Card


