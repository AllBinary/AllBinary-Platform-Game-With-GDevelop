-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDWeaponHud

def jfields (this : JV) : JM JV := do
    JR.setField this "slots" (<- JR.new "ArrayList" #[])
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 2)])
    JR.setField this "changedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lastInput" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDWeaponHud" "EMPTY" (<- JR.new "GDWeaponHud" #[(JV.int 0), (JV.int 0), (JV.bool false)])
    pure JV.null


def m_setSlot_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_magazine : JV := (JR.asI (JR.arg jargs 2))
    let mut l_capacity : JV := (JR.asI (JR.arg jargs 3))
    let mut l_reserve : JV := (JR.asI (JR.arg jargs 4))
    let mut l_locked : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.cor (<- JR.lt l_index (JV.int 1)) (do pure (<- JR.gt l_index (JV.int 64)))) then
        return JV.null
    repeat
        if !(JR.truth (<- JR.lt (<- JR.call (<- JR.getField this "slots") "size_0" #[]) l_index)) then break
        let _ := (<- JR.call (<- JR.getField this "slots") "add_1" #[(<- JR.new "GDWeaponHud_Slot" #[])])
        pure ()
    let mut l_slot : JV := (<- JR.call (<- JR.getField this "slots") "get_1" #[(<- JR.sub l_index (JV.int 1))])
    JR.setField l_slot "name" l_name
    JR.setField l_slot "locked" l_locked
    let _ := (<- JR.callStatic "GDWeaponHud" "ammo_4" #[l_slot, l_magazine, l_capacity, l_reserve])
    if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField this "selected") (JV.int 0)) (do pure (JR.not l_locked))) then
        JR.setField this "selected" (JR.asI l_index)
        pure ()
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(<- JR.add (JV.int 2) (<- JR.mul (<- JR.call (<- JR.getField this "slots") "size_0" #[]) (JV.int 4)))])
    let mut l_step : JV := (JR.asI (<- JR.div (<- JR.getField this "width") (<- JR.call (<- JR.getField this "slots") "size_0" #[])))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "slots") "size_0" #[]))) then break
            let mut l_at : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) l_i)))
            JR.aset (<- JR.getField this "bounds") l_at (JR.asI (<- JR.mul l_step l_i))
            JR.aset (<- JR.getField this "bounds") (<- JR.add l_at (JV.int 1)) (JR.asI (<- JR.div (<- JR.mul (<- JR.getField this "height") (JV.int 2)) (JV.int 3)))
            JR.aset (<- JR.getField this "bounds") (<- JR.add l_at (JV.int 2)) (JR.asI (<- JR.sub l_step (JV.int 2)))
            JR.aset (<- JR.getField this "bounds") (<- JR.add l_at (JV.int 3)) (JR.asI (<- JR.div (<- JR.getField this "height") (JV.int 3)))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_ammo_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_slot : JV := (JR.arg jargs 0)
    let mut l_magazine : JV := (JR.asI (JR.arg jargs 1))
    let mut l_capacity : JV := (JR.asI (JR.arg jargs 2))
    let mut l_reserve : JV := (JR.asI (JR.arg jargs 3))
    JR.setField l_slot "capacity" (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_capacity])
    JR.setField l_slot "magazine" (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_slot "capacity"), l_magazine])
    JR.setField l_slot "reserve" l_reserve
    pure JV.null


def m_select_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_index (JV.int 1)) (do pure (<- JR.gt l_index (<- JR.call (<- JR.getField this "slots") "size_0" #[])))) (do pure (<- JR.eq (<- JR.getField this "selected") l_index))) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "slots") "get_1" #[(<- JR.sub l_index (JV.int 1))]) "locked"))) then
        return JV.null
    JR.setField this "selected" (JR.asI l_index)
    JR.setField this "changedFrame" (JR.asJ l_frame)
    pure JV.null


def m_selected_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "selected"))


def m_changed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "lastInput") l_frame) (do pure (<- JR.call l_state "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")]))) then
        JR.setField this "lastInput" (JR.asJ l_frame)
        let mut l_hit : JV := (JR.asI (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.getField this "bounds")]))
        if JR.truth (<- JR.ge l_hit (JV.int 0)) then
            let _ := (<- JR.call this "select_2" #[(<- JR.add l_hit (JV.int 1)), l_frame])
            pure ()
        else
            if JR.truth (<- JR.getField this "hotkeys") then
                if JR.truth (<- JR.cand (<- JR.call l_state "justPressed_1" #[(JV.str "q")]) (do pure (JR.not (<- JR.call (<- JR.getField this "slots") "isEmpty_0" #[])))) then
                    let _ := (<- JR.call this "select_2" #[(<- JR.add (<- JR.rem (<- JR.getField this "selected") (<- JR.call (<- JR.getField this "slots") "size_0" #[])) (JV.int 1)), l_frame])
                    pure ()
                if true then
                    let mut l_i : JV := (JR.asI (JV.int 1))
                    repeat
                        if !(JR.truth (<- JR.le l_i (<- JR.call (<- JR.getField this "slots") "size_0" #[]))) then break
                        if JR.truth (<- JR.call l_state "justPressed_1" #[(<- JR.concat (JV.str "Num") l_i)]) then
                            let _ := (<- JR.call this "select_2" #[l_i, l_frame])
                            pure ()
                        l_i := (JR.inc l_i)
                        pure ()
                    pure ()
                pure ()
        pure ()
    return (<- JR.eq (<- JR.getField this "changedFrame") l_frame)


def m_ammo_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_magazine : JV := (JR.asI (JR.arg jargs 0))
    let mut l_capacity : JV := (JR.asI (JR.arg jargs 1))
    let mut l_reserve : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.gt (<- JR.getField this "selected") (JV.int 0)) then
        let _ := (<- JR.callStatic "GDWeaponHud" "ammo_4" #[(<- JR.call (<- JR.getField this "slots") "get_1" #[(<- JR.sub (<- JR.getField this "selected") (JV.int 1))]), l_magazine, l_capacity, l_reserve])
        pure ()
    pure JV.null


def m_reload_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remaining : JV := (JR.asD (JR.arg jargs 0))
    let mut l_duration : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "remaining" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_remaining]))
    JR.setField this "duration" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_duration]))
    pure JV.null


def m_flash_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_empty : JV := (JR.arg jargs 1)
    JR.setField this "flashUntil" (JR.asJ (<- JR.add l_now (JR.toJ (<- JR.getStatic "GDWeaponHud" "FLASH_MILLIS"))))
    JR.setField this "flashColor" (JR.asI (<- JR.cond l_empty (do pure (<- JR.getStatic "GDWeaponHud" "LOW")) (do pure (<- JR.getStatic "GDWeaponHud" "TEXT"))))
    pure JV.null


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_now : JV := (JR.asJ (JR.arg jargs 3))
    if JR.truth (<- JR.eq (<- JR.getField this "selected") (JV.int 0)) then
        return JV.null
    let mut l_slot : JV := (<- JR.call (<- JR.getField this "slots") "get_1" #[(<- JR.sub (<- JR.getField this "selected") (JV.int 1))])
    let mut l_color : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    let mut l_accent : JV := (JR.asI (<- JR.cond (<- JR.lt l_now (<- JR.getField this "flashUntil")) (do pure (<- JR.getField this "flashColor")) (do pure (<- JR.cond (<- JR.cand (<- JR.ge (<- JR.getField l_slot "magazine") (JV.int 0)) (do pure (<- JR.le (<- JR.mul (<- JR.getField l_slot "magazine") (JV.int 4)) (<- JR.getField l_slot "capacity")))) (do pure (<- JR.getStatic "GDWeaponHud" "LOW")) (do pure (<- JR.getStatic "GDWeaponHud" "ACTIVE"))))))
    let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_x, l_y, (<- JR.getField this "width"), (<- JR.getField this "height"), (<- JR.getStatic "GDWeaponHud" "PANEL")])
    let mut l_label : JV := (<- JR.cond (<- JR.lt (<- JR.getField l_slot "magazine") (JV.int 0)) (do pure (JV.str "Unlimited")) (do pure (<- JR.concat (<- JR.concat (<- JR.getField l_slot "magazine") (JV.str " / ")) ((<- JR.cond (<- JR.lt (<- JR.getField l_slot "reserve") (JV.int 0)) (do pure (JV.str "Unlimited")) (do pure (<- JR.getField l_slot "reserve")))))))
    let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.getField l_slot "name"), (<- JR.add l_x (JV.int 8)), (<- JR.add l_y (<- JR.div (<- JR.getField this "height") (JV.int 6))), (<- JR.getStatic "GDWeaponHud" "TEXT")])
    let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, l_label, (<- JR.add l_x (JV.int 8)), (<- JR.add l_y (<- JR.div (<- JR.mul (<- JR.getField this "height") (JV.int 2)) (JV.int 5))), l_accent])
    let mut l_fill : JV := (JR.asD (<- JR.cond (<- JR.cand (<- JR.gt (<- JR.getField this "remaining") (JV.double 0.0)) (do pure (<- JR.gt (<- JR.getField this "duration") (JV.double 0.0)))) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (JV.double 1.0) (<- JR.div (<- JR.getField this "remaining") (<- JR.getField this "duration")))])) (do pure (<- JR.cond (<- JR.lt (<- JR.getField l_slot "magazine") (JV.int 0)) (do pure (JV.int 1)) (do pure (<- JR.div (JR.toD (<- JR.getField l_slot "magazine")) (<- JR.getField l_slot "capacity")))))))
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_accent)])
    let _ := (<- JR.call l_graphics "fillRect_4" #[(<- JR.add l_x (JV.int 8)), (<- JR.add l_y (<- JR.div (<- JR.mul (<- JR.getField this "height") (JV.int 11)) (JV.int 20))), (JR.toI ((<- JR.mul (JR.toD ((<- JR.sub (<- JR.getField this "width") (JV.int 16)))) l_fill))), (JV.int 4)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "slots") "size_0" #[]))) then break
            let mut l_at : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) l_i)))
            let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") l_at)))
            let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_at (JV.int 1)))))
            let mut l_w : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_at (JV.int 2))))
            let mut l_h : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_at (JV.int 3))))
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_left, l_top, l_w, l_h, (<- JR.cond (<- JR.eq (<- JR.getField this "selected") (<- JR.add l_i (JV.int 1))) (do pure l_accent) (do pure (<- JR.getStatic "GDWeaponHud" "DISABLED")))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.cond (<- JR.getField (<- JR.call (<- JR.getField this "slots") "get_1" #[l_i]) "locked") (do pure (JV.str "-")) (do pure (<- JR.callStatic "Integer" "toString_1" #[(<- JR.add l_i (JV.int 1))]))), (<- JR.sub (<- JR.add l_left (<- JR.div l_w (JV.int 2))) (JV.int 4)), (<- JR.add l_top (<- JR.div l_h (JV.int 2))), (<- JR.cond (<- JR.eq (<- JR.getField this "selected") (<- JR.add l_i (JV.int 1))) (do pure (<- JR.getStatic "GDWeaponHud" "PANEL")) (do pure (<- JR.getStatic "GDWeaponHud" "TEXT")))])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "setColor_1" #[l_color])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_hotkeys : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "hotkeys" l_hotkeys
    pure this

initialize JR.registerClass {
    name := "GDWeaponHud",
    javaName := "org.allbinary.game.canvas.GDWeaponHud",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("slots", JV.null), ("hotkeys", (JV.bool false)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("bounds", JV.null), ("selected", (JV.int 0)), ("changedFrame", (JV.long 0)), ("lastInput", (JV.long 0)), ("flashUntil", (JV.long 0)), ("flashColor", (JV.int 0)), ("remaining", (JV.double 0.0)), ("duration", (JV.double 0.0))],
    statics := #[("EMPTY", JV.null), ("PANEL", (JR.asI (JV.int (JR.wrapI 0x142231)))), ("TEXT", (JR.asI (JV.int (JR.wrapI 0xf3f6ff)))), ("ACTIVE", (JR.asI (JV.int (JR.wrapI 0x52dcff)))), ("LOW", (JR.asI (JV.int (JR.wrapI 0xff9455)))), ("DISABLED", (JR.asI (JV.int (JR.wrapI 0x405063)))), ("FLASH_MILLIS", (JR.asI (JV.int 120)))],
    methods := #[
        ("setSlot_6", #["int", "String", "int", "int", "int", "boolean"], false, m_setSlot_6), 
        ("ammo_4", #["Slot", "int", "int", "int"], true, m_ammo_4), 
        ("select_2", #["int", "long"], false, m_select_2), 
        ("selected_0", #[], false, m_selected_0), 
        ("changed_2", #["GDInstructionState", "GDGameLayer"], false, m_changed_2), 
        ("ammo_3", #["int", "int", "int"], false, m_ammo_3), 
        ("reload_2", #["double", "double"], false, m_reload_2), 
        ("flash_2", #["long", "boolean"], false, m_flash_2), 
        ("paint_4", #["Graphics", "int", "int", "long"], false, m_paint_4), 
        ("jinit_3", #["int", "int", "boolean"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWeaponHud


namespace jclass_GDWeaponHud_Slot

def jfields (this : JV) : JM JV := do
    JR.setField this "name" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDWeaponHud_Slot",
    javaName := "org.allbinary.game.canvas.GDWeaponHud$Slot",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("magazine", (JV.int 0)), ("capacity", (JV.int 0)), ("reserve", (JV.int 0)), ("locked", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWeaponHud_Slot


