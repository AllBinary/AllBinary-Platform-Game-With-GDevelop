-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDBitmapText

def jfields (this : JV) : JM JV := do
    JR.setField this "glyphs" (<- JR.new "HashMap" #[])
    JR.setField this "atlas" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "mask" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "text" (JV.str "")
    JR.setField this "recolor" (JV.bool true)
    JR.setField this "outlined" (JV.str "")
    JR.setField this "buttonPixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDBitmapText" "EMPTY" (<- JR.new "GDBitmapText" #[])
    pure JV.null


def m_buttonOutline_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 0))
    let mut l_color : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDBitmapText" "EMPTY")) then
        return JV.null
    let mut l_edge : JV := (JR.asI (<- JR.cond (<- JR.cand (<- JR.gt l_thickness (JV.int 0)) (do pure (JR.not (<- JR.call l_color "isEmpty_0" #[])))) (do pure (<- JR.callStatic "GDRichText" "rgb_1" #[l_color])) (do pure (JV.int 0))))
    if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField this "buttonThickness") l_thickness) (do pure (<- JR.eq (<- JR.getField this "buttonColor") l_edge))) then
        return JV.null
    JR.setField this "buttonThickness" (JR.asI l_thickness)
    JR.setField this "buttonColor" (JR.asI l_edge)
    JR.setField this "recolor" (JV.bool true)
    pure JV.null


def m_text_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "text")


def m_tint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "tint"))


def m_width_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "width"))


def m_height_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "height"))


def m_setTint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.cand (<- JR.ne this (<- JR.getStatic "GDBitmapText" "EMPTY")) (do pure (<- JR.ne (<- JR.getField this "tint") l_color))) then
        JR.setField this "tint" (JR.asI l_color)
        JR.setField this "recolor" (JV.bool true)
        pure ()
    pure JV.null


def m_wordWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.asI (JR.arg jargs 0))
    let mut l_length : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_i : JV := (JR.asI l_start)
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt l_i (<- JR.call (<- JR.getField this "text") "length_0" #[])) (do pure (JR.not (<- JR.callStatic "Character" "isWhitespace_1" #[(<- JR.call (<- JR.getField this "text") "charAt_1" #[l_i])]))))) then break
            let mut l_glyph : JV := (<- JR.call (<- JR.getField this "glyphs") "get_1" #[(JR.toI (<- JR.call (<- JR.getField this "text") "charAt_1" #[l_i]))])
            if JR.truth (<- JR.ne l_glyph JV.null) then
                l_length := (JR.castLike l_length (<- JR.add l_length (<- JR.aget l_glyph (JV.int 6))))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JR.asI l_length)


def m_colorGlyphs_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_symbols : JV := (JR.arg jargs 0)
    let mut l_rgb : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "outlined" (<- JR.cond (<- JR.eq ((<- JR.band l_rgb (JV.int (JR.wrapI 0xffffff)))) (JV.int (JR.wrapI 0xffffff))) (do pure l_symbols) (do pure (JV.str "")))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor3 := true
        repeat
            if !jfor3 then
                l_i := (JR.inc l_i)
                pure ()
            jfor3 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_symbols "length_0" #[]))) then break
            let mut l_glyph : JV := (<- JR.call (<- JR.getField this "glyphs") "get_1" #[(JR.toI (<- JR.call l_symbols "charAt_1" #[l_i]))])
            if JR.truth (<- JR.eq l_glyph JV.null) then
                continue
            if true then
                let mut l_y : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_y (<- JR.aget l_glyph (JV.int 3)))) then break
                    let mut l_start : JV := (JR.asI (<- JR.add (<- JR.mul ((<- JR.add (<- JR.aget l_glyph (JV.int 1)) l_y)) (<- JR.getField this "atlasWidth")) (<- JR.aget l_glyph (JV.int 0))))
                    if true then
                        let mut l_x : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_x (<- JR.aget l_glyph (JV.int 2)))) then break
                            JR.aset (<- JR.getField this "atlas") (<- JR.add l_start l_x) (JR.asI (<- JR.bor ((<- JR.band (<- JR.aget (<- JR.getField this "atlas") (<- JR.add l_start l_x)) (JV.int (JR.wrapI 0xff000000)))) ((<- JR.band l_rgb (JV.int (JR.wrapI 0xffffff))))))
                            l_x := (JR.inc l_x)
                            pure ()
                        pure ()
                    l_y := (JR.inc l_y)
                    pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_setText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq this (<- JR.getStatic "GDBitmapText" "EMPTY")) (do pure (<- JR.call (<- JR.getField this "text") "equals_1" #[l_value]))) then
        return JV.null
    JR.setField this "text" l_value
    let mut l_maxWidth : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_pass : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_pass (JV.int 2))) then break
            let mut l_x : JV := (JR.asI (JV.int 0))
            let mut l_y : JV := (JR.asI (JV.int 0))
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                let mut jfor7 := true
                repeat
                    if !jfor7 then
                        l_i := (JR.inc l_i)
                        pure ()
                    jfor7 := false
                    if !(JR.truth (<- JR.lt l_i (<- JR.call l_value "length_0" #[]))) then break
                    let mut l_letter : JV := (JR.asC (<- JR.call l_value "charAt_1" #[l_i]))
                    if JR.truth (<- JR.eq l_letter (JV.char 10)) then
                        l_x := (JR.asI (JV.int 0))
                        l_y := (JR.castLike l_y (<- JR.add l_y (<- JR.getField this "lineHeight")))
                        continue
                    let mut l_glyph : JV := (<- JR.call (<- JR.getField this "glyphs") "get_1" #[(JR.toI l_letter)])
                    if JR.truth (<- JR.eq l_glyph JV.null) then
                        continue
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.getField this "wrap") (JV.int 0)) (do pure (<- JR.gt l_x (JV.int 0)))) (do pure (<- JR.gt l_i (JV.int 0)))) (do pure (<- JR.callStatic "Character" "isWhitespace_1" #[(<- JR.call l_value "charAt_1" #[(<- JR.sub l_i (JV.int 1))])]))) (do pure (<- JR.gt (<- JR.mul (JR.toD ((<- JR.add l_x (<- JR.call this "wordWidth_1" #[l_i])))) (<- JR.getField this "scale")) (JR.toD (<- JR.getField this "wrap"))))) then
                        l_x := (JR.asI (JV.int 0))
                        l_y := (JR.castLike l_y (<- JR.add l_y (<- JR.getField this "lineHeight")))
                        pure ()
                    if JR.truth (<- JR.eq l_pass (JV.int 1)) then
                        if JR.truth (<- JR.ge (<- JR.call (<- JR.getField this "outlined") "indexOf_1" #[l_letter]) (JV.int 0)) then
                            let _ := (<- JR.call this "outline_3" #[l_glyph, (<- JR.add l_x (<- JR.aget l_glyph (JV.int 4))), (<- JR.add l_y (<- JR.aget l_glyph (JV.int 5)))])
                            pure ()
                        let _ := (<- JR.call this "drawGlyph_3" #[l_glyph, (<- JR.add l_x (<- JR.aget l_glyph (JV.int 4))), (<- JR.add l_y (<- JR.aget l_glyph (JV.int 5)))])
                        pure ()
                    l_maxWidth := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_maxWidth, (<- JR.add (<- JR.add l_x (<- JR.aget l_glyph (JV.int 4))) (<- JR.aget l_glyph (JV.int 2)))]))
                    l_x := (JR.castLike l_x (<- JR.add l_x (<- JR.aget l_glyph (JV.int 6))))
                    pure ()
                pure ()
            if JR.truth (<- JR.eq l_pass (JV.int 0)) then
                JR.setField this "width" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul (JR.toD l_maxWidth) (<- JR.getField this "scale"))]))]))
                JR.setField this "height" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul (JR.toD ((<- JR.add l_y (<- JR.getField this "lineHeight")))) (<- JR.getField this "scale"))]))]))
                JR.setField this "mask" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
                JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.alen (<- JR.getField this "mask"))])
                pure ()
            l_pass := (JR.inc l_pass)
            pure ()
        pure ()
    JR.setField this "recolor" (JV.bool true)
    pure JV.null


def m_drawGlyph_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_glyph : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_left : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_dx) (<- JR.getField this "scale"))])))
    let mut l_top : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_dy) (<- JR.getField this "scale"))])))
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        let mut jfor8 := true
        repeat
            if !jfor8 then
                l_y := (JR.inc l_y)
                pure ()
            jfor8 := false
            if !(JR.truth (<- JR.cand (<- JR.lt (JR.toD l_y) (<- JR.mul (JR.toD (<- JR.aget l_glyph (JV.int 3))) (<- JR.getField this "scale"))) (do pure (<- JR.lt (<- JR.add l_top l_y) (<- JR.getField this "height"))))) then break
            if JR.truth (<- JR.lt (<- JR.add l_top l_y) (JV.int 0)) then
                continue
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                let mut jfor9 := true
                repeat
                    if !jfor9 then
                        l_x := (JR.inc l_x)
                        pure ()
                    jfor9 := false
                    if !(JR.truth (<- JR.cand (<- JR.lt (JR.toD l_x) (<- JR.mul (JR.toD (<- JR.aget l_glyph (JV.int 2))) (<- JR.getField this "scale"))) (do pure (<- JR.lt (<- JR.add l_left l_x) (<- JR.getField this "width"))))) then break
                    if JR.truth (<- JR.lt (<- JR.add l_left l_x) (JV.int 0)) then
                        continue
                    let mut l_pixel : JV := (JR.asI (<- JR.aget (<- JR.getField this "atlas") (<- JR.add (<- JR.add (<- JR.mul ((<- JR.add (<- JR.aget l_glyph (JV.int 1)) (JR.toI ((<- JR.div (JR.toD l_y) (<- JR.getField this "scale")))))) (<- JR.getField this "atlasWidth")) (<- JR.aget l_glyph (JV.int 0))) (JR.toI ((<- JR.div (JR.toD l_x) (<- JR.getField this "scale")))))))
                    if JR.truth (<- JR.ne ((<- JR.ushr l_pixel (JV.int 24))) (JV.int 0)) then
                        JR.aset (<- JR.getField this "mask") (<- JR.add (<- JR.add (<- JR.mul ((<- JR.add l_top l_y)) (<- JR.getField this "width")) l_left) l_x) (JR.asI l_pixel)
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_outline_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_glyph : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_left : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toD l_dx) (<- JR.getField this "scale")))))
    let mut l_top : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toD l_dy) (<- JR.getField this "scale")))))
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt (JR.toD l_y) (<- JR.mul (JR.toD (<- JR.aget l_glyph (JV.int 3))) (<- JR.getField this "scale")))) then break
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                let mut jfor11 := true
                repeat
                    if !jfor11 then
                        l_x := (JR.inc l_x)
                        pure ()
                    jfor11 := false
                    if !(JR.truth (<- JR.lt (JR.toD l_x) (<- JR.mul (JR.toD (<- JR.aget l_glyph (JV.int 2))) (<- JR.getField this "scale")))) then break
                    let mut l_pixel : JV := (JR.asI (<- JR.aget (<- JR.getField this "atlas") (<- JR.add (<- JR.add (<- JR.mul ((<- JR.add (<- JR.aget l_glyph (JV.int 1)) (JR.toI ((<- JR.div (JR.toD l_y) (<- JR.getField this "scale")))))) (<- JR.getField this "atlasWidth")) (<- JR.aget l_glyph (JV.int 0))) (JR.toI ((<- JR.div (JR.toD l_x) (<- JR.getField this "scale")))))))
                    if JR.truth (<- JR.lt ((<- JR.ushr l_pixel (JV.int 24))) (JV.int 128)) then
                        continue
                    if true then
                        let mut l_row : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.add l_top l_y) (JV.int 1))]))
                        repeat
                            if !(JR.truth (<- JR.le l_row (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "height") (JV.int 1)), (<- JR.add (<- JR.add l_top l_y) (JV.int 1))]))) then break
                            if true then
                                let mut l_col : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.add l_left l_x) (JV.int 1))]))
                                repeat
                                    if !(JR.truth (<- JR.le l_col (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "width") (JV.int 1)), (<- JR.add (<- JR.add l_left l_x) (JV.int 1))]))) then break
                                    let mut l_index : JV := (JR.asI (<- JR.add (<- JR.mul l_row (<- JR.getField this "width")) l_col))
                                    if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "mask") l_index) (JV.int 0)) then
                                        JR.aset (<- JR.getField this "mask") l_index (JR.asI (JV.int (JR.wrapI 0xff202020)))
                                        pure ()
                                    l_col := (JR.inc l_col)
                                    pure ()
                                pure ()
                            l_row := (JR.inc l_row)
                            pure ()
                        pure ()
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "pixels")) (JV.int 0)) then
        return JV.null
    if JR.truth (<- JR.getField this "recolor") then
        if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "buttonThickness") (JV.int 0)) (do pure (<- JR.ne (<- JR.alen (<- JR.getField this "buttonPixels")) (<- JR.alen (<- JR.getField this "mask"))))) then
            JR.setField this "buttonPixels" (<- JR.newArray "I" 1 #[(<- JR.alen (<- JR.getField this "mask"))])
            pure ()
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "mask")))) then break
                let mut l_pixel : JV := (JR.asI (<- JR.aget (<- JR.getField this "mask") l_i))
                if JR.truth (<- JR.gt (<- JR.getField this "buttonThickness") (JV.int 0)) then
                    JR.aset (<- JR.getField this "buttonPixels") l_i (JR.asI (<- JR.bor ((<- JR.band l_pixel (JV.int (JR.wrapI 0xff000000)))) ((<- JR.band (<- JR.getField this "buttonColor") (JV.int (JR.wrapI 0xffffff))))))
                    pure ()
                let mut l_red : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.band ((<- JR.ushr l_pixel (JV.int 16))) (JV.int 255))) ((<- JR.band ((<- JR.ushr (<- JR.getField this "tint") (JV.int 16))) (JV.int 255)))) (JV.int 255)))
                let mut l_green : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.band ((<- JR.ushr l_pixel (JV.int 8))) (JV.int 255))) ((<- JR.band ((<- JR.ushr (<- JR.getField this "tint") (JV.int 8))) (JV.int 255)))) (JV.int 255)))
                let mut l_blue : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.band l_pixel (JV.int 255))) ((<- JR.band (<- JR.getField this "tint") (JV.int 255)))) (JV.int 255)))
                JR.aset (<- JR.getField this "pixels") l_i (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.band l_pixel (JV.int (JR.wrapI 0xff000000)))) ((<- JR.shl l_red (JV.int 16)))) ((<- JR.shl l_green (JV.int 8)))) l_blue))
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        JR.setField this "recolor" (JV.bool false)
        pure ()
    if JR.truth (<- JR.gt (<- JR.getField this "buttonThickness") (JV.int 0)) then
        if true then
            let mut l_step : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_step (JV.int 16))) then break
                let mut l_dx : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "buttonThickness")) (<- JR.callStatic "Math" "cos_1" #[(<- JR.div (<- JR.mul (JR.toD l_step) (<- JR.getStatic "Math" "PI")) (JV.double 8.0))]))])))
                let mut l_dy : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "buttonThickness")) (<- JR.callStatic "Math" "sin_1" #[(<- JR.div (<- JR.mul (JR.toD l_step) (<- JR.getStatic "Math" "PI")) (JV.double 8.0))]))])))
                let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "buttonPixels"), (JV.int 0), (<- JR.getField this "width"), (<- JR.add l_x l_dx), (<- JR.add l_y l_dy), (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])
                l_step := (JR.inc l_step)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "width"), l_x, l_y, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_asset : JV := (JR.arg jargs 0)
    let mut l_metrics : JV := (JR.arg jargs 1)
    let mut l_scale : JV := (JR.asD (JR.arg jargs 2))
    let mut l_wrap : JV := (JR.asI (JR.arg jargs 3))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 4))
    let mut l_initial : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_asset])
    JR.setField this "atlasWidth" (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    JR.setField this "atlas" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "atlasWidth") (<- JR.call l_image "getHeight_0" #[]))])
    let _ := (<- JR.call l_image "getRGB_7" #[(<- JR.getField this "atlas"), (JV.int 0), (<- JR.getField this "atlasWidth"), (JV.int 0), (JV.int 0), (<- JR.getField this "atlasWidth"), (<- JR.call l_image "getHeight_0" #[])])
    JR.setField this "scale" (JR.asD l_scale)
    JR.setField this "wrap" (JR.asI l_wrap)
    JR.setField this "tint" (JR.asI l_tint)
    let mut l_fields : JV := (<- JR.call l_metrics "split_1" #[(JV.str ",")])
    JR.setField this "lineHeight" (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.aget l_fields (JV.int 0))]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt (<- JR.add l_i (JV.int 7)) (<- JR.alen l_fields))) then break
            let mut l_glyph : JV := (<- JR.newArray "I" 1 #[(JV.int 7)])
            if true then
                let mut l_k : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_k (JV.int 7))) then break
                    JR.aset l_glyph l_k (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.aget l_fields (<- JR.add (<- JR.add l_i l_k) (JV.int 1)))]))
                    l_k := (JR.inc l_k)
                    pure ()
                pure ()
            let _ := (<- JR.call (<- JR.getField this "glyphs") "put_2" #[(<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.aget l_fields l_i)]), l_glyph])
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 8)))
            pure ()
        pure ()
    let mut l_value : JV := (<- JR.new "StringBuilder" #[])
    if JR.truth (JR.not (<- JR.call l_initial "isEmpty_0" #[])) then
        for jeach0 in (<- JR.elements (<- JR.call l_initial "split_1" #[(JV.str ",")])) do
            let mut l_code : JV := jeach0
            let _ := (<- JR.call l_value "append_1" #[(JR.toC (<- JR.callStatic "Integer" "parseInt_1" #[l_code]))])
            pure ()
        pure ()
    let _ := (<- JR.call this "setText_1" #[(<- JR.call l_value "toString_0" #[])])
    pure this

initialize JR.registerClass {
    name := "GDBitmapText",
    javaName := "org.allbinary.game.layer.GDBitmapText",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("glyphs", JV.null), ("lineHeight", (JV.int 0)), ("wrap", (JV.int 0)), ("atlasWidth", (JV.int 0)), ("scale", (JV.double 0.0)), ("atlas", JV.null), ("pixels", JV.null), ("mask", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("tint", (JV.int 0)), ("text", JV.null), ("recolor", (JV.bool false)), ("outlined", JV.null), ("buttonThickness", (JV.int 0)), ("buttonColor", (JV.int 0)), ("buttonPixels", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("buttonOutline_2", #["int", "String"], false, m_buttonOutline_2), 
        ("text_0", #[], false, m_text_0), 
        ("tint_0", #[], false, m_tint_0), 
        ("width_0", #[], false, m_width_0), 
        ("height_0", #[], false, m_height_0), 
        ("setTint_1", #["int"], false, m_setTint_1), 
        ("wordWidth_1", #["int"], false, m_wordWidth_1), 
        ("colorGlyphs_2", #["String", "int"], false, m_colorGlyphs_2), 
        ("setText_1", #["String"], false, m_setText_1), 
        ("drawGlyph_3", #["intArr", "int", "int"], false, m_drawGlyph_3), 
        ("outline_3", #["intArr", "int", "int"], false, m_outline_3), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_6", #["String", "String", "double", "int", "int", "String"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDBitmapText


