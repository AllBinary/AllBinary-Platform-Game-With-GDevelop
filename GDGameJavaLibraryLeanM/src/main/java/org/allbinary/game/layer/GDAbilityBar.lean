-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDAbilityBar

def jfields (this : JV) : JM JV := do
    JR.setField this "slots" (<- JR.new "ArrayList" #[])
    JR.setField this "icons" (<- JR.new "ArrayList" #[])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDAbilityBar" "EMPTY" (<- JR.new "GDAbilityBar" #[])
    pure JV.null


def m_slot_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    for jeach1 in (<- JR.elements (<- JR.getField this "slots")) do
        let mut l_slot : JV := jeach1
        if JR.truth (<- JR.call (<- JR.getField l_slot "id") "equals_1" #[l_id]) then
            return l_slot
        pure ()
    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unknown ability ") l_id)])


def m_add_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_icon : JV := (JR.arg jargs 2)
    let mut l_key : JV := (JR.arg jargs 3)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 4))
    let mut l_maximum : JV := (JR.asI (JR.arg jargs 5))
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDAbilityBar" "EMPTY")) then
        throw (<- JR.new "IllegalStateException" #[(JV.str "Uninitialized ability bar")])
    let mut l_found : JV := (JV.bool false)
    for jeach2 in (<- JR.elements (<- JR.getField this "slots")) do
        let mut l_existing : JV := jeach2
        if JR.truth (<- JR.call (<- JR.getField l_existing "id") "equals_1" #[l_id]) then
            l_found := (JV.bool true)
            break
        pure ()
    let mut l_slot : JV := (<- JR.cond l_found (do pure (<- JR.call this "slot_1" #[l_id])) (do pure (<- JR.new "GDAbilityBar_Slot" #[])))
    JR.setField l_slot "id" l_id
    JR.setField l_slot "name" l_name
    JR.setField l_slot "key" l_key
    JR.setField l_slot "icon" (<- JR.call (<- JR.getField this "icons") "indexOf_1" #[l_icon])
    if JR.truth (<- JR.lt (<- JR.getField l_slot "icon") (JV.int 0)) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Missing ability icon ") l_icon)])
    JR.setField l_slot "interval" (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_seconds (JV.double 1000.0))])])
    JR.setField l_slot "maximum" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_maximum])
    let _ := (<- JR.call l_slot "reset_0" #[])
    if JR.truth (JR.not l_found) then
        let _ := (<- JR.call (<- JR.getField this "slots") "add_1" #[l_slot])
        pure ()
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    for jeach3 in (<- JR.elements (<- JR.getField this "slots")) do
        let mut l_item : JV := jeach3
        let _ := (<- JR.call l_item "reset_0" #[])
        pure ()
    pure JV.null


def m_lock_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_locked : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call this "slot_1" #[l_id]) "locked" l_locked
    pure JV.null


def m_highlight_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_active : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call this "slot_1" #[l_id]) "highlighted" l_active
    pure JV.null


def m_triggered_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.call this "slot_1" #[l_id]) "triggered")


def m_locked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.call this "slot_1" #[l_id]) "locked")


def m_charges_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.getField (<- JR.call this "slot_1" #[l_id]) "charges"))


def m_count_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "slots") "size_0" #[]))


def m_key_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.getField (<- JR.call (<- JR.getField this "slots") "get_1" #[l_index]) "key")


def m_keys_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "useKeys")


def m_remaining_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField (<- JR.call this "slot_1" #[l_id]) "deadline") (<- JR.getField this "time"))]))


def m_begin_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "time" (JR.asJ l_now)
    for jeach4 in (<- JR.elements (<- JR.getField this "slots")) do
        let mut l_item : JV := jeach4
        let _ := (<- JR.call l_item "advance_1" #[l_now])
        pure ()
    pure JV.null


def m_input_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_held : JV := (JR.arg jargs 1)
    let mut l_pressed : JV := (JR.arg jargs 2)
    let mut l_slot : JV := (<- JR.call (<- JR.getField this "slots") "get_1" #[l_index])
    if JR.truth (<- JR.cor l_pressed (do pure ((<- JR.cand l_held (do pure (JR.not (<- JR.getField l_slot "held"))))))) then
        let _ := (<- JR.call l_slot "trigger_1" #[(<- JR.getField this "time")])
        pure ()
    JR.setField l_slot "held" l_held
    pure JV.null


def m_at_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "slots") "size_0" #[]))) then break
            let mut l_dx : JV := (JR.asI (<- JR.sub (<- JR.sub l_x (<- JR.getField this "startX")) (<- JR.mul l_index (<- JR.getField this "stepX"))))
            let mut l_dy : JV := (JR.asI (<- JR.sub (<- JR.sub l_y (<- JR.getField this "startY")) (<- JR.mul l_index (<- JR.getField this "stepY"))))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_dx (JV.int 0)) (do pure (<- JR.lt l_dx (<- JR.getField this "size")))) (do pure (<- JR.ge l_dy (JV.int 0)))) (do pure (<- JR.lt l_dy (<- JR.getField this "size")))) then
                return (JR.asI l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asI (JV.int (-1)))


def m_click_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y1 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_index : JV := (JR.asI (<- JR.call this "at_2" #[l_x1, l_y1]))
    if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.eq l_index (<- JR.call this "at_2" #[l_x2, l_y2])))) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "slots") "get_1" #[l_index]) "trigger_1" #[(<- JR.getField this "time")])
        pure ()
    pure JV.null


def m_draw_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 4))
    let mut l_start : JV := (JR.asI (<- JR.sub (<- JR.getField this "size") l_rows))
    if JR.truth (<- JR.gt l_rows (JV.int 0)) then
        let mut l_offset : JV := (JR.asI (<- JR.add (<- JR.mul ((<- JR.add (<- JR.add (<- JR.getField this "height") (<- JR.mul (<- JR.div l_index (JV.int 4)) (<- JR.getField this "size"))) l_start)) (<- JR.getField this "stride")) (<- JR.mul (<- JR.rem l_index (JV.int 4)) (<- JR.getField this "size"))))
        let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), l_offset, (<- JR.getField this "stride"), l_x, (<- JR.add l_y l_start), (<- JR.getField this "size"), l_rows, (JV.bool true)])
        pure ()
    pure JV.null


def m_label_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_kind : JV := (JR.asI (JR.arg jargs 2))
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_first : JV := (JR.asI (<- JR.add (<- JR.getField this "height") (<- JR.mul (<- JR.getField this "size") ((<- JR.div ((<- JR.add (<- JR.call (<- JR.getField this "icons") "size_0" #[]) (JV.int 6))) (JV.int 4))))))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor1 := true
        repeat
            if !jfor1 then
                l_i := (JR.inc l_i)
                pure ()
            jfor1 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_value "length_0" #[]))) then break
            let mut l_glyph : JV := (JR.asI (<- JR.call (JV.str "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ") "indexOf_1" #[(<- JR.callStatic "Character" "toUpperCase_1" #[(<- JR.call l_value "charAt_1" #[l_i])])]))
            if JR.truth (<- JR.lt l_glyph (JV.int 0)) then
                continue
            let mut l_offset : JV := (JR.asI (<- JR.add (<- JR.mul ((<- JR.add l_first (<- JR.mul ((<- JR.add l_kind (<- JR.div l_glyph (JV.int 10)))) (JV.int 30)))) (<- JR.getField this "stride")) (<- JR.mul (<- JR.rem l_glyph (JV.int 10)) (JV.int 28))))
            let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), l_offset, (<- JR.getField this "stride"), (<- JR.add l_x (<- JR.mul l_i (JV.int 16))), l_y, (JV.int 28), (JV.int 30), (JV.bool true)])
            pure ()
        pure ()
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "stride"), l_x, l_y, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "slots") "size_0" #[]))) then break
            let mut l_slot : JV := (<- JR.call (<- JR.getField this "slots") "get_1" #[l_index])
            let mut l_left : JV := (JR.asI (<- JR.add (<- JR.add l_x (<- JR.getField this "startX")) (<- JR.mul l_index (<- JR.getField this "stepX"))))
            let mut l_top : JV := (JR.asI (<- JR.add (<- JR.add l_y (<- JR.getField this "startY")) (<- JR.mul l_index (<- JR.getField this "stepY"))))
            let _ := (<- JR.call this "draw_5" #[l_graphics, (<- JR.getField l_slot "icon"), l_left, l_top, (<- JR.getField this "size")])
            if JR.truth (<- JR.getField l_slot "highlighted") then
                let _ := (<- JR.call this "draw_5" #[l_graphics, (<- JR.add (<- JR.call (<- JR.getField this "icons") "size_0" #[]) (JV.int 1)), l_left, l_top, (<- JR.getField this "size")])
                pure ()
            if JR.truth (<- JR.getField l_slot "locked") then
                let _ := (<- JR.call this "draw_5" #[l_graphics, (<- JR.call (<- JR.getField this "icons") "size_0" #[]), l_left, l_top, (<- JR.getField this "size")])
                pure ()
            let mut l_remaining : JV := (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField l_slot "deadline") (<- JR.getField this "time"))]))
            if JR.truth (<- JR.cand (<- JR.gt l_remaining (JV.long 0)) (do pure (<- JR.gt (<- JR.getField l_slot "interval") (JV.int 0)))) then
                let _ := (<- JR.call this "draw_5" #[l_graphics, (<- JR.add (<- JR.call (<- JR.getField this "icons") "size_0" #[]) (JV.int 2)), l_left, l_top, (JR.toI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "size"), (<- JR.div (<- JR.mul l_remaining (JR.toJ (<- JR.getField this "size"))) (<- JR.getField l_slot "interval"))]))])
                let _ := (<- JR.call this "label_5" #[l_graphics, (<- JR.callStatic "Long" "toString_1" #[(<- JR.div ((<- JR.add l_remaining (JV.long 999))) (JV.long 1000))]), (JV.int 5), (<- JR.sub (<- JR.add l_left (<- JR.div (<- JR.getField this "size") (JV.int 2))) (JV.int 14)), (<- JR.sub (<- JR.add l_top (<- JR.div (<- JR.getField this "size") (JV.int 2))) (JV.int 12))])
                pure ()
            if JR.truth (<- JR.getField this "useKeys") then
                let _ := (<- JR.call this "label_5" #[l_graphics, (<- JR.getField l_slot "key"), (JV.int 0), l_left, (<- JR.sub l_top (JV.int 3))])
                pure ()
            if JR.truth (<- JR.gt (<- JR.getField l_slot "maximum") (JV.int 0)) then
                let _ := (<- JR.call this "label_5" #[l_graphics, (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField l_slot "charges")]), (JV.int 4), (<- JR.sub (<- JR.add l_left (<- JR.getField this "size")) (JV.int 29)), (<- JR.sub (<- JR.add l_top (<- JR.getField this "size")) (JV.int 31))])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_atlas : JV := (JR.arg jargs 0)
    let mut l_names : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    let mut l_size : JV := (JR.asI (JR.arg jargs 6))
    let mut l_spacing : JV := (JR.asI (JR.arg jargs 7))
    let mut l_vertical : JV := (JR.arg jargs 8)
    let mut l_keys : JV := (JR.arg jargs 9)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "startX" (JR.asI l_x)
    JR.setField this "startY" (JR.asI l_y)
    JR.setField this "size" (JR.asI l_size)
    JR.setField this "stepX" (JR.asI (<- JR.cond l_vertical (do pure (JV.int 0)) (do pure (<- JR.add l_size l_spacing))))
    JR.setField this "stepY" (JR.asI (<- JR.cond l_vertical (do pure (<- JR.add l_size l_spacing)) (do pure (JV.int 0))))
    JR.setField this "useKeys" l_keys
    for jeach0 in (<- JR.elements (<- JR.call l_names "split_1" #[(JV.str ",")])) do
        let mut l_icon : JV := jeach0
        let _ := (<- JR.call (<- JR.getField this "icons") "add_1" #[l_icon])
        pure ()
    let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_atlas])
    JR.setField this "stride" (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "stride") (<- JR.call l_image "getHeight_0" #[]))])
    let _ := (<- JR.call l_image "getRGB_7" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "stride"), (JV.int 0), (JV.int 0), (<- JR.getField this "stride"), (<- JR.call l_image "getHeight_0" #[])])
    pure this

initialize JR.registerClass {
    name := "GDAbilityBar",
    javaName := "org.allbinary.game.layer.GDAbilityBar",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("slots", JV.null), ("icons", JV.null), ("startX", (JV.int 0)), ("startY", (JV.int 0)), ("stepX", (JV.int 0)), ("stepY", (JV.int 0)), ("size", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("stride", (JV.int 0)), ("pixels", JV.null), ("useKeys", (JV.bool false)), ("time", (JV.long 0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("slot_1", #["String"], false, m_slot_1), 
        ("add_6", #["String", "String", "String", "String", "double", "int"], false, m_add_6), 
        ("reset_0", #[], false, m_reset_0), 
        ("lock_2", #["String", "boolean"], false, m_lock_2), 
        ("highlight_2", #["String", "boolean"], false, m_highlight_2), 
        ("triggered_1", #["String"], false, m_triggered_1), 
        ("locked_1", #["String"], false, m_locked_1), 
        ("charges_1", #["String"], false, m_charges_1), 
        ("count_0", #[], false, m_count_0), 
        ("key_1", #["int"], false, m_key_1), 
        ("keys_0", #[], false, m_keys_0), 
        ("remaining_1", #["String"], false, m_remaining_1), 
        ("begin_1", #["long"], false, m_begin_1), 
        ("input_3", #["int", "boolean", "boolean"], false, m_input_3), 
        ("at_2", #["int", "int"], false, m_at_2), 
        ("click_4", #["int", "int", "int", "int"], false, m_click_4), 
        ("draw_5", #["Graphics", "int", "int", "int", "int"], false, m_draw_5), 
        ("label_5", #["Graphics", "String", "int", "int", "int"], false, m_label_5), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_10", #["String", "String", "int", "int", "int", "int", "int", "int", "boolean", "boolean"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDAbilityBar


namespace jclass_GDAbilityBar_Slot

def jfields (this : JV) : JM JV := do
    JR.setField this "id" (JV.str "")
    JR.setField this "name" (JV.str "")
    JR.setField this "key" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "deadline" (JR.asJ (JV.long 0))
    JR.setField this "charges" (JR.asI (<- JR.getField this "maximum"))
    pure JV.null


def m_advance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "triggered" (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "deadline") (JV.long 0)) (do pure (<- JR.gt (<- JR.getField this "deadline") l_now))) then
        return JV.null
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "maximum") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "charges") (<- JR.getField this "maximum")))) then
        JR.setField this "charges" (JR.inc (<- JR.getField this "charges"))
        pure ()
    JR.setField this "deadline" (JR.asJ (<- JR.cond (<- JR.lt (<- JR.getField this "charges") (<- JR.getField this "maximum")) (do pure (<- JR.add l_now (<- JR.getField this "interval"))) (do pure (JV.int 0))))
    pure JV.null


def m_trigger_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.getField this "locked") (do pure (<- JR.getField this "triggered"))) (do pure ((<- JR.cond (<- JR.eq (<- JR.getField this "maximum") (JV.int 0)) (do pure (<- JR.gt (<- JR.getField this "deadline") l_now)) (do pure (<- JR.eq (<- JR.getField this "charges") (JV.int 0))))))) then
        return JV.null
    if JR.truth (<- JR.gt (<- JR.getField this "maximum") (JV.int 0)) then
        JR.setField this "charges" (JR.dec (<- JR.getField this "charges"))
        pure ()
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "interval") (JV.long 0)) (do pure (<- JR.eq (<- JR.getField this "deadline") (JV.long 0)))) then
        JR.setField this "deadline" (JR.asJ (<- JR.add l_now (<- JR.getField this "interval")))
        pure ()
    JR.setField this "triggered" (JV.bool true)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDAbilityBar_Slot",
    javaName := "org.allbinary.game.layer.GDAbilityBar$Slot",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", JV.null), ("name", JV.null), ("key", JV.null), ("icon", (JV.int 0)), ("interval", (JV.long 0)), ("deadline", (JV.long 0)), ("maximum", (JV.int 0)), ("charges", (JV.int 0)), ("locked", (JV.bool false)), ("highlighted", (JV.bool false)), ("triggered", (JV.bool false)), ("held", (JV.bool false))],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("advance_1", #["long"], false, m_advance_1), 
        ("trigger_1", #["long"], false, m_trigger_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDAbilityBar_Slot


