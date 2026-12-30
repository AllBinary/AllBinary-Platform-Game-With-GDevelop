-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDChatBubble

def jfields (this : JV) : JM JV := do
    JR.setField this "message" (JV.str "")
    JR.setField this "title" (JV.str "")
    JR.setField this "lines" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "style" (<- JR.new "GDRichText" #[])
    JR.setField this "nameStyle" (<- JR.new "GDRichText" #[])
    JR.setField this "nameLayers" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "heading" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDChatBubble" "NONE" (<- JR.new "GDChatBubble" #[(JV.str "255;255;255"), (JV.str "")])
    pure JV.null


def m_update_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_message : JV := (JR.arg jargs 2)
    let mut l_title : JV := (JR.arg jargs 3)
    JR.setField this "x" (JR.asI l_x)
    JR.setField this "y" (JR.asI l_y)
    JR.setField this "title" l_title
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "message") "equals_1" #[l_message])) then
        JR.setField this "message" l_message
        JR.setField this "lines" (<- JR.call l_message "split_2" #[(JV.str "\n"), (JV.int (-1))])
        pure ()
    pure JV.null


def m_nameLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.alen (<- JR.getField this "nameLayers")) (JV.int 0)) (do pure (<- JR.ne (<- JR.aget (<- JR.getField this "nameLayers") (JV.int 0)) l_layer))) then
        JR.setField this "nameLayers" (<- JR.arrayOf "L" #[l_layer])
        pure ()
    pure JV.null


def m_paint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    JR.setField (<- JR.getField this "style") "size" (JR.asI (<- JR.cond (<- JR.gt (<- JR.alen (<- JR.getField this "lines")) (JV.int 4)) (do pure (JV.int 16)) (do pure (JV.int 20))))
    JR.setField (<- JR.getField this "style") "color" (JV.int 0)
    let mut l_w : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 100), (<- JR.add (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 48))]))
    let mut l_h : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 60), (<- JR.add (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.int 36))]))
    let mut l_px : JV := (JR.asI (<- JR.sub (<- JR.getField this "x") (JV.int 32)))
    let mut l_py : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.getField this "y") (JV.int 24)) l_h))
    if JR.truth (<- JR.cor (<- JR.ne l_w (<- JR.getField this "width")) (do pure (<- JR.ne l_h (<- JR.getField this "height")))) then
        JR.setField this "width" (JR.asI l_w)
        JR.setField this "height" (JR.asI l_h)
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_w ((<- JR.add l_h (JV.int 24))))])
        if true then
            let mut l_row : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_row (<- JR.add l_h (JV.int 24)))) then break
                let mut l_radius : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (JV.int 10) (<- JR.callStatic "Math" "min_2" #[l_row, (<- JR.sub (<- JR.sub l_h (JV.int 1)) l_row)]))]))
                let mut l_inset : JV := (JR.asI (<- JR.cond (<- JR.lt l_row l_h) (do pure (<- JR.sub (JV.int 10) (JR.toI (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.sub (JV.int 100) (<- JR.mul l_radius l_radius))])))) (do pure (JV.int 0))))
                let mut l_start : JV := (JR.asI (<- JR.cond (<- JR.lt l_row l_h) (do pure l_inset) (do pure (JV.int 32))))
                let mut l_end : JV := (JR.asI (<- JR.cond (<- JR.lt l_row l_h) (do pure (<- JR.sub l_w l_inset)) (do pure (<- JR.sub (<- JR.add (<- JR.add (JV.int 32) l_h) (JV.int 24)) l_row))))
                if true then
                    let mut l_col : JV := (JR.asI l_start)
                    repeat
                        if !(JR.truth (<- JR.lt l_col l_end)) then break
                        JR.aset (<- JR.getField this "pixels") (<- JR.add (<- JR.mul l_row l_w) l_col) (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "background")))
                        l_col := (JR.inc l_col)
                        pure ()
                    pure ()
                l_row := (JR.inc l_row)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), l_w, l_px, l_py, l_w, (<- JR.add l_h (JV.int 24)), (JV.bool true)])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "title") "isEmpty_0" #[])) then
        let mut l_labelWidth : JV := (JR.asI (<- JR.add (JV.int 15) (<- JR.mul (<- JR.call (<- JR.getField this "title") "length_0" #[]) (JV.int 10))))
        if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "heading")) (<- JR.mul l_labelWidth (JV.int 24))) then
            JR.setField this "heading" (<- JR.newArray "I" 1 #[(<- JR.mul l_labelWidth (JV.int 24))])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "heading")))) then break
                    JR.aset (<- JR.getField this "heading") l_i (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "tag")))
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "heading"), (JV.int 0), l_labelWidth, (<- JR.sub l_px (JV.int 3)), (<- JR.sub l_py (JV.int 15)), l_labelWidth, (JV.int 24), (JV.bool true)])
        if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "nameLayers")) (JV.int 0)) then
            JR.setField (<- JR.getField this "nameStyle") "size" (JR.asI (JV.int 15))
            JR.setField (<- JR.getField this "nameStyle") "color" (JV.int (JR.wrapI 0xffffff))
            let _ := (<- JR.call (<- JR.getField this "nameStyle") "paint_4" #[l_graphics, (<- JR.aget (<- JR.getField this "nameLayers") (JV.int 0)), (<- JR.add l_px (JV.int 4)), (<- JR.sub l_py (JV.int 12))])
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "style") "paint_4" #[l_graphics, l_layer, (<- JR.add l_px (JV.int 24)), (<- JR.add l_py (JV.int 18))])) then
        let _ := (<- JR.call this "fallback_1" #[l_graphics])
        pure ()
    pure JV.null


def m_fallback_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_row : JV := (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    let mut l_longest : JV := (JR.asI (<- JR.call l_font "stringWidth_1" #[(<- JR.getField this "title")]))
    for jeach0 in (<- JR.elements (<- JR.getField this "lines")) do
        let mut l_line : JV := jeach0
        l_longest := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_longest, (<- JR.call l_font "stringWidth_1" #[l_line])]))
        pure ()
    let mut l_left : JV := (JR.asI (<- JR.sub (<- JR.getField this "x") (JV.int 32)))
    let mut l_top : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.getField this "y") (JV.int 24)) (<- JR.getField this "height")))
    let mut l_previous : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getField this "background")])
    let _ := (<- JR.call l_graphics "fillRoundRect_6" #[l_left, l_top, (<- JR.add l_longest (JV.int 48)), (<- JR.add (<- JR.mul l_row (<- JR.alen (<- JR.getField this "lines"))) (JV.int 36)), (JV.int 20), (JV.int 20)])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (JV.int 25))) then break
            let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.getField this "x"), (<- JR.sub (<- JR.getField this "y") l_index), (<- JR.add (<- JR.getField this "x") l_index), (<- JR.sub (<- JR.getField this "y") l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int 0)])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "lines")))) then break
            let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.aget (<- JR.getField this "lines") l_index), (<- JR.add l_left (JV.int 24)), (<- JR.add (<- JR.add l_top (JV.int 18)) (<- JR.mul l_index l_row)), (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "title") "isEmpty_0" #[])) then
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getField this "tag")])
        let _ := (<- JR.call l_graphics "fillRoundRect_6" #[(<- JR.sub l_left (JV.int 3)), (<- JR.sub l_top (<- JR.div l_row (JV.int 2))), (<- JR.add (<- JR.call l_font "stringWidth_1" #[(<- JR.getField this "title")]) (JV.int 16)), (<- JR.add l_row (JV.int 6)), (JV.int 10), (JV.int 10)])
        let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int (JR.wrapI 0xffffff))])
        let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.getField this "title"), (<- JR.add l_left (JV.int 4)), (<- JR.add (<- JR.sub l_top (<- JR.div l_row (JV.int 2))) (JV.int 3)), (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
        pure ()
    let _ := (<- JR.call l_graphics "setColor_1" #[l_previous])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_background : JV := (JR.arg jargs 0)
    let mut l_tag : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "background" (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[l_background]))
    JR.setField this "tag" (JR.asI (<- JR.cond (<- JR.call l_tag "isEmpty_0" #[]) (do pure (<- JR.getField this "background")) (do pure (<- JR.callStatic "GDRichText" "rgb_1" #[l_tag]))))
    pure this

initialize JR.registerClass {
    name := "GDChatBubble",
    javaName := "org.allbinary.game.layer.GDChatBubble",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("background", (JV.int 0)), ("tag", (JV.int 0)), ("message", JV.null), ("title", JV.null), ("lines", JV.null), ("x", (JV.int 0)), ("y", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("style", JV.null), ("nameStyle", JV.null), ("nameLayers", JV.null), ("pixels", JV.null), ("heading", JV.null)],
    statics := #[("NONE", JV.null)],
    methods := #[
        ("update_4", #["int", "int", "String", "String"], false, m_update_4), 
        ("nameLayer_1", #["GDGameLayer"], false, m_nameLayer_1), 
        ("paint_2", #["Graphics", "GDGameLayer"], false, m_paint_2), 
        ("fallback_1", #["Graphics"], false, m_fallback_1), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDChatBubble


