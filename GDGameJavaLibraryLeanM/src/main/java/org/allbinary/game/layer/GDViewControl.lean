-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDViewControl

def jfields (this : JV) : JM JV := do
    JR.setField this "thickness" (JR.asI (JV.int 1))
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "filledWidth" (JR.asI (JV.int (-1)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDViewControl" "EMPTY" (<- JR.new "GDViewControl" #[])
    pure JV.null


def m_meter_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 2))
    let mut l_value : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_width (JV.int 1)) (do pure (<- JR.lt l_height (JV.int 1)))) (do pure (<- JR.gt l_width (JV.int 4096)))) (do pure (<- JR.gt l_height (JV.int 4096)))) (do pure (<- JR.gt (<- JR.mul l_width l_height) (JV.int 4194304)))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Invalid continuous bar dimensions")])
    let _ := (<- JR.call this "slider_8" #[l_width, l_height, (JV.int 1), (JV.int (JR.wrapI 0x1877d3)), (JV.int 0), l_maximum, (JV.int 0), l_value])
    JR.setField this "readOnly" (JV.bool true)
    JR.setField this "topAligned" (JV.bool true)
    pure JV.null


def m_maximum_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "high"))


def m_isMeter_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "topAligned")


def m_parseColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tint : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call l_tint "replace_2" #[(JV.str " "), (JV.str "")])]))


def m_slider_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_length : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_thumb : JV := (JR.asI (JR.arg jargs 2))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 3))
    let mut l_minimum : JV := (JR.asD (JR.arg jargs 4))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 5))
    let mut l_interval : JV := (JR.asD (JR.arg jargs 6))
    let mut l_initial : JV := (JR.asD (JR.arg jargs 7))
    JR.setField this "width" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_length]))
    JR.setField this "trackHeight" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_height]))
    JR.setField this "size" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_thumb]))
    JR.setField this "color" (JR.asI l_tint)
    JR.setField this "low" (JR.asD l_minimum)
    JR.setField this "high" (JR.asD l_maximum)
    JR.setField this "spacing" (JR.asD l_interval)
    let _ := (<- JR.call this "setValue_1" #[l_initial])
    pure JV.null


def m_checkbox_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_side : JV := (JR.asI (JR.arg jargs 0))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 1))
    let mut l_initial : JV := (JR.arg jargs 2)
    JR.setField this "checkbox" (JV.bool true)
    JR.setField this "color" (JR.asI l_tint)
    JR.setField this "size" (JR.asI l_side)
    JR.setField this "checked" l_initial
    pure JV.null


def m_setChecked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "checked" l_value
    pure JV.null


def m_setReadOnly_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_readOnly : JV := (JR.arg jargs 0)
    JR.setField this "readOnly" l_readOnly
    pure JV.null


def m_checked_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "checked")


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_next : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "value" (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "high"), (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "low"), l_next])]))
    pure JV.null


def m_setMaximum_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "high" (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "low"), l_maximum]))
    let _ := (<- JR.call this "setValue_1" #[(<- JR.getField this "value")])
    pure JV.null


def m_value_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "value"))


def m_contains_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.getField this "readOnly") then
        return (JV.bool false)
    if JR.truth (<- JR.getField this "checkbox") then
        return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (JV.int 0)) (do pure (<- JR.ge l_y (JV.int 0)))) (do pure (<- JR.lt l_x (<- JR.getField this "size")))) (do pure (<- JR.lt l_y (<- JR.getField this "size"))))
    return (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.getField this "border")) (do pure (<- JR.ge l_x (<- JR.div (JR.neg (<- JR.getField this "size")) (JV.int 2))))) (do pure (<- JR.le l_x (<- JR.add (<- JR.getField this "width") (<- JR.div (<- JR.getField this "size") (JV.int 2)))))) (do pure (<- JR.le (<- JR.callStatic "Math" "abs_1" #[l_y]) (<- JR.getField this "size"))))


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_press : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.getField this "readOnly") then
        return JV.null
    if JR.truth (<- JR.getField this "checkbox") then
        if JR.truth l_press then
            JR.setField this "checked" (JR.not (<- JR.getField this "checked"))
            pure ()
        return JV.null
    let mut l_offset : JV := (JR.asD (<- JR.div (<- JR.mul (JR.toD l_x) ((<- JR.sub (<- JR.getField this "high") (<- JR.getField this "low")))) (JR.toD (<- JR.getField this "width"))))
    if JR.truth (<- JR.gt (<- JR.getField this "spacing") (JV.double 0.0)) then
        let mut l_ticks : JV := (JR.asJ (<- JR.callStatic "Math" "round_1" #[(<- JR.div l_offset (<- JR.getField this "spacing"))]))
        let mut l_inverse : JV := (JR.asD (<- JR.div (JV.double 1.0) (<- JR.getField this "spacing")))
        let _ := (<- JR.call this "setValue_1" #[(<- JR.add (<- JR.getField this "low") ((<- JR.cond (<- JR.eq l_inverse (<- JR.callStatic "Math" "rint_1" #[l_inverse])) (do pure (<- JR.div (JR.toD l_ticks) l_inverse)) (do pure (<- JR.mul (JR.toD l_ticks) (<- JR.getField this "spacing"))))))])
        pure ()
    else
        let _ := (<- JR.call this "setValue_1" #[(<- JR.add (<- JR.getField this "low") l_offset)])
        pure ()
    pure JV.null


def m_rectangle_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y1 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 4))
    JR.setField this "border" (JV.bool true)
    JR.setField this "drawBorder" (JV.bool true)
    JR.setField this "left" (JR.asI l_x1)
    JR.setField this "top" (JR.asI l_y1)
    JR.setField this "right" (JR.asI l_x2)
    JR.setField this "bottom" (JR.asI l_y2)
    JR.setField this "color" (JR.asI l_tint)
    pure JV.null


def m_beginFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "drawBorder" (JV.bool false)
    pure JV.null


def m_paintMeter_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_filled : JV := (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField this "high") (<- JR.getField this "low")) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toD (<- JR.getField this "width")) ((<- JR.sub (<- JR.getField this "value") (<- JR.getField this "low")))) ((<- JR.sub (<- JR.getField this "high") (<- JR.getField this "low"))))]))) (do pure (JV.int 0))))
    let mut l_length : JV := (JR.asI (<- JR.mul (<- JR.getField this "width") (<- JR.getField this "trackHeight")))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne l_length (<- JR.alen (<- JR.getField this "pixels"))) (do pure (<- JR.ne l_filled (<- JR.getField this "filledWidth")))) (do pure (<- JR.ne (<- JR.getField this "lineColor") (<- JR.getField this "color")))) then
        if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "pixels")) l_length) then
            JR.setField this "pixels" (<- JR.newArray "I" 1 #[l_length])
            pure ()
        JR.setField this "lineColor" (JR.asI (<- JR.getField this "color"))
        JR.setField this "filledWidth" (JR.asI l_filled)
        let mut l_paint : JV := (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "color")))
        if true then
            let mut l_column : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_column (<- JR.getField this "width"))) then break
                JR.aset (<- JR.getField this "pixels") l_column (JR.asI (<- JR.cond (<- JR.lt l_column l_filled) (do pure l_paint) (do pure (JV.int (JR.wrapI 0x609ba9b8)))))
                l_column := (JR.inc l_column)
                pure ()
            pure ()
        if true then
            let mut l_offset : JV := (JR.asI (<- JR.getField this "width"))
            repeat
                if !(JR.truth (<- JR.lt l_offset l_length)) then break
                let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "pixels"), l_offset, (<- JR.getField this "width")])
                l_offset := (JR.castLike l_offset (<- JR.add l_offset (<- JR.getField this "width")))
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "width"), l_x, (<- JR.cond (<- JR.getField this "topAligned") (do pure l_y) (do pure (<- JR.sub l_y (<- JR.div (<- JR.getField this "trackHeight") (JV.int 2))))), (<- JR.getField this "width"), (<- JR.getField this "trackHeight"), (JV.bool true)])
    pure JV.null


def m_edge_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_x, (<- JR.call l_graphics "getClipX_0" #[])]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_y, (<- JR.call l_graphics "getClipY_0" #[])]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_x l_width), (<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[]))]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_y l_height), (<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[]))]))
    if JR.truth (<- JR.cor (<- JR.ge l_left l_right) (do pure (<- JR.ge l_top l_bottom))) then
        return JV.null
    let mut l_length : JV := (JR.asI (<- JR.mul ((<- JR.sub l_right l_left)) ((<- JR.sub l_bottom l_top))))
    if JR.truth (<- JR.cor (<- JR.gt l_length (<- JR.alen (<- JR.getField this "pixels"))) (do pure (<- JR.ne (<- JR.getField this "lineColor") (<- JR.getField this "color")))) then
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[l_length])
        JR.setField this "lineColor" (JR.asI (<- JR.getField this "color"))
        let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField this "pixels"), (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "color"))])
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.sub l_right l_left), l_left, l_top, (<- JR.sub l_right l_left), (<- JR.sub l_bottom l_top), (JV.bool true)])
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.getField this "border") then
        if JR.truth (<- JR.getField this "drawBorder") then
            let mut l_width : JV := (JR.asI (<- JR.sub (<- JR.getField this "right") (<- JR.getField this "left")))
            let mut l_height : JV := (JR.asI (<- JR.sub (<- JR.getField this "bottom") (<- JR.getField this "top")))
            let _ := (<- JR.call this "edge_5" #[l_graphics, (<- JR.add l_x (<- JR.getField this "left")), (<- JR.add l_y (<- JR.getField this "top")), l_width, (<- JR.getField this "thickness")])
            let _ := (<- JR.call this "edge_5" #[l_graphics, (<- JR.add l_x (<- JR.getField this "left")), (<- JR.sub (<- JR.add l_y (<- JR.getField this "bottom")) (<- JR.getField this "thickness")), l_width, (<- JR.getField this "thickness")])
            let _ := (<- JR.call this "edge_5" #[l_graphics, (<- JR.add l_x (<- JR.getField this "left")), (<- JR.add l_y (<- JR.getField this "top")), (<- JR.getField this "thickness"), l_height])
            let _ := (<- JR.call this "edge_5" #[l_graphics, (<- JR.sub (<- JR.add l_x (<- JR.getField this "right")) (<- JR.getField this "thickness")), (<- JR.add l_y (<- JR.getField this "top")), (<- JR.getField this "thickness"), l_height])
            pure ()
        return JV.null
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField this "readOnly") (do pure (JR.not (<- JR.getField this "checkbox")))) (do pure ((<- JR.cor (<- JR.getField this "topAligned") (do pure (<- JR.ge (<- JR.getField this "trackHeight") (<- JR.getField this "size"))))))) then
        let _ := (<- JR.call this "paintMeter_3" #[l_graphics, l_x, l_y])
        return JV.null
    let mut l_radius : JV := (JR.asI (<- JR.div (<- JR.getField this "size") (JV.int 2)))
    let mut l_width : JV := (JR.asI (<- JR.cond (<- JR.getField this "checkbox") (do pure (<- JR.getField this "size")) (do pure (<- JR.add (<- JR.getField this "width") (<- JR.getField this "size")))))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le (<- JR.getField this "size") (JV.int 0)))) then
        return JV.null
    if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "pixels")) (<- JR.mul l_width (<- JR.getField this "size"))) then
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_width (<- JR.getField this "size"))])
        pure ()
    let mut l_thumb : JV := (JR.asI (<- JR.add l_radius ((<- JR.cond (<- JR.gt (<- JR.getField this "high") (<- JR.getField this "low")) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toD (<- JR.getField this "width")) ((<- JR.sub (<- JR.getField this "value") (<- JR.getField this "low")))) ((<- JR.sub (<- JR.getField this "high") (<- JR.getField this "low"))))]))) (do pure (JV.int 0))))))
    let mut l_ink : JV := (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "color")))
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_row (<- JR.getField this "size"))) then break
            if true then
                let mut l_column : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_column l_width)) then break
                    let mut l_pixel : JV := (JR.asI (JV.int 0))
                    if JR.truth (<- JR.getField this "checkbox") then
                        let mut l_edge : JV := (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_row (JV.int 2)) (do pure (<- JR.lt l_column (JV.int 2)))) (do pure (<- JR.ge l_row (<- JR.sub (<- JR.getField this "size") (JV.int 2))))) (do pure (<- JR.ge l_column (<- JR.sub (<- JR.getField this "size") (JV.int 2)))))
                        let mut l_tick : JV := (<- JR.cand (<- JR.cand (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.add l_row (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_column (<- JR.div (<- JR.getField this "size") (JV.int 3)))])) (<- JR.div (<- JR.mul (<- JR.getField this "size") (JV.int 2)) (JV.int 3)))]) (JV.int 1)) (do pure (<- JR.ge l_column (<- JR.div (<- JR.getField this "size") (JV.int 6))))) (do pure (<- JR.lt l_column (<- JR.div (<- JR.mul (<- JR.getField this "size") (JV.int 5)) (JV.int 6)))))
                        l_pixel := (JR.asI (<- JR.cond (<- JR.cor l_edge (do pure ((<- JR.cand (<- JR.getField this "checked") (do pure (JR.not l_tick)))))) (do pure l_ink) (do pure (JV.int (JR.wrapI 0xffffffff)))))
                        pure ()
                    else
                        let mut l_dx : JV := (JR.asI (<- JR.sub l_column l_thumb))
                        let mut l_dy : JV := (JR.asI (<- JR.sub l_row l_radius))
                        if JR.truth (<- JR.le (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)) (<- JR.mul l_radius l_radius)) then
                            l_pixel := (JR.asI l_ink)
                            pure ()
                        else
                            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_column l_radius) (do pure (<- JR.lt l_column (<- JR.sub l_width l_radius)))) (do pure (<- JR.ge l_row (<- JR.sub l_radius (<- JR.div (<- JR.getField this "trackHeight") (JV.int 2)))))) (do pure (<- JR.lt l_row (<- JR.add (<- JR.sub l_radius (<- JR.div (<- JR.getField this "trackHeight") (JV.int 2))) (<- JR.getField this "trackHeight"))))) then
                                l_pixel := (JR.asI (<- JR.cond (<- JR.lt l_column l_thumb) (do pure l_ink) (do pure (JV.int (JR.wrapI 0xff9ba9b8)))))
                                pure ()
                        pure ()
                    JR.aset (<- JR.getField this "pixels") (<- JR.add (<- JR.mul l_row l_width) l_column) (JR.asI l_pixel)
                    l_column := (JR.inc l_column)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), l_width, (<- JR.cond (<- JR.getField this "checkbox") (do pure l_x) (do pure (<- JR.sub l_x l_radius))), (<- JR.cond (<- JR.getField this "checkbox") (do pure l_y) (do pure (<- JR.sub l_y l_radius))), l_width, (<- JR.getField this "size"), (JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDViewControl",
    javaName := "org.allbinary.game.layer.GDViewControl",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", (JV.int 0)), ("size", (JV.int 0)), ("color", (JV.int 0)), ("trackHeight", (JV.int 0)), ("low", (JV.double 0.0)), ("high", (JV.double 0.0)), ("spacing", (JV.double 0.0)), ("value", (JV.double 0.0)), ("checkbox", (JV.bool false)), ("checked", (JV.bool false)), ("readOnly", (JV.bool false)), ("topAligned", (JV.bool false)), ("border", (JV.bool false)), ("left", (JV.int 0)), ("top", (JV.int 0)), ("right", (JV.int 0)), ("bottom", (JV.int 0)), ("outline", (JV.int 0)), ("thickness", (JV.int 0)), ("drawBorder", (JV.bool false)), ("pixels", JV.null), ("lineColor", (JV.int 0)), ("filledWidth", (JV.int 0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("meter_4", #["int", "int", "double", "double"], false, m_meter_4), 
        ("maximum_0", #[], false, m_maximum_0), 
        ("isMeter_0", #[], false, m_isMeter_0), 
        ("parseColor_1", #["String"], false, m_parseColor_1), 
        ("slider_8", #["int", "int", "int", "int", "double", "double", "double", "double"], false, m_slider_8), 
        ("checkbox_3", #["int", "int", "boolean"], false, m_checkbox_3), 
        ("setChecked_1", #["boolean"], false, m_setChecked_1), 
        ("setReadOnly_1", #["boolean"], false, m_setReadOnly_1), 
        ("checked_0", #[], false, m_checked_0), 
        ("setValue_1", #["double"], false, m_setValue_1), 
        ("setMaximum_1", #["double"], false, m_setMaximum_1), 
        ("value_0", #[], false, m_value_0), 
        ("contains_2", #["int", "int"], false, m_contains_2), 
        ("input_2", #["int", "boolean"], false, m_input_2), 
        ("rectangle_5", #["int", "int", "int", "int", "int"], false, m_rectangle_5), 
        ("beginFrame_0", #[], false, m_beginFrame_0), 
        ("paintMeter_3", #["Graphics", "int", "int"], false, m_paintMeter_3), 
        ("edge_5", #["Graphics", "int", "int", "int", "int"], false, m_edge_5), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDViewControl


