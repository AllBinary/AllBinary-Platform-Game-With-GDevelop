-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSettingsDialog

def jfields (this : JV) : JM JV := do
    JR.setField this "rows" (<- JR.new "ArrayList" #[])
    JR.setField this "categories" (<- JR.new "ArrayList" #[])
    JR.setField this "previousScale" (JR.asD (JV.double 1.0))
    JR.setField this "lastInput" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "changed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "moved" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "clicked" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSettingsDialog" "EMPTY" (<- JR.new "GDSettingsDialog" #[(JV.bool false), (JV.bool false), (JV.bool false), (JV.bool false), (JV.str ""), (JV.str ""), (JV.str ""), (<- JR.newArray "I" 1 #[(JV.int 0)]), (<- JR.newArray "L" 1 #[(JV.int 0)])])
    pure JV.null


def m_add_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_item : JV := (JR.arg jargs 1)
    let mut l_caption : JV := (JR.arg jargs 2)
    let mut l_category : JV := (JR.arg jargs 3)
    for jeach0 in (<- JR.elements (<- JR.getField this "rows")) do
        let mut l_row : JV := jeach0
        if JR.truth (<- JR.call (<- JR.getField (<- JR.getField l_row "item") "id") "equals_1" #[(<- JR.getField l_item "id")]) then
            return JV.null
        pure ()
    let mut l_shared : JV := (<- JR.call (<- JR.getField l_state "dialogs") "register_3" #[l_state, this, l_item])
    let _ := (<- JR.call (<- JR.getField this "rows") "add_1" #[(<- JR.new "GDSettingsDialog_Row" #[l_shared, l_caption, l_category])])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "categories") "contains_1" #[l_category])) then
        let _ := (<- JR.call (<- JR.getField this "categories") "add_1" #[l_category])
        pure ()
    pure JV.null


def m_slider_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.arg jargs 1)
    let mut l_label : JV := (JR.arg jargs 2)
    let mut l_low : JV := (JR.asD (JR.arg jargs 3))
    let mut l_high : JV := (JR.asD (JR.arg jargs 4))
    let mut l_initial : JV := (JR.asD (JR.arg jargs 5))
    let mut l_step : JV := (JR.asD (JR.arg jargs 6))
    let mut l_suffix : JV := (JR.arg jargs 7)
    let mut l_group : JV := (JR.arg jargs 8)
    let _ := (<- JR.call this "add_4" #[l_state, (<- JR.new "GDSettingsDialog_Item" #[(<- JR.getStatic "GDSettingsDialog" "SLIDER"), l_id, l_low, l_high, l_step, l_initial, (<- JR.newArray "L" 1 #[(JV.int 0)]), l_suffix]), l_label, l_group])
    pure JV.null


def m_toggle_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.arg jargs 1)
    let mut l_label : JV := (JR.arg jargs 2)
    let mut l_on : JV := (JR.arg jargs 3)
    let mut l_group : JV := (JR.arg jargs 4)
    let _ := (<- JR.call this "add_4" #[l_state, (<- JR.new "GDSettingsDialog_Item" #[(<- JR.getStatic "GDSettingsDialog" "TOGGLE"), l_id, (JV.int 0), (JV.int 1), (JV.int 1), (<- JR.cond l_on (do pure (JV.int 1)) (do pure (JV.int 0))), (<- JR.newArray "L" 1 #[(JV.int 0)]), (JV.str "")]), l_label, l_group])
    pure JV.null


def m_choice_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.arg jargs 1)
    let mut l_label : JV := (JR.arg jargs 2)
    let mut l_values : JV := (JR.arg jargs 3)
    let mut l_initial : JV := (JR.asI (JR.arg jargs 4))
    let mut l_group : JV := (JR.arg jargs 5)
    let mut l_options : JV := (<- JR.call l_values "split_1" #[(JV.str ",")])
    let _ := (<- JR.call this "add_4" #[l_state, (<- JR.new "GDSettingsDialog_Item" #[(<- JR.getStatic "GDSettingsDialog" "CHOICE"), l_id, (JV.int 0), (<- JR.sub (<- JR.alen l_options) (JV.int 1)), (JV.int 1), l_initial, l_options, (JV.str "")]), l_label, l_group])
    pure JV.null


def m_describe_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_text : JV := (JR.arg jargs 1)
    for jeach1 in (<- JR.elements (<- JR.getField this "rows")) do
        let mut l_row : JV := jeach1
        if JR.truth (<- JR.call (<- JR.getField (<- JR.getField l_row "item") "id") "equals_1" #[l_id]) then
            JR.setField l_row "description" l_text
            pure ()
        pure ()
    pure JV.null


def m_reset_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "rows") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "categories") "clear_0" #[])
    JR.setField this "lastInput" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "moved" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "changed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "clicked" (JV.str "")
    let _ := (<- JR.call l_layer "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_open_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_layer "isVisible_0" #[])) (do pure (<- JR.getField this "freeze"))) then
        JR.setField this "previousScale" (JR.asD (<- JR.getField l_state "timeScale"))
        JR.setField l_state "timeScale" (JR.asD (JV.double 0.0))
        pure ()
    if JR.truth (JR.not (<- JR.getField this "pause")) then
        JR.setField (<- JR.getField l_state "dialogs") "active" (<- JR.getField this "storage")
        pure ()
    JR.setField this "page" (JR.asI (JV.int 0))
    JR.setField this "selection" (JR.asI (JV.int 0))
    JR.setField this "first" (JR.asI (JV.int 0))
    JR.setField this "lastInput" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "clicked" (JV.str "")
    let _ := (<- JR.call l_layer "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_close_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.getField this "freeze") then
        JR.setField l_state "timeScale" (JR.asD (<- JR.getField this "previousScale"))
        pure ()
    JR.setField this "closed" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    let _ := (<- JR.call l_layer "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_page_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "page"))


def m_rowCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "rows") "size_0" #[]))


def m_wasClosed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "closed") l_frame)


def m_moved_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "moved") l_frame)


def m_changed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "changed") l_frame)


def m_clicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.cand (JR.not (<- JR.call l_name "isEmpty_0" #[])) (do pure (<- JR.call (<- JR.getField this "clicked") "equalsIgnoreCase_1" #[l_name])))


def m_count_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "pause") then
        return (JR.asI (<- JR.alen (<- JR.getField this "buttons")))
    if JR.truth (<- JR.call (<- JR.getField this "categories") "isEmpty_0" #[]) then
        return (JR.asI (JV.int 0))
    let mut l_count : JV := (JR.asI (JV.int 0))
    let mut l_category : JV := (<- JR.call (<- JR.getField this "categories") "get_1" #[(<- JR.getField this "page")])
    for jeach2 in (<- JR.elements (<- JR.getField this "rows")) do
        let mut l_row : JV := jeach2
        if JR.truth (<- JR.call (<- JR.getField l_row "category") "equals_1" #[l_category]) then
            l_count := (JR.inc l_count)
            pure ()
        pure ()
    return (JR.asI l_count)


def m_row_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_category : JV := (<- JR.call (<- JR.getField this "categories") "get_1" #[(<- JR.getField this "page")])
    let mut l_current : JV := (JR.asI (JV.int 0))
    for jeach3 in (<- JR.elements (<- JR.getField this "rows")) do
        let mut l_row : JV := jeach3
        let jtemp3 : JV := l_current
        l_current := (JR.inc jtemp3)
        if JR.truth (<- JR.cand (<- JR.call (<- JR.getField l_row "category") "equals_1" #[l_category]) (do pure (<- JR.eq jtemp3 l_index))) then
            return l_row
        pure ()
    throw (<- JR.new "IndexOutOfBoundsException" #[(<- JR.concat (JV.str "Settings row ") l_index)])


def m_capacity_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "pause") then
        return (JR.asI (<- JR.alen (<- JR.getField this "buttons")))
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.div ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 22)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 2)))) ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 6)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 2)))))]))


def m_top_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 4)) (<- JR.mul ((<- JR.sub l_index (<- JR.getField this "first"))) ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 6)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 2)))))))


def m_contains_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bounds : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.aget l_bounds l_offset)) (do pure (<- JR.ge l_y (<- JR.aget l_bounds (<- JR.add l_offset (JV.int 1)))))) (do pure (<- JR.lt l_x (<- JR.add (<- JR.aget l_bounds l_offset) (<- JR.aget l_bounds (<- JR.add l_offset (JV.int 2))))))) (do pure (<- JR.lt l_y (<- JR.add (<- JR.aget l_bounds (<- JR.add l_offset (JV.int 1))) (<- JR.aget l_bounds (<- JR.add l_offset (JV.int 3)))))))


def m_adjust_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_item : JV := (JR.arg jargs 1)
    let mut l_desired : JV := (JR.asD (JR.arg jargs 2))
    let mut l_previous : JV := (JR.asD (<- JR.getField l_item "value"))
    let _ := (<- JR.call l_item "assign_1" #[l_desired])
    if JR.truth (<- JR.ne l_previous (<- JR.getField l_item "value")) then
        JR.setField this "changed" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
        let _ := (<- JR.call (<- JR.getField l_state "dialogs") "write_3" #[l_state, this, l_item])
        pure ()
    pure JV.null


def m_select_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.ne (<- JR.getField this "selection") l_index) then
        JR.setField this "moved" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
        pure ()
    JR.setField this "selection" (JR.asI l_index)
    JR.setField this "first" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "first"), l_index])]))
    if JR.truth (<- JR.ge l_index (<- JR.add (<- JR.getField this "first") (<- JR.call this "capacity_0" #[]))) then
        JR.setField this "first" (JR.asI (<- JR.add (<- JR.sub l_index (<- JR.call this "capacity_0" #[])) (JV.int 1)))
        pure ()
    pure JV.null


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    if JR.truth (<- JR.eq (<- JR.getField this "lastInput") l_frame) then
        return JV.null
    JR.setField this "lastInput" (JR.asJ l_frame)
    JR.setField this "clicked" (JV.str "")
    if JR.truth (JR.not (<- JR.call l_layer "isVisible_0" #[])) then
        return JV.null
    let mut l_px : JV := (JR.asI (<- JR.call l_state "dialogCoordinate_2" #[l_layer, (JV.bool true)]))
    let mut l_py : JV := (JR.asI (<- JR.call l_state "dialogCoordinate_2" #[l_layer, (JV.bool false)]))
    if JR.truth (<- JR.cor ((<- JR.cand (<- JR.getField this "closeOnEscape") (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Escape")])))) (do pure ((<- JR.cand (JR.not (<- JR.getField this "pause")) (do pure (<- JR.callStatic "GDSettingsDialog" "contains_4" #[(<- JR.getField this "bounds"), (JV.int 11), l_px, l_py])))))) then
        let _ := (<- JR.call this "close_2" #[l_state, l_layer])
        return JV.null
    if JR.truth (JR.not (<- JR.getField this "pause")) then
        if JR.truth (<- JR.callStatic "GDSettingsDialog" "contains_4" #[(<- JR.getField this "bounds"), (JV.int 15), l_px, l_py]) then
            for jeach4 in (<- JR.elements (<- JR.getField this "rows")) do
                let mut l_row : JV := jeach4
                let _ := (<- JR.call this "adjust_3" #[l_state, (<- JR.getField l_row "item"), (<- JR.getField (<- JR.getField l_row "item") "initial")])
                pure ()
            return JV.null
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call (<- JR.getField this "categories") "size_0" #[]) (JV.int 1)) (do pure (<- JR.ge l_py (<- JR.aget (<- JR.getField this "bounds") (JV.int 8))))) (do pure (<- JR.lt l_py (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 8)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 10)))))) (do pure (<- JR.ge l_px (<- JR.aget (<- JR.getField this "bounds") (JV.int 7))))) then
            let mut l_requested : JV := (JR.asI (<- JR.div ((<- JR.sub l_px (<- JR.aget (<- JR.getField this "bounds") (JV.int 7)))) ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 9)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 2))))))
            if JR.truth (<- JR.cand (<- JR.lt l_requested (<- JR.call (<- JR.getField this "categories") "size_0" #[])) (do pure (<- JR.ne l_requested (<- JR.getField this "page")))) then
                JR.setField this "page" (JR.asI l_requested)
                JR.setField this "first" (JR.asI (JV.int 0))
                JR.setField this "selection" (JR.asI (JV.int 0))
                JR.setField this "moved" (JR.asJ l_frame)
                pure ()
            return JV.null
        pure ()
    let mut l_count : JV := (JR.asI (<- JR.call this "count_0" #[]))
    if JR.truth (<- JR.eq l_count (JV.int 0)) then
        return JV.null
    if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Up")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "w")]))) then
        let _ := (<- JR.call this "select_2" #[l_state, (<- JR.rem ((<- JR.sub (<- JR.add (<- JR.getField this "selection") l_count) (JV.int 1))) l_count)])
        pure ()
    if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Down")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "s")]))) then
        let _ := (<- JR.call this "select_2" #[l_state, (<- JR.rem ((<- JR.add (<- JR.getField this "selection") (JV.int 1))) l_count)])
        pure ()
    let mut l_left : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 3)))
    let mut l_width : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 5)))
    let mut l_hit : JV := (JV.bool false)
    if JR.truth (<- JR.cand (<- JR.ge l_px l_left) (do pure (<- JR.lt l_px (<- JR.add l_left l_width)))) then
        if true then
            let mut l_i : JV := (JR.asI (<- JR.getField this "first"))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.callStatic "Math" "min_2" #[l_count, (<- JR.add (<- JR.getField this "first") (<- JR.call this "capacity_0" #[]))]))) then break
                if JR.truth (<- JR.cand (<- JR.ge l_py (<- JR.call this "top_1" #[l_i])) (do pure (<- JR.lt l_py (<- JR.add (<- JR.call this "top_1" #[l_i]) (<- JR.aget (<- JR.getField this "bounds") (JV.int 6)))))) then
                    let _ := (<- JR.call this "select_2" #[l_state, l_i])
                    l_hit := (JV.bool true)
                    break
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    let mut l_confirm : JV := (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Return")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Space")])))
    if JR.truth (<- JR.getField this "pause") then
        if JR.truth (<- JR.cor l_hit (do pure l_confirm)) then
            JR.setField this "clicked" (<- JR.aget (<- JR.getField this "buttons") (<- JR.getField this "selection"))
            let _ := (<- JR.call this "close_2" #[l_state, l_layer])
            pure ()
        return JV.null
    let mut l_previous : JV := (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Left")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "a")])))
    let mut l_next : JV := (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Right")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "d")])))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (JR.not l_hit) (do pure (JR.not l_previous))) (do pure (JR.not l_next))) (do pure (JR.not l_confirm))) then
        return JV.null
    let mut l_item : JV := (<- JR.getField (<- JR.call this "row_1" #[(<- JR.getField this "selection")]) "item")
    if JR.truth (<- JR.eq (<- JR.getField l_item "kind") (<- JR.getStatic "GDSettingsDialog" "TOGGLE")) then
        let _ := (<- JR.call this "adjust_3" #[l_state, l_item, (<- JR.cond (<- JR.ge (<- JR.getField l_item "value") (JV.double 0.5)) (do pure (JV.int 0)) (do pure (JV.int 1)))])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.getField l_item "kind") (<- JR.getStatic "GDSettingsDialog" "CHOICE")) then
            let mut l_step : JV := (JR.asI (<- JR.cond (<- JR.cor l_previous (do pure (<- JR.cand l_hit (do pure (<- JR.lt l_px (<- JR.add l_left (<- JR.div (<- JR.mul l_width (JV.int 3)) (JV.int 5)))))))) (do pure (JV.int (-1))) (do pure (JV.int 1))))
            let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField l_item "choices")))
            if JR.truth (<- JR.gt l_size (JV.int 0)) then
                let _ := (<- JR.call this "adjust_3" #[l_state, l_item, (<- JR.rem ((<- JR.add (<- JR.add (JR.toI (<- JR.getField l_item "value")) l_size) l_step)) l_size)])
                pure ()
            pure ()
        else
            if JR.truth l_hit then
                let mut l_sliderLeft : JV := (JR.asI (<- JR.add l_left (<- JR.div l_width (JV.int 2))))
                let mut l_fraction : JV := (JR.asD (<- JR.div (JR.toD ((<- JR.sub l_px l_sliderLeft))) (JR.toD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub (<- JR.div l_width (JV.int 2)) (JV.int 100))]))))
                let _ := (<- JR.call this "adjust_3" #[l_state, l_item, (<- JR.add (<- JR.getField l_item "low") (<- JR.mul ((<- JR.sub (<- JR.getField l_item "high") (<- JR.getField l_item "low"))) (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), l_fraction])])))])
                pure ()
            else
                if JR.truth (JR.not l_confirm) then
                    let _ := (<- JR.call this "adjust_3" #[l_state, l_item, (<- JR.add (<- JR.getField l_item "value") ((<- JR.cond l_previous (do pure (JR.neg (<- JR.getField l_item "step"))) (do pure (<- JR.getField l_item "step")))))])
                    pure ()
    pure JV.null


def m_box_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asI (JR.arg jargs 1))
    let mut l_top : JV := (JR.asI (JR.arg jargs 2))
    let mut l_w : JV := (JR.asI (JR.arg jargs 3))
    let mut l_h : JV := (JR.asI (JR.arg jargs 4))
    let mut l_color : JV := (JR.asI (JR.arg jargs 5))
    if JR.truth (<- JR.cor (<- JR.le l_w (JV.int 0)) (do pure (<- JR.le l_h (JV.int 0)))) then
        return JV.null
    let _ := (<- JR.call l_g "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_color)])
    if JR.truth (<- JR.cor (<- JR.lt l_w (JV.int 12)) (do pure (<- JR.lt l_h (JV.int 12)))) then
        let _ := (<- JR.call l_g "fillRect_4" #[l_left, l_top, l_w, l_h])
        return JV.null
    let _ := (<- JR.call l_g "fillRect_4" #[l_left, (<- JR.add l_top (JV.int 4)), l_w, (<- JR.sub l_h (JV.int 8))])
    let _ := (<- JR.call l_g "fillRect_4" #[(<- JR.add l_left (JV.int 1)), (<- JR.add l_top (JV.int 2)), (<- JR.sub l_w (JV.int 2)), (JV.int 2)])
    let _ := (<- JR.call l_g "fillRect_4" #[(<- JR.add l_left (JV.int 1)), (<- JR.sub (<- JR.add l_top l_h) (JV.int 4)), (<- JR.sub l_w (JV.int 2)), (JV.int 2)])
    let _ := (<- JR.call l_g "fillRect_4" #[(<- JR.add l_left (JV.int 2)), (<- JR.add l_top (JV.int 1)), (<- JR.sub l_w (JV.int 4)), (JV.int 1)])
    let _ := (<- JR.call l_g "fillRect_4" #[(<- JR.add l_left (JV.int 2)), (<- JR.sub (<- JR.add l_top l_h) (JV.int 2)), (<- JR.sub l_w (JV.int 4)), (JV.int 1)])
    let _ := (<- JR.call l_g "fillRect_4" #[(<- JR.add l_left (JV.int 4)), l_top, (<- JR.sub l_w (JV.int 8)), (JV.int 1)])
    let _ := (<- JR.call l_g "fillRect_4" #[(<- JR.add l_left (JV.int 4)), (<- JR.sub (<- JR.add l_top l_h) (JV.int 1)), (<- JR.sub l_w (JV.int 8)), (JV.int 1)])
    pure JV.null


def m_text_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_label : JV := (JR.arg jargs 1)
    let mut l_left : JV := (JR.asI (JR.arg jargs 2))
    let mut l_middle : JV := (JR.asI (JR.arg jargs 3))
    let mut l_color : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call l_g "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_color)])
    let _ := (<- JR.call l_g "drawString_4" #[l_label, l_left, (<- JR.sub l_middle (<- JR.div (<- JR.call (<- JR.call l_g "getFont_0" #[]) "getHeight_0" #[]) (JV.int 2))), (<- JR.bor (<- JR.getStatic "Graphics" "TOP") (<- JR.getStatic "Graphics" "LEFT"))])
    pure JV.null


def m_center_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_label : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_middle : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, l_label, (<- JR.sub l_x (<- JR.div (<- JR.call (<- JR.call l_g "getFont_0" #[]) "stringWidth_1" #[l_label]) (JV.int 2))), l_middle, (JV.int (JR.wrapI 0xffffff))])
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_original : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    let mut l_width : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)))
    let mut l_height : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)))
    let mut l_accent : JV := (JR.asI (<- JR.cond (<- JR.getField this "pause") (do pure (JV.int (JR.wrapI 0x9959ba))) (do pure (JV.int (JR.wrapI 0x316eaf)))))
    try
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_x (JV.int 16)), (<- JR.add l_y (JV.int 16)), (<- JR.sub l_width (JV.int 32)), (<- JR.sub l_height (JV.int 32)), (JV.int (JR.wrapI 0x172640))])
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 30)])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "title"), (<- JR.add l_x (<- JR.div l_width (JV.int 2))), (<- JR.add l_y (JV.int 58))])
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 22)])])
        if JR.truth (JR.not (<- JR.getField this "pause")) then
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 11))), (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 12))), (<- JR.aget (<- JR.getField this "bounds") (JV.int 13)), (<- JR.aget (<- JR.getField this "bounds") (JV.int 14)), (JV.int (JR.wrapI 0x953a64))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (JV.str "X"), (<- JR.add (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 11))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 13)) (JV.int 2))), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 12))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 14)) (JV.int 2)))])
            if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "categories") "size_0" #[]) (JV.int 1)) then
                if true then
                    let mut l_i : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "categories") "size_0" #[]))) then break
                        let mut l_left : JV := (JR.asI (<- JR.add (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 7))) (<- JR.mul l_i ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 9)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 2)))))))
                        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_left, (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 8))), (<- JR.aget (<- JR.getField this "bounds") (JV.int 9)), (<- JR.aget (<- JR.getField this "bounds") (JV.int 10)), (<- JR.cond (<- JR.eq l_i (<- JR.getField this "page")) (do pure l_accent) (do pure (JV.int (JR.wrapI 0x324763))))])
                        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.call (<- JR.getField this "categories") "get_1" #[l_i]), (<- JR.add l_left (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 9)) (JV.int 2))), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 8))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 10)) (JV.int 2)))])
                        l_i := (JR.inc l_i)
                        pure ()
                    pure ()
                pure ()
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 15))), (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 16))), (<- JR.aget (<- JR.getField this "bounds") (JV.int 17)), (<- JR.aget (<- JR.getField this "bounds") (JV.int 18)), (JV.int (JR.wrapI 0x804666))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "resetLabel"), (<- JR.add (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 15))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 17)) (JV.int 2))), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 16))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 18)) (JV.int 2)))])
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call this "count_0" #[]) (JV.int 0)) (do pure (JR.not (<- JR.call (<- JR.getField (<- JR.call this "row_1" #[(<- JR.getField this "selection")]) "description") "isEmpty_0" #[])))) (do pure (<- JR.gt l_width (JV.int 700)))) then
                let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (JV.int 18)])])
                let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.getField (<- JR.call this "row_1" #[(<- JR.getField this "selection")]) "description"), (<- JR.add (<- JR.add (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 15))) (<- JR.aget (<- JR.getField this "bounds") (JV.int 17))) (JV.int 14)), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 16))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 18)) (JV.int 2))), (JV.int (JR.wrapI 0xbbcde4))])
                let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 22)])])
                pure ()
            pure ()
        let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 3))))
        let mut l_w : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 5)))
        let mut l_h : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 6)))
        if true then
            let mut l_i : JV := (JR.asI (<- JR.getField this "first"))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.callStatic "Math" "min_2" #[(<- JR.call this "count_0" #[]), (<- JR.add (<- JR.getField this "first") (<- JR.call this "capacity_0" #[]))]))) then break
                let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.call this "top_1" #[l_i])))
                let mut l_middle : JV := (JR.asI (<- JR.add l_top (<- JR.div l_h (JV.int 2))))
                let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_left, l_top, l_w, l_h, (<- JR.cond (<- JR.eq l_i (<- JR.getField this "selection")) (do pure l_accent) (do pure (JV.int (JR.wrapI 0x2a415e))))])
                if JR.truth (<- JR.getField this "pause") then
                    let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.aget (<- JR.getField this "buttons") l_i), (<- JR.add l_left (<- JR.div l_w (JV.int 2))), l_middle])
                    pure ()
                else
                    let mut l_row : JV := (<- JR.call this "row_1" #[l_i])
                    let mut l_item : JV := (<- JR.getField l_row "item")
                    let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.getField l_row "caption"), (<- JR.add l_left (JV.int 16)), l_middle, (JV.int (JR.wrapI 0xffffff))])
                    if JR.truth (<- JR.eq (<- JR.getField l_item "kind") (<- JR.getStatic "GDSettingsDialog" "SLIDER")) then
                        let mut l_track : JV := (JR.asI (<- JR.add l_left (<- JR.div l_w (JV.int 2))))
                        let mut l_range : JV := (JR.asI (<- JR.sub (<- JR.div l_w (JV.int 2)) (JV.int 100)))
                        let mut l_fill : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul l_range ((<- JR.sub (<- JR.getField l_item "value") (<- JR.getField l_item "low")))) (<- JR.callStatic "Math" "max_2" #[(JV.double 0.000001), (<- JR.sub (<- JR.getField l_item "high") (<- JR.getField l_item "low"))]))])))
                        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_track, (<- JR.sub l_middle (JV.int 4)), l_range, (JV.int 8), (JV.int (JR.wrapI 0x101c2b))])
                        if JR.truth (<- JR.gt l_fill (JV.int 0)) then
                            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_track, (<- JR.sub l_middle (JV.int 4)), l_fill, (JV.int 8), (JV.int (JR.wrapI 0x88d9ed))])
                            pure ()
                        let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int (JR.wrapI 0xffffffff))])
                        let _ := (<- JR.call l_graphics "fillArc_6" #[(<- JR.sub (<- JR.add l_track l_fill) (JV.int 8)), (<- JR.sub l_middle (JV.int 8)), (JV.int 16), (JV.int 16), (JV.int 0), (JV.int 360)])
                        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.call l_item "label_0" #[]), (<- JR.sub (<- JR.add l_left l_w) (JV.int 51)), l_middle])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.getField l_item "kind") (<- JR.getStatic "GDSettingsDialog" "TOGGLE")) then
                            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.sub (<- JR.add l_left l_w) (JV.int 108)), (<- JR.add l_top (JV.int 14)), (JV.int 90), (<- JR.sub l_h (JV.int 28)), (<- JR.cond (<- JR.ge (<- JR.getField l_item "value") (JV.double 0.5)) (do pure (JV.int (JR.wrapI 0x267958))) (do pure (JV.int (JR.wrapI 0x536079))))])
                            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.call l_item "label_0" #[]), (<- JR.sub (<- JR.add l_left l_w) (JV.int 63)), l_middle])
                            pure ()
                        else
                            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.concat (<- JR.concat (JV.str "<  ") (<- JR.call l_item "label_0" #[])) (JV.str "  >")), (<- JR.add l_left (<- JR.div (<- JR.mul (JV.int 3) l_w) (JV.int 4))), l_middle])
                            pure ()
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    finally
        let _ := (<- JR.call l_graphics "setFont_1" #[l_original])
        let _ := (<- JR.call l_graphics "setColor_1" #[l_color])
        pure ()
    pure JV.null


def jinit_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pause : JV := (JR.arg jargs 0)
    let mut l_freeze : JV := (JR.arg jargs 1)
    let mut l_save : JV := (JR.arg jargs 2)
    let mut l_closeOnEscape : JV := (JR.arg jargs 3)
    let mut l_title : JV := (JR.arg jargs 4)
    let mut l_storage : JV := (JR.arg jargs 5)
    let mut l_resetLabel : JV := (JR.arg jargs 6)
    let mut l_bounds : JV := (JR.arg jargs 7)
    let mut l_buttons : JV := (JR.arg jargs 8)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "pause" l_pause
    JR.setField this "freeze" l_freeze
    JR.setField this "save" l_save
    JR.setField this "closeOnEscape" l_closeOnEscape
    JR.setField this "title" l_title
    JR.setField this "storage" l_storage
    JR.setField this "resetLabel" l_resetLabel
    JR.setField this "bounds" l_bounds
    JR.setField this "buttons" l_buttons
    pure this

initialize JR.registerClass {
    name := "GDSettingsDialog",
    javaName := "org.allbinary.game.canvas.GDSettingsDialog",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("pause", (JV.bool false)), ("freeze", (JV.bool false)), ("save", (JV.bool false)), ("closeOnEscape", (JV.bool false)), ("title", JV.null), ("storage", JV.null), ("resetLabel", JV.null), ("bounds", JV.null), ("buttons", JV.null), ("rows", JV.null), ("categories", JV.null), ("page", (JV.int 0)), ("selection", (JV.int 0)), ("first", (JV.int 0)), ("previousScale", (JV.double 0.0)), ("lastInput", (JV.long 0)), ("changed", (JV.long 0)), ("moved", (JV.long 0)), ("closed", (JV.long 0)), ("clicked", JV.null)],
    statics := #[("EMPTY", JV.null), ("SLIDER", (JR.asI (JV.int 0))), ("TOGGLE", (JR.asI (JV.int 1))), ("CHOICE", (JR.asI (JV.int 2)))],
    methods := #[
        ("add_4", #["GDInstructionState", "Item", "String", "String"], false, m_add_4), 
        ("slider_9", #["GDInstructionState", "String", "String", "double", "double", "double", "double", "String", "String"], false, m_slider_9), 
        ("toggle_5", #["GDInstructionState", "String", "String", "boolean", "String"], false, m_toggle_5), 
        ("choice_6", #["GDInstructionState", "String", "String", "String", "int", "String"], false, m_choice_6), 
        ("describe_2", #["String", "String"], false, m_describe_2), 
        ("reset_1", #["GDGameLayer"], false, m_reset_1), 
        ("open_2", #["GDInstructionState", "GDGameLayer"], false, m_open_2), 
        ("close_2", #["GDInstructionState", "GDGameLayer"], false, m_close_2), 
        ("page_0", #[], false, m_page_0), 
        ("rowCount_0", #[], false, m_rowCount_0), 
        ("wasClosed_1", #["long"], false, m_wasClosed_1), 
        ("moved_1", #["long"], false, m_moved_1), 
        ("changed_1", #["long"], false, m_changed_1), 
        ("clicked_1", #["String"], false, m_clicked_1), 
        ("count_0", #[], false, m_count_0), 
        ("row_1", #["int"], false, m_row_1), 
        ("capacity_0", #[], false, m_capacity_0), 
        ("top_1", #["int"], false, m_top_1), 
        ("contains_4", #["intArr", "int", "int", "int"], true, m_contains_4), 
        ("adjust_3", #["GDInstructionState", "Item", "double"], false, m_adjust_3), 
        ("select_2", #["GDInstructionState", "int"], false, m_select_2), 
        ("input_2", #["GDInstructionState", "GDGameLayer"], false, m_input_2), 
        ("box_6", #["Graphics", "int", "int", "int", "int", "int"], true, m_box_6), 
        ("text_5", #["Graphics", "String", "int", "int", "int"], true, m_text_5), 
        ("center_4", #["Graphics", "String", "int", "int"], true, m_center_4), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_9", #["boolean", "boolean", "boolean", "boolean", "String", "String", "String", "intArr", "StringArr"], false, jinit_9)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSettingsDialog


namespace jclass_GDSettingsDialog_Values

def jfields (this : JV) : JM JV := do
    JR.setField this "settings" (<- JR.new "HashMap" #[])
    JR.setField this "active" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_bind_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    JR.setField this "client" l_client
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "settings") "clear_0" #[])
    JR.setField this "active" (JV.str "")
    pure JV.null


def m_register_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_dialog : JV := (JR.arg jargs 1)
    let mut l_item : JV := (JR.arg jargs 2)
    JR.setField this "active" (<- JR.getField l_dialog "storage")
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.getField this "active") (JV.str "/")) (<- JR.getField l_item "id"))
    if JR.truth (<- JR.call (<- JR.getField this "settings") "containsKey_1" #[l_key]) then
        return (<- JR.call (<- JR.getField this "settings") "get_1" #[l_key])
    if JR.truth (<- JR.cand (<- JR.getField l_dialog "save") (do pure (JR.not (<- JR.call (<- JR.getField this "active") "isEmpty_0" #[])))) then
        let mut l_record : JV := (<- JR.call l_state "load_3" #[(<- JR.getField this "active"), (<- JR.getField this "client"), (JV.bool true)])
        if JR.truth (<- JR.call l_record "has_1" #[(<- JR.getField l_item "id")]) then
            let mut l_entry : JV := (<- JR.call l_record "get_1" #[(<- JR.getField l_item "id")])
            let mut l_number : JV := (<- JR.cond (<- JR.instanceOf l_entry "JSONObject") (do pure (<- JR.call (l_entry) "get_1" #[(JV.str "value")])) (do pure l_entry))
            let _ := (<- JR.call l_item "assign_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call l_number "toString_0" #[])])])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "settings") "put_2" #[l_key, l_item])
    return l_item


def m_write_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_dialog : JV := (JR.arg jargs 1)
    let mut l_item : JV := (JR.arg jargs 2)
    JR.setField this "active" (<- JR.getField l_dialog "storage")
    if JR.truth (<- JR.cand (<- JR.getField l_dialog "save") (do pure (JR.not (<- JR.call (<- JR.getField this "active") "isEmpty_0" #[])))) then
        let _ := (<- JR.call l_state "storeValue_5" #[(<- JR.getField this "active"), (<- JR.call l_state "load_3" #[(<- JR.getField this "active"), (<- JR.getField this "client"), (JV.bool false)]), (<- JR.getField l_item "id"), (<- JR.getField l_item "value"), (<- JR.getField this "client")])
        pure ()
    pure JV.null


def m_number_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.getField this "active") (JV.str "/")) l_id)
    return (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "settings") "containsKey_1" #[l_key]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "settings") "get_1" #[l_key]) "value")) (do pure (JV.int 0))))


def m_label_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.getField this "active") (JV.str "/")) l_id)
    return (<- JR.cond (<- JR.call (<- JR.getField this "settings") "containsKey_1" #[l_key]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "settings") "get_1" #[l_key]) "label_0" #[])) (do pure (JV.str "")))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSettingsDialog_Values",
    javaName := "org.allbinary.game.canvas.GDSettingsDialog$Values",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("settings", JV.null), ("active", JV.null), ("client", JV.null)],
    statics := #[],
    methods := #[
        ("bind_1", #["AbeClientInformationInterface"], false, m_bind_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("register_3", #["GDInstructionState", "GDSettingsDialog", "Item"], false, m_register_3), 
        ("write_3", #["GDInstructionState", "GDSettingsDialog", "Item"], false, m_write_3), 
        ("number_1", #["String"], false, m_number_1), 
        ("label_1", #["String"], false, m_label_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSettingsDialog_Values


namespace jclass_GDSettingsDialog_Item

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_assign_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requested : JV := (JR.asD (JR.arg jargs 0))
    let mut l_snapped : JV := (JR.asD (<- JR.add (<- JR.getField this "low") (<- JR.mul (<- JR.callStatic "Math" "round_1" #[(<- JR.div ((<- JR.sub l_requested (<- JR.getField this "low"))) (<- JR.getField this "step"))]) (<- JR.getField this "step"))))
    JR.setField this "value" (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "low"), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "high"), (<- JR.div (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_snapped (JV.double 1000000.0))]) (JV.double 1000000.0))])]))
    pure JV.null


def m_label_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "kind") (<- JR.getStatic "GDSettingsDialog" "TOGGLE")) then
        return (<- JR.cond (<- JR.ge (<- JR.getField this "value") (JV.double 0.5)) (do pure (JV.str "On")) (do pure (JV.str "Off")))
    if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField this "kind") (<- JR.getStatic "GDSettingsDialog" "CHOICE")) (do pure (<- JR.gt (<- JR.alen (<- JR.getField this "choices")) (JV.int 0)))) then
        return (<- JR.call (<- JR.aget (<- JR.getField this "choices") (JR.toI (<- JR.getField this "value"))) "trim_0" #[])
    return (<- JR.concat ((<- JR.cond (<- JR.eq (<- JR.getField this "value") (JR.toD (JR.toJ (<- JR.getField this "value")))) (do pure (<- JR.callStatic "Long" "toString_1" #[(JR.toJ (<- JR.getField this "value"))])) (do pure (<- JR.callStatic "Double" "toString_1" #[(<- JR.getField this "value")])))) (<- JR.getField this "suffix"))


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_kind : JV := (JR.asI (JR.arg jargs 0))
    let mut l_id : JV := (JR.arg jargs 1)
    let mut l_low : JV := (JR.asD (JR.arg jargs 2))
    let mut l_high : JV := (JR.asD (JR.arg jargs 3))
    let mut l_step : JV := (JR.asD (JR.arg jargs 4))
    let mut l_initial : JV := (JR.asD (JR.arg jargs 5))
    let mut l_choices : JV := (JR.arg jargs 6)
    let mut l_suffix : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "kind" (JR.asI l_kind)
    JR.setField this "id" l_id
    JR.setField this "low" (JR.asD l_low)
    JR.setField this "high" (JR.asD (<- JR.callStatic "Math" "max_2" #[l_low, l_high]))
    JR.setField this "step" (JR.asD (<- JR.cond (<- JR.gt l_step (JV.double 0.0)) (do pure l_step) (do pure (JV.int 1))))
    JR.setField this "initial" (JR.asD l_initial)
    JR.setField this "choices" l_choices
    JR.setField this "suffix" l_suffix
    let _ := (<- JR.call this "assign_1" #[l_initial])
    pure this

initialize JR.registerClass {
    name := "GDSettingsDialog_Item",
    javaName := "org.allbinary.game.canvas.GDSettingsDialog$Item",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("kind", (JV.int 0)), ("id", JV.null), ("low", (JV.double 0.0)), ("high", (JV.double 0.0)), ("step", (JV.double 0.0)), ("initial", (JV.double 0.0)), ("choices", JV.null), ("suffix", JV.null), ("value", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("assign_1", #["double"], false, m_assign_1), 
        ("label_0", #[], false, m_label_0), 
        ("jinit_8", #["int", "String", "double", "double", "double", "double", "StringArr", "String"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSettingsDialog_Item


namespace jclass_GDSettingsDialog_Row

def jfields (this : JV) : JM JV := do
    JR.setField this "description" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    let mut l_caption : JV := (JR.arg jargs 1)
    let mut l_category : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "item" l_item
    JR.setField this "caption" l_caption
    JR.setField this "category" l_category
    pure this

initialize JR.registerClass {
    name := "GDSettingsDialog_Row",
    javaName := "org.allbinary.game.canvas.GDSettingsDialog$Row",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("item", JV.null), ("caption", JV.null), ("category", JV.null), ("description", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["Item", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSettingsDialog_Row


