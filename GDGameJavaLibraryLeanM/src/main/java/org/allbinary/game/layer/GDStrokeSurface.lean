-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDStrokeSurface

def jfields (this : JV) : JM JV := do
    JR.setField this "color" (JR.asI (JV.int (JR.wrapI 0xff000000)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDStrokeSurface" "EMPTY" (<- JR.new "GDStrokeSurface" #[(JV.int 0), (JV.int 0)])
    pure JV.null


def m_width_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField this "right") (<- JR.getField this "left"))]))


def m_height_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField this "bottom") (<- JR.getField this "top"))]))


def m_left_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "left"))


def m_top_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "top"))


def m_setColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rgb : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.ne this (<- JR.getStatic "GDStrokeSurface" "EMPTY")) then
        JR.setField this "color" (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_rgb))
        pure ()
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.call this "width_0" #[]) (JV.int 0)) then
        return JV.null
    if true then
        let mut l_y : JV := (JR.asI (<- JR.getField this "top"))
        repeat
            if !(JR.truth (<- JR.lt l_y (<- JR.getField this "bottom"))) then break
            let _ := (<- JR.callStatic "Arrays" "fill_4" #[(<- JR.getField this "pixels"), (<- JR.add (<- JR.mul l_y (<- JR.getField this "stride")) (<- JR.getField this "left")), (<- JR.add (<- JR.mul l_y (<- JR.getField this "stride")) (<- JR.getField this "right")), (JV.int 0)])
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    JR.setField this "left" (JR.asI (<- JR.getField this "stride"))
    JR.setField this "right" (JR.asI (JV.int 0))
    JR.setField this "top" (JR.asI (<- JR.getField this "rows"))
    JR.setField this "bottom" (JR.asI (JV.int 0))
    pure JV.null


def m_stroke_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x1 : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y1 : JV := (JR.asD (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asD (JR.arg jargs 3))
    let mut l_diameter : JV := (JR.asD (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.le l_diameter (JV.double 0.0)) (do pure (<- JR.eq this (<- JR.getStatic "GDStrokeSurface" "EMPTY")))) then
        return JV.null
    let mut l_radius : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.double 0.5), (<- JR.div l_diameter (JV.double 2.0))]))
    let mut l_minX : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_x1, l_x2]) l_radius)]))]))
    let mut l_minY : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_y1, l_y2]) l_radius)]))]))
    let mut l_maxX : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "stride") (JV.int 1)), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.add (<- JR.callStatic "Math" "max_2" #[l_x1, l_x2]) l_radius)]))]))
    let mut l_maxY : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "rows") (JV.int 1)), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.add (<- JR.callStatic "Math" "max_2" #[l_y1, l_y2]) l_radius)]))]))
    let mut l_dx : JV := (JR.asD (<- JR.sub l_x2 l_x1))
    let mut l_dy : JV := (JR.asD (<- JR.sub l_y2 l_y1))
    let mut l_squared : JV := (JR.asD (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)))
    if true then
        let mut l_y : JV := (JR.asI l_minY)
        repeat
            if !(JR.truth (<- JR.le l_y l_maxY)) then break
            if true then
                let mut l_x : JV := (JR.asI l_minX)
                repeat
                    if !(JR.truth (<- JR.le l_x l_maxX)) then break
                    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.eq l_squared (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div ((<- JR.add (<- JR.mul ((<- JR.sub (JR.toD l_x) l_x1)) l_dx) (<- JR.mul ((<- JR.sub (JR.toD l_y) l_y1)) l_dy))) l_squared)])]))))
                    let mut l_rx : JV := (JR.asD (<- JR.sub (<- JR.sub (JR.toD l_x) l_x1) (<- JR.mul l_t l_dx)))
                    let mut l_ry : JV := (JR.asD (<- JR.sub (<- JR.sub (JR.toD l_y) l_y1) (<- JR.mul l_t l_dy)))
                    if JR.truth (<- JR.le (<- JR.add (<- JR.mul l_rx l_rx) (<- JR.mul l_ry l_ry)) (<- JR.mul l_radius l_radius)) then
                        JR.aset (<- JR.getField this "pixels") (<- JR.add (<- JR.mul l_y (<- JR.getField this "stride")) l_x) (JR.asI (<- JR.getField this "color"))
                        JR.setField this "left" (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "left"), l_x]))
                        JR.setField this "top" (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "top"), l_y]))
                        JR.setField this "right" (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "right"), (<- JR.add l_x (JV.int 1))]))
                        JR.setField this "bottom" (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "bottom"), (<- JR.add l_y (JV.int 1))]))
                        pure ()
                    l_x := (JR.inc l_x)
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    pure JV.null


def m_pixel_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_x (<- JR.getField this "left")) (do pure (<- JR.ge l_x (<- JR.getField this "right")))) (do pure (<- JR.lt l_y (<- JR.getField this "top")))) (do pure (<- JR.ge l_y (<- JR.getField this "bottom")))) then
        return (JR.asI (JV.int 0))
    return (JR.asI (<- JR.aget (<- JR.getField this "pixels") (<- JR.add (<- JR.mul l_y (<- JR.getField this "stride")) l_x)))


def m_snapshot_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.call this "width_0" #[]) (JV.int 0)) then
        return (<- JR.getStatic "GDStrokeSurface" "EMPTY")
    let mut l_image : JV := (<- JR.new "GDStrokeSurface" #[(<- JR.call this "width_0" #[]), (<- JR.call this "height_0" #[])])
    JR.setField l_image "left" (JV.int 0)
    JR.setField l_image "top" (JV.int 0)
    JR.setField l_image "right" (<- JR.getField l_image "stride")
    JR.setField l_image "bottom" (<- JR.getField l_image "rows")
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_row (<- JR.getField l_image "rows"))) then break
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "pixels"), (<- JR.add (<- JR.mul ((<- JR.add l_row (<- JR.getField this "top"))) (<- JR.getField this "stride")) (<- JR.getField this "left")), (<- JR.getField l_image "pixels"), (<- JR.mul l_row (<- JR.getField l_image "stride")), (<- JR.getField l_image "stride")])
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    return l_image


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call this "width_0" #[]) (JV.int 0)) (do pure (<- JR.gt (<- JR.call this "height_0" #[]) (JV.int 0)))) then
        let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (<- JR.add (<- JR.mul (<- JR.getField this "top") (<- JR.getField this "stride")) (<- JR.getField this "left")), (<- JR.getField this "stride"), (<- JR.add l_x (<- JR.getField this "left")), (<- JR.add l_y (<- JR.getField this "top")), (<- JR.call this "width_0" #[]), (<- JR.call this "height_0" #[]), (JV.bool true)])
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "stride" (JR.asI l_width)
    JR.setField this "rows" (JR.asI l_height)
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    JR.setField this "left" (JR.asI l_width)
    JR.setField this "top" (JR.asI l_height)
    pure this

initialize JR.registerClass {
    name := "GDStrokeSurface",
    javaName := "org.allbinary.game.layer.GDStrokeSurface",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stride", (JV.int 0)), ("rows", (JV.int 0)), ("pixels", JV.null), ("left", (JV.int 0)), ("top", (JV.int 0)), ("right", (JV.int 0)), ("bottom", (JV.int 0)), ("color", (JV.int 0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("width_0", #[], false, m_width_0), 
        ("height_0", #[], false, m_height_0), 
        ("left_0", #[], false, m_left_0), 
        ("top_0", #[], false, m_top_0), 
        ("setColor_1", #["int"], false, m_setColor_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("stroke_5", #["double", "double", "double", "double", "double"], false, m_stroke_5), 
        ("pixel_2", #["int", "int"], false, m_pixel_2), 
        ("snapshot_0", #[], false, m_snapshot_0), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_2", #["int", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDStrokeSurface


