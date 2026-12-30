-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDWorldImage

def jfields (this : JV) : JM JV := do
    JR.setField this "original" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "rotated" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "lastAngle" (JR.asI (JV.int (-1)))
    JR.setField this "panelPixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "panelBorders" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "lastAlpha" (JR.asI (JV.int 255))
    JR.setField this "translucent" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "repeated" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "lastTint" (JR.asI (JV.int (JR.wrapI 0xffffffff)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDWorldImage" "loader" (<- JR.new "GDWorldImage_Source" #[])
    pure JV.null


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixels : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.alen l_pixels) (<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Incorrect frame dimensions")])
    if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "original")) (<- JR.alen l_pixels)) then
        JR.setField this "original" (<- JR.newArray "I" 1 #[(<- JR.alen l_pixels)])
        pure ()
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_pixels, (JV.int 0), (<- JR.getField this "original"), (JV.int 0), (<- JR.alen l_pixels)])
    JR.setField this "suppliedFrame" (JV.bool true)
    JR.setField this "lastAngle" (JR.asI (JV.int (-1)))
    pure JV.null


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_loader : JV := (JR.arg jargs 0)
    JR.setStatic "GDWorldImage" "loader" l_loader
    pure JV.null


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "GDWorldImage" "loader") "load_1" #[l_resource])


def m_getSource_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "source")


def m_filter_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_amount : JV := (JR.asI (JR.arg jargs 1))
    let mut l_color : JV := (JR.asI (JR.arg jargs 2))
    let mut l_pixels : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
    let mut l_result : JV := (<- JR.newArray "I" 1 #[(<- JR.alen l_pixels)])
    let _ := (<- JR.call (<- JR.getField this "source") "getRGB_7" #[l_pixels, (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
    let mut l_size : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "min_2" #[l_amount, (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "width"), (<- JR.getField this "height")])])]))
    let mut l_pixelate : JV := (<- JR.call l_type "equals_1" #[(JV.str "Pixelate")])
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y (<- JR.getField this "height"))) then break
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                let mut jfor1 := true
                repeat
                    if !jfor1 then
                        l_x := (JR.inc l_x)
                        pure ()
                    jfor1 := false
                    if !(JR.truth (<- JR.lt l_x (<- JR.getField this "width"))) then break
                    let mut l_index : JV := (JR.asI (<- JR.add (<- JR.mul l_y (<- JR.getField this "width")) l_x))
                    if JR.truth l_pixelate then
                        let mut l_sx : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "width") (JV.int 1)), (<- JR.add (<- JR.mul (<- JR.div l_x l_size) l_size) (<- JR.div l_size (JV.int 2)))]))
                        let mut l_sy : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "height") (JV.int 1)), (<- JR.add (<- JR.mul (<- JR.div l_y l_size) l_size) (<- JR.div l_size (JV.int 2)))]))
                        JR.aset l_result l_index (JR.asI (<- JR.aget l_pixels (<- JR.add (<- JR.mul l_sy (<- JR.getField this "width")) l_sx)))
                        pure ()
                    else
                        JR.aset l_result l_index (JR.asI (<- JR.aget l_pixels l_index))
                        if JR.truth (<- JR.gt ((<- JR.ushr (<- JR.aget l_pixels l_index) (JV.int 24))) (JV.int 0)) then
                            continue
                        if true then
                            let mut l_row : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_y l_size)]))
                            repeat
                                if !(JR.truth (<- JR.le l_row (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "height") (JV.int 1)), (<- JR.add l_y l_size)]))) then break
                                if true then
                                    let mut l_col : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_x l_size)]))
                                    repeat
                                        if !(JR.truth (<- JR.le l_col (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "width") (JV.int 1)), (<- JR.add l_x l_size)]))) then break
                                        if JR.truth (<- JR.cand (<- JR.le (<- JR.add (<- JR.mul ((<- JR.sub l_col l_x)) ((<- JR.sub l_col l_x))) (<- JR.mul ((<- JR.sub l_row l_y)) ((<- JR.sub l_row l_y)))) (<- JR.mul l_size l_size)) (do pure (<- JR.gt ((<- JR.ushr (<- JR.aget l_pixels (<- JR.add (<- JR.mul l_row (<- JR.getField this "width")) l_col)) (JV.int 24))) (JV.int 0)))) then
                                            JR.aset l_result l_index (JR.asI l_color)
                                            break
                                        l_col := (JR.inc l_col)
                                        pure ()
                                    pure ()
                                if JR.truth (<- JR.eq (<- JR.aget l_result l_index) l_color) then
                                    break
                                l_row := (JR.inc l_row)
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    return (<- JR.new "GDWorldImage" #[(<- JR.callStatic "J_javax_microedition_lcdui_Image" "createRGBImage_4" #[l_result, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])])


def m_panelCoordinate_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    let mut l_span : JV := (JR.asI (JR.arg jargs 1))
    let mut l_sourceSpan : JV := (JR.asI (JR.arg jargs 2))
    let mut l_start : JV := (JR.asI (JR.arg jargs 3))
    let mut l_end : JV := (JR.asI (JR.arg jargs 4))
    let mut l_tiled : JV := (JR.arg jargs 5)
    let mut l_first : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[l_start, (<- JR.callStatic "Math" "min_2" #[l_sourceSpan, l_span])])]))
    let mut l_last : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[l_end, (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_sourceSpan, l_span]) l_first)])]))
    if JR.truth (<- JR.lt l_position l_first) then
        return (JR.asI l_position)
    if JR.truth (<- JR.ge l_position (<- JR.sub l_span l_last)) then
        return (JR.asI (<- JR.sub l_sourceSpan ((<- JR.sub l_span l_position))))
    let mut l_center : JV := (JR.asI (<- JR.sub (<- JR.sub l_sourceSpan l_first) l_last))
    if JR.truth (<- JR.le l_center (JV.int 0)) then
        return (JR.asI (<- JR.callStatic "Math" "min_2" #[l_first, (<- JR.sub l_sourceSpan (JV.int 1))]))
    return (JR.asI (<- JR.add l_first ((<- JR.cond l_tiled (do pure (<- JR.rem ((<- JR.sub l_position l_first)) l_center)) (do pure (<- JR.div (<- JR.mul ((<- JR.sub l_position l_first)) l_center) ((<- JR.sub (<- JR.sub l_span l_first) l_last))))))))


def m_panel_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_w : JV := (JR.asI (JR.arg jargs 3))
    let mut l_h : JV := (JR.asI (JR.arg jargs 4))
    let mut l_borders : JV := (JR.arg jargs 5)
    let mut l_tiled : JV := (JR.arg jargs 6)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.le l_w (JV.int 0)) (do pure (<- JR.le l_h (JV.int 0)))) (do pure (<- JR.gt (<- JR.mul (JR.toJ l_w) (JR.toJ l_h)) (JV.long 4194304)))) then
        return JV.null
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.getField this "panelWidth") l_w) (do pure (<- JR.ne (<- JR.getField this "panelHeight") l_h))) (do pure (<- JR.ne (<- JR.getField this "panelBorders") l_borders))) (do pure (<- JR.ne (<- JR.getField this "tiledPanel") l_tiled))) then
        if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "original")) (JV.int 0)) then
            JR.setField this "original" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
            let _ := (<- JR.call (<- JR.getField this "source") "getRGB_7" #[(<- JR.getField this "original"), (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "panelPixels")) (<- JR.mul l_w l_h)) then
            JR.setField this "panelPixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_w l_h)])
            pure ()
        if true then
            let mut l_row : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_row l_h)) then break
                let mut l_sy : JV := (JR.asI (<- JR.callStatic "GDWorldImage" "panelCoordinate_6" #[l_row, l_h, (<- JR.getField this "height"), (<- JR.aget l_borders (JV.int 1)), (<- JR.aget l_borders (JV.int 3)), l_tiled]))
                if true then
                    let mut l_col : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_col l_w)) then break
                        let mut l_sx : JV := (JR.asI (<- JR.callStatic "GDWorldImage" "panelCoordinate_6" #[l_col, l_w, (<- JR.getField this "width"), (<- JR.aget l_borders (JV.int 0)), (<- JR.aget l_borders (JV.int 2)), l_tiled]))
                        JR.aset (<- JR.getField this "panelPixels") (<- JR.add (<- JR.mul l_row l_w) l_col) (JR.asI (<- JR.aget (<- JR.getField this "original") (<- JR.add (<- JR.mul l_sy (<- JR.getField this "width")) l_sx)))
                        l_col := (JR.inc l_col)
                        pure ()
                    pure ()
                l_row := (JR.inc l_row)
                pure ()
            pure ()
        JR.setField this "panelWidth" (JR.asI l_w)
        JR.setField this "panelHeight" (JR.asI l_h)
        JR.setField this "panelBorders" l_borders
        JR.setField this "tiledPanel" l_tiled
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "panelPixels"), (JV.int 0), l_w, l_x, l_y, l_w, l_h, (JV.bool true)])
    pure JV.null


def m_tileImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_opacity : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.ge l_opacity (JV.int 255)) then
        return (<- JR.getField this "source")
    if JR.truth (<- JR.ne (<- JR.getField this "lastAlpha") l_opacity) then
        let mut l_tinted : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
        let _ := (<- JR.call (<- JR.getField this "source") "getRGB_7" #[l_tinted, (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen l_tinted))) then break
                let mut l_alpha : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.ushr (<- JR.aget l_tinted l_i) (JV.int 24))) l_opacity) (JV.int 255)))
                JR.aset l_tinted l_i (JR.asI (<- JR.bor ((<- JR.band (<- JR.aget l_tinted l_i) (JV.int (JR.wrapI 0xffffff)))) ((<- JR.shl l_alpha (JV.int 24)))))
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        JR.setField this "translucent" (<- JR.arrayOf "L" #[(<- JR.callStatic "J_javax_microedition_lcdui_Image" "createRGBImage_4" #[l_tinted, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])])
        JR.setField this "lastAlpha" (JR.asI l_opacity)
        pure ()
    return (<- JR.aget (<- JR.getField this "translucent") (JV.int 0))


def m_repeatedTile_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "repeated")) (JV.int 0)) then
        let mut l_width : JV := (JR.asI (<- JR.mul (<- JR.div (JV.int 256) (<- JR.getField this "width")) (<- JR.getField this "width")))
        let mut l_height : JV := (JR.asI (<- JR.mul (<- JR.div (JV.int 256) (<- JR.getField this "height")) (<- JR.getField this "height")))
        let mut l_sourcePixels : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
        let _ := (<- JR.call (<- JR.getField this "source") "getRGB_7" #[l_sourcePixels, (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
        let mut l_pixels : JV := (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
        if true then
            let mut l_y : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_y l_height)) then break
                if true then
                    let mut l_x : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_x l_width)) then break
                        let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_sourcePixels, (<- JR.mul ((<- JR.rem l_y (<- JR.getField this "height"))) (<- JR.getField this "width")), l_pixels, (<- JR.add (<- JR.mul l_y l_width) l_x), (<- JR.getField this "width")])
                        l_x := (JR.castLike l_x (<- JR.add l_x (<- JR.getField this "width")))
                        pure ()
                    pure ()
                l_y := (JR.inc l_y)
                pure ()
            pure ()
        JR.setField this "repeated" (<- JR.arrayOf "L" #[(<- JR.callStatic "J_javax_microedition_lcdui_Image" "createRGBImage_4" #[l_pixels, l_width, l_height, (JV.bool true)])])
        pure ()
    return (<- JR.aget (<- JR.getField this "repeated") (JV.int 0))


def m_tile_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_w : JV := (JR.asI (JR.arg jargs 3))
    let mut l_h : JV := (JR.asI (JR.arg jargs 4))
    let mut l_offsetX : JV := (JR.asI (JR.arg jargs 5))
    let mut l_offsetY : JV := (JR.asI (JR.arg jargs 6))
    let mut l_opacity : JV := (JR.asI (JR.arg jargs 7))
    if JR.truth (<- JR.le l_opacity (JV.int 0)) then
        return JV.null
    let mut l_repeat : JV := (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.getField this "suppliedFrame")) (do pure (<- JR.ge l_opacity (JV.int 255)))) (do pure (<- JR.gt (<- JR.getField this "width") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField this "height") (JV.int 0)))) (do pure (<- JR.le (<- JR.getField this "width") (JV.int 128)))) (do pure (<- JR.le (<- JR.getField this "height") (JV.int 128)))) (do pure (<- JR.gt (<- JR.mul (JR.toJ l_w) (JR.toJ l_h)) (<- JR.mul (JV.long 256) (JV.long 256)))))
    let mut l_tile : JV := (<- JR.cond (<- JR.getField this "suppliedFrame") (do pure (<- JR.getField this "source")) (do pure (<- JR.cond l_repeat (do pure (<- JR.call this "repeatedTile_0" #[])) (do pure (<- JR.call this "tileImage_1" #[l_opacity])))))
    let mut l_tileWidth : JV := (JR.asI (<- JR.call l_tile "getWidth_0" #[]))
    let mut l_tileHeight : JV := (JR.asI (<- JR.call l_tile "getHeight_0" #[]))
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_x, (<- JR.call l_graphics "getClipX_0" #[])]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_y, (<- JR.call l_graphics "getClipY_0" #[])]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_x l_w), (<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[]))]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_y l_h), (<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[]))]))
    if true then
        let mut l_row : JV := (JR.asI l_top)
        repeat
            if !(JR.truth (<- JR.lt l_row l_bottom)) then break
            let mut l_sy : JV := (JR.asI (<- JR.callStatic "Math" "floorMod_2" #[(<- JR.add (<- JR.sub l_row l_y) l_offsetY), l_tileHeight]))
            let mut l_rows : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_tileHeight l_sy), (<- JR.sub l_bottom l_row)]))
            if true then
                let mut l_col : JV := (JR.asI l_left)
                repeat
                    if !(JR.truth (<- JR.lt l_col l_right)) then break
                    let mut l_sx : JV := (JR.asI (<- JR.callStatic "Math" "floorMod_2" #[(<- JR.add (<- JR.sub l_col l_x) l_offsetX), l_tileWidth]))
                    let mut l_columns : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_tileWidth l_sx), (<- JR.sub l_right l_col)]))
                    if JR.truth (<- JR.getField this "suppliedFrame") then
                        let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "original"), (<- JR.add (<- JR.mul l_sy l_tileWidth) l_sx), l_tileWidth, l_col, l_row, l_columns, l_rows, (JV.bool true)])
                        pure ()
                    else
                        let _ := (<- JR.call l_graphics "drawRegion_9" #[l_tile, l_sx, l_sy, l_columns, l_rows, (JV.int 0), l_col, l_row, (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
                        pure ()
                    l_col := (JR.castLike l_col (<- JR.add l_col l_columns))
                    pure ()
                pure ()
            l_row := (JR.castLike l_row (<- JR.add l_row l_rows))
            pure ()
        pure ()
    pure JV.null


def m_region_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_maskX : JV := (JR.asI (JR.arg jargs 3))
    let mut l_maskY : JV := (JR.asI (JR.arg jargs 4))
    let mut l_maskWidth : JV := (JR.asI (JR.arg jargs 5))
    let mut l_maskHeight : JV := (JR.asI (JR.arg jargs 6))
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_x, l_maskX]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_y, l_maskY]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_x (<- JR.getField this "width")), (<- JR.add l_maskX l_maskWidth)]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_y (<- JR.getField this "height")), (<- JR.add l_maskY l_maskHeight)]))
    if JR.truth (<- JR.cand (<- JR.lt l_left l_right) (do pure (<- JR.lt l_top l_bottom))) then
        let _ := (<- JR.call l_graphics "drawRegion_9" #[(<- JR.getField this "source"), (<- JR.sub l_left l_x), (<- JR.sub l_top l_y), (<- JR.sub l_right l_left), (<- JR.sub l_bottom l_top), (JV.int 0), l_left, l_top, (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
        pure ()
    pure JV.null


def m_tint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixel : JV := (JR.asI (JR.arg jargs 0))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.eq l_tint (JV.int (JR.wrapI 0xffffffff))) then
        return (JR.asI l_pixel)
    let mut l_alpha : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.ushr l_pixel (JV.int 24))) ((<- JR.ushr l_tint (JV.int 24)))) (JV.int 255)))
    let mut l_red : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.band (<- JR.shr l_pixel (JV.int 16)) (JV.int 255))) ((<- JR.band (<- JR.shr l_tint (JV.int 16)) (JV.int 255)))) (JV.int 255)))
    let mut l_green : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.band (<- JR.shr l_pixel (JV.int 8)) (JV.int 255))) ((<- JR.band (<- JR.shr l_tint (JV.int 8)) (JV.int 255)))) (JV.int 255)))
    let mut l_blue : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.band l_pixel (JV.int 255))) ((<- JR.band l_tint (JV.int 255)))) (JV.int 255)))
    return (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor (<- JR.shl l_alpha (JV.int 24)) (<- JR.shl l_red (JV.int 16))) (<- JR.shl l_green (JV.int 8))) l_blue))


def m_draw_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angle : JV := (JR.asI (JR.arg jargs 3))
    let mut l_w : JV := (JR.asI (JR.arg jargs 4))
    let mut l_h : JV := (JR.asI (JR.arg jargs 5))
    let _ := (<- JR.call this "draw_7" #[l_graphics, l_x, l_y, l_angle, l_w, l_h, (JV.int (JR.wrapI 0xffffffff))])
    pure JV.null


def m_draw_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angle : JV := (JR.asI (JR.arg jargs 3))
    let mut l_w : JV := (JR.asI (JR.arg jargs 4))
    let mut l_h : JV := (JR.asI (JR.arg jargs 5))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (<- JR.cor (<- JR.le l_w (JV.int 0)) (do pure (<- JR.le l_h (JV.int 0)))) then
        return JV.null
    let mut l_heading : JV := (JR.asI (<- JR.callStatic "Math" "floorMod_2" #[l_angle, (JV.int 360)]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.getField this "suppliedFrame") (do pure (<- JR.eq l_heading (JV.int 0)))) (do pure (<- JR.eq l_w (<- JR.getField this "width")))) (do pure (<- JR.eq l_h (<- JR.getField this "height")))) (do pure (<- JR.eq l_tint (JV.int (JR.wrapI 0xffffffff))))) then
        let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "original"), (JV.int 0), l_w, l_x, l_y, l_w, l_h, (JV.bool true)])
        return JV.null
    if JR.truth (<- JR.cand (JR.not (<- JR.getField this "suppliedFrame")) (do pure ((<- JR.cor ((<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq l_tint (JV.int (JR.wrapI 0xffffffff))) (do pure (<- JR.eq l_heading (JV.int 0)))) (do pure (<- JR.eq l_w (<- JR.getField this "width")))) (do pure (<- JR.eq l_h (<- JR.getField this "height"))))) (do pure (<- JR.gt (<- JR.mul (JR.toJ l_w) (JR.toJ l_h)) (JV.long 1048576))))))) then
        let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_x, (<- JR.call l_graphics "getClipX_0" #[])]))
        let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_y, (<- JR.call l_graphics "getClipY_0" #[])]))
        let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_x (<- JR.getField this "width")), (<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[]))]))
        let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_y (<- JR.getField this "height")), (<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[]))]))
        if JR.truth (<- JR.cand (<- JR.lt l_left l_right) (do pure (<- JR.lt l_top l_bottom))) then
            let _ := (<- JR.call l_graphics "drawRegion_9" #[(<- JR.getField this "source"), (<- JR.sub l_left l_x), (<- JR.sub l_top l_y), (<- JR.sub l_right l_left), (<- JR.sub l_bottom l_top), (JV.int 0), l_left, l_top, (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
            pure ()
        return JV.null
    let mut l_columns : JV := (JR.asI (<- JR.cond (<- JR.eq l_heading (JV.int 0)) (do pure l_w) (do pure (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.callStatic "Math" "hypot_2" #[l_w, l_h])])))))
    let mut l_rows : JV := (JR.asI (<- JR.cond (<- JR.eq l_heading (JV.int 0)) (do pure l_h) (do pure l_columns)))
    let mut l_drawX : JV := (JR.asI (<- JR.add l_x (<- JR.div ((<- JR.sub l_w l_columns)) (JV.int 2))))
    let mut l_drawY : JV := (JR.asI (<- JR.add l_y (<- JR.div ((<- JR.sub l_h l_rows)) (JV.int 2))))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le (<- JR.add l_drawX l_columns) (<- JR.call l_graphics "getClipX_0" #[])) (do pure (<- JR.le (<- JR.add l_drawY l_rows) (<- JR.call l_graphics "getClipY_0" #[])))) (do pure (<- JR.ge l_drawX (<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[]))))) (do pure (<- JR.ge l_drawY (<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[]))))) then
        return JV.null
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "original")) (JV.int 0)) then
        JR.setField this "original" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
        let _ := (<- JR.call (<- JR.getField this "source") "getRGB_7" #[(<- JR.getField this "original"), (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
        pure ()
    if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "rotated")) (<- JR.mul l_columns l_rows)) then
        JR.setField this "rotated" (<- JR.newArray "I" 1 #[(<- JR.mul l_columns l_rows)])
        pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.getField this "lastAngle") l_heading) (do pure (<- JR.ne (<- JR.getField this "lastWidth") l_w))) (do pure (<- JR.ne (<- JR.getField this "lastHeight") l_h))) (do pure (<- JR.ne (<- JR.getField this "lastTint") l_tint))) then
        let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_heading])]))
        let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_heading])]))
        if true then
            let mut l_row : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_row l_rows)) then break
                let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.add (JR.toD l_row) (JV.double 0.5)) (<- JR.mul (JR.toD l_rows) (JV.double 0.5))))
                if true then
                    let mut l_col : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_col l_columns)) then break
                        let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.add (JR.toD l_col) (JV.double 0.5)) (<- JR.mul (JR.toD l_columns) (JV.double 0.5))))
                        let mut l_sx : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.mul (JR.toD (<- JR.getField this "width")) (JV.double 0.5)) (<- JR.div (<- JR.mul ((<- JR.add (<- JR.mul l_cos l_dx) (<- JR.mul l_sin l_dy))) (JR.toD (<- JR.getField this "width"))) (JR.toD l_w)))])))
                        let mut l_sy : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.mul (JR.toD (<- JR.getField this "height")) (JV.double 0.5)) (<- JR.div (<- JR.mul ((<- JR.add (<- JR.mul (JR.neg l_sin) l_dx) (<- JR.mul l_cos l_dy))) (JR.toD (<- JR.getField this "height"))) (JR.toD l_h)))])))
                        JR.aset (<- JR.getField this "rotated") (<- JR.add (<- JR.mul l_row l_columns) l_col) (JR.asI (<- JR.cond (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_sx (JV.int 0)) (do pure (<- JR.lt l_sy (JV.int 0)))) (do pure (<- JR.ge l_sx (<- JR.getField this "width")))) (do pure (<- JR.ge l_sy (<- JR.getField this "height")))) (do pure (JV.int 0)) (do pure (<- JR.callStatic "GDWorldImage" "tint_2" #[(<- JR.aget (<- JR.getField this "original") (<- JR.add (<- JR.mul l_sy (<- JR.getField this "width")) l_sx)), l_tint]))))
                        l_col := (JR.inc l_col)
                        pure ()
                    pure ()
                l_row := (JR.inc l_row)
                pure ()
            pure ()
        JR.setField this "lastWidth" (JR.asI l_w)
        JR.setField this "lastHeight" (JR.asI l_h)
        JR.setField this "lastAngle" (JR.asI l_heading)
        JR.setField this "lastTint" (JR.asI l_tint)
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "rotated"), (JV.int 0), l_columns, l_drawX, l_drawY, l_columns, l_rows, (JV.bool true)])
    pure JV.null


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "source" (<- JR.callStatic "GDWorldImage" "load_1" #[l_resource])
    JR.setField this "width" (JR.asI (<- JR.call (<- JR.getField this "source") "getWidth_0" #[]))
    JR.setField this "height" (JR.asI (<- JR.call (<- JR.getField this "source") "getHeight_0" #[]))
    pure this


def jinit_1_Image (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "source" l_image
    JR.setField this "width" (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    JR.setField this "height" (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    pure this

initialize JR.registerClass {
    name := "GDWorldImage",
    javaName := "org.allbinary.game.layer.GDWorldImage",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("source", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("original", JV.null), ("suppliedFrame", (JV.bool false)), ("rotated", JV.null), ("lastWidth", (JV.int 0)), ("lastHeight", (JV.int 0)), ("lastAngle", (JV.int 0)), ("panelPixels", JV.null), ("panelWidth", (JV.int 0)), ("panelHeight", (JV.int 0)), ("panelBorders", JV.null), ("tiledPanel", (JV.bool false)), ("lastAlpha", (JV.int 0)), ("translucent", JV.null), ("repeated", JV.null), ("lastTint", (JV.int 0))],
    statics := #[("loader", JV.null)],
    methods := #[
        ("setFrame_1", #["intArr"], false, m_setFrame_1), 
        ("install_1", #["Source"], true, m_install_1), 
        ("load_1", #["String"], true, m_load_1), 
        ("getSource_0", #[], false, m_getSource_0), 
        ("filter_3", #["String", "int", "int"], false, m_filter_3), 
        ("panelCoordinate_6", #["int", "int", "int", "int", "int", "boolean"], true, m_panelCoordinate_6), 
        ("panel_7", #["Graphics", "int", "int", "int", "int", "intArr", "boolean"], false, m_panel_7), 
        ("tileImage_1", #["int"], false, m_tileImage_1), 
        ("repeatedTile_0", #[], false, m_repeatedTile_0), 
        ("tile_8", #["Graphics", "int", "int", "int", "int", "int", "int", "int"], false, m_tile_8), 
        ("region_7", #["Graphics", "int", "int", "int", "int", "int", "int"], false, m_region_7), 
        ("tint_2", #["int", "int"], true, m_tint_2), 
        ("draw_6", #["Graphics", "int", "int", "int", "int", "int"], false, m_draw_6), 
        ("draw_7", #["Graphics", "int", "int", "int", "int", "int", "int"], false, m_draw_7), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["J_javax_microedition_lcdui_Image"], false, jinit_1_Image)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWorldImage


namespace jclass_GDWorldImage_Source

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "J_javax_microedition_lcdui_Image" "createImage_1" #[(<- JR.concat (JV.str "/") l_resource)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDWorldImage_Source",
    javaName := "org.allbinary.game.layer.GDWorldImage$Source",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("load_1", #["String"], false, m_load_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWorldImage_Source


