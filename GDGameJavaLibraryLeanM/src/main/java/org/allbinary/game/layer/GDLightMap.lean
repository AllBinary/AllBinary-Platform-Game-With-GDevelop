-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLightMap

def jfields (this : JV) : JM JV := do
    JR.setField this "lights" (<- JR.new "ArrayList" #[])
    JR.setField this "obstacles" (<- JR.new "ArrayList" #[])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "colors" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDLightMap" "NONE" (<- JR.new "GDLightMap" #[])
    JR.setStatic "GDLightMap" "ANGLE" (JR.asD (<- JR.div (<- JR.mul (JV.double 2.0) (<- JR.getStatic "Math" "PI")) (JR.toD (<- JR.getStatic "GDLightMap" "RAYS"))))
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "ready" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "lights") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "obstacles") "clear_0" #[])
    JR.setField this "width" (JV.int 0)
    pure JV.null


def m_initialized_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.gt (<- JR.getField this "width") (JV.int 0))


def m_begin_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_red : JV := (JR.asI (JR.arg jargs 2))
    let mut l_green : JV := (JR.asI (JR.arg jargs 3))
    let mut l_blue : JV := (JR.asI (JR.arg jargs 4))
    JR.setField this "width" l_width
    JR.setField this "height" l_height
    JR.setField this "ambient" (JR.asI (<- JR.bor (<- JR.bor ((<- JR.shl l_red (JV.int 16))) ((<- JR.shl l_green (JV.int 8)))) l_blue))
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    JR.setField this "colors" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    pure JV.null


def m_addLight_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_radius : JV := (JR.asI (JR.arg jargs 1))
    let mut l_red : JV := (JR.asI (JR.arg jargs 2))
    let mut l_green : JV := (JR.asI (JR.arg jargs 3))
    let mut l_blue : JV := (JR.asI (JR.arg jargs 4))
    let mut l_texture : JV := (JR.arg jargs 5)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.call (<- JR.getField this "lights") "isEmpty_0" #[]) then
                JR.setField l_layer "lightMap" this
                pure ()
            let _ := (<- JR.call (<- JR.getField this "lights") "add_1" #[(<- JR.new "GDLightMap_Light" #[l_layer, l_radius, l_red, l_green, l_blue, l_texture])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_addObstacle_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asD (JR.arg jargs 1))
    let mut l_height : JV := (JR.asD (JR.arg jargs 2))
    let mut l_points : JV := (JR.arg jargs 3)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let _ := (<- JR.call (<- JR.getField this "obstacles") "add_1" #[(<- JR.new "GDLightMap_Obstacle" #[(<- JR.call l_layers "get_1" #[l_i]), l_width, l_height, l_points])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_finish_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "ready" (JV.bool true)
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "ready")) (do pure (<- JR.eq (<- JR.getField this "width") (JV.int 0)))) (do pure (JR.not (<- JR.call (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[]) "readFrame_4" #[l_graphics, (<- JR.getField this "pixels"), (<- JR.getField this "width"), (<- JR.getField this "height")])))) then
        return JV.null
    let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField this "colors"), (<- JR.getField this "ambient")])
    for jeach0 in (<- JR.elements (<- JR.getField this "obstacles")) do
        let mut l_obstacle : JV := jeach0
        let _ := (<- JR.call l_obstacle "update_0" #[])
        pure ()
    for jeach1 in (<- JR.elements (<- JR.getField this "lights")) do
        let mut l_light : JV := jeach1
        if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField l_light "layer") "isVisible_0" #[])) (do pure (JR.not (<- JR.getField (<- JR.getField l_light "layer") "sceneLayerVisible")))) then
            continue
        let mut l_radius : JV := (JR.asI (<- JR.getField l_light "radius"))
        let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField l_light "reach"), (<- JR.mul l_radius l_radius)])
        for jeach2 in (<- JR.elements (<- JR.getField this "obstacles")) do
            let mut l_obstacle : JV := jeach2
            if JR.truth (<- JR.cand (<- JR.call (<- JR.getField l_obstacle "layer") "isVisible_0" #[]) (do pure (<- JR.getField (<- JR.getField l_obstacle "layer") "sceneLayerVisible"))) then
                let _ := (<- JR.call l_light "shadow_1" #[(<- JR.getField l_obstacle "world")])
                pure ()
            pure ()
        let mut l_cx : JV := (JR.asI (<- JR.call (<- JR.getField l_light "layer") "getXP_0" #[]))
        let mut l_cy : JV := (JR.asI (<- JR.call (<- JR.getField l_light "layer") "getYP_0" #[]))
        let mut l_angle : JV := (JR.asI (<- JR.cond (<- JR.getField l_light "textured") (do pure (<- JR.call (<- JR.getField (<- JR.getField l_light "layer") "gdObject") "Angle_0" #[])) (do pure (JV.int 0))))
        let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_angle])]))
        let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_angle])]))
        let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_cx l_radius), (<- JR.getField this "width")]))
        let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_cy l_radius), (<- JR.getField this "height")]))
        let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_cx l_radius)]))
        if true then
            let mut l_y : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_cy l_radius)]))
            repeat
                if !(JR.truth (<- JR.lt l_y l_bottom)) then break
                let mut l_dy : JV := (JR.asI (<- JR.sub l_y l_cy))
                let mut l_index : JV := (JR.asI (<- JR.add (<- JR.mul l_y (<- JR.getField this "width")) l_left))
                let mut l_sample : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.add (<- JR.mul (<- JR.mul ((<- JR.add l_dy l_radius)) l_radius) (JV.int 2)) l_left) l_cx) l_radius))
                if true then
                    let mut l_x : JV := (JR.asI l_left)
                    let mut jfor3 := true
                    repeat
                        if !jfor3 then
                            l_x := (JR.inc l_x)
                            l_index := (JR.inc l_index)
                            l_sample := (JR.inc l_sample)
                            pure ()
                        jfor3 := false
                        if !(JR.truth (<- JR.lt l_x l_right)) then break
                        let mut l_dx : JV := (JR.asI (<- JR.sub l_x l_cx))
                        let mut l_rgb : JV := (JR.asI (JV.int 0))
                        if JR.truth (<- JR.eq l_angle (JV.int 0)) then
                            l_rgb := (JR.asI (<- JR.aget (<- JR.getField l_light "tint") l_sample))
                            pure ()
                        else
                            let mut l_u : JV := (JR.asI (<- JR.add l_radius (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul (JR.toD l_dx) l_cos) (<- JR.mul (JR.toD l_dy) l_sin))]))))
                            let mut l_v : JV := (JR.asI (<- JR.add l_radius (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.sub (<- JR.mul (JR.toD l_dy) l_cos) (<- JR.mul (JR.toD l_dx) l_sin))]))))
                            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_u (JV.int 0)) (do pure (<- JR.lt l_v (JV.int 0)))) (do pure (<- JR.ge l_u (<- JR.mul l_radius (JV.int 2))))) (do pure (<- JR.ge l_v (<- JR.mul l_radius (JV.int 2))))) then
                                continue
                            l_rgb := (JR.asI (<- JR.aget (<- JR.getField l_light "tint") (<- JR.add (<- JR.mul (<- JR.mul l_v l_radius) (JV.int 2)) l_u)))
                            pure ()
                        if JR.truth (<- JR.cor (<- JR.eq l_rgb (JV.int 0)) (do pure (<- JR.gt (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)) (<- JR.aget (<- JR.getField l_light "reach") (<- JR.aget (<- JR.getField l_light "ray") l_sample))))) then
                            continue
                        let mut l_old : JV := (JR.asI (<- JR.aget (<- JR.getField this "colors") l_index))
                        JR.aset (<- JR.getField this "colors") l_index (JR.asI (<- JR.bor (<- JR.bor ((<- JR.shl (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.add ((<- JR.shr l_old (JV.int 16))) ((<- JR.shr l_rgb (JV.int 16))))]) (JV.int 16))) ((<- JR.shl (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.add ((<- JR.band ((<- JR.shr l_old (JV.int 8))) (JV.int 255))) ((<- JR.band ((<- JR.shr l_rgb (JV.int 8))) (JV.int 255))))]) (JV.int 8)))) (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.add ((<- JR.band l_old (JV.int 255))) ((<- JR.band l_rgb (JV.int 255))))])))
                        pure ()
                    pure ()
                l_y := (JR.inc l_y)
                pure ()
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "pixels")))) then break
            let mut l_pixel : JV := (JR.asI (<- JR.aget (<- JR.getField this "pixels") l_index))
            let mut l_color : JV := (JR.asI (<- JR.aget (<- JR.getField this "colors") l_index))
            JR.aset (<- JR.getField this "pixels") l_index (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor (JV.int (JR.wrapI 0xff000000)) ((<- JR.shl ((<- JR.div (<- JR.mul ((<- JR.band (<- JR.shr l_pixel (JV.int 16)) (JV.int 255))) ((<- JR.shr l_color (JV.int 16)))) (JV.int 255))) (JV.int 16)))) ((<- JR.shl ((<- JR.div (<- JR.mul ((<- JR.band (<- JR.shr l_pixel (JV.int 8)) (JV.int 255))) ((<- JR.band (<- JR.shr l_color (JV.int 8)) (JV.int 255)))) (JV.int 255))) (JV.int 8)))) (<- JR.div (<- JR.mul ((<- JR.band l_pixel (JV.int 255))) ((<- JR.band l_color (JV.int 255)))) (JV.int 255))))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool false)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLightMap",
    javaName := "org.allbinary.game.layer.GDLightMap",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("lights", JV.null), ("obstacles", JV.null), ("pixels", JV.null), ("colors", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("ambient", (JV.int 0)), ("ready", (JV.bool false))],
    statics := #[("NONE", JV.null), ("RAYS", (JR.asI (JV.int 1024))), ("ANGLE", (JV.double 0.0))],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("initialized_0", #[], false, m_initialized_0), 
        ("begin_5", #["int", "int", "int", "int", "int"], false, m_begin_5), 
        ("addLight_6", #["BasicArrayList", "int", "int", "int", "int", "String"], false, m_addLight_6), 
        ("addObstacle_4", #["BasicArrayList", "double", "double", "doubleArr"], false, m_addObstacle_4), 
        ("finish_0", #[], false, m_finish_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLightMap


namespace jclass_GDLightMap_Light

def jfields (this : JV) : JM JV := do
    JR.setField this "reach" (<- JR.newArray "D" 1 #[(<- JR.getStatic "GDLightMap" "RAYS")])
    JR.setField this "dx" (<- JR.newArray "D" 1 #[(<- JR.getStatic "GDLightMap" "RAYS")])
    JR.setField this "dy" (<- JR.newArray "D" 1 #[(<- JR.getStatic "GDLightMap" "RAYS")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_shadow_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (<- JR.call (<- JR.getField this "layer") "getXP_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call (<- JR.getField this "layer") "getYP_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_points))) then break
            let mut l_j : JV := (JR.asI (<- JR.rem ((<- JR.add l_i (JV.int 2))) (<- JR.alen l_points)))
            let mut l_ax : JV := (JR.asD (<- JR.sub (<- JR.aget l_points l_i) (JR.toD l_x)))
            let mut l_ay : JV := (JR.asD (<- JR.sub (<- JR.aget l_points (<- JR.add l_i (JV.int 1))) (JR.toD l_y)))
            let mut l_ex : JV := (JR.asD (<- JR.sub (<- JR.aget l_points l_j) (<- JR.aget l_points l_i)))
            let mut l_ey : JV := (JR.asD (<- JR.sub (<- JR.aget l_points (<- JR.add l_j (JV.int 1))) (<- JR.aget l_points (<- JR.add l_i (JV.int 1)))))
            let mut l_cross : JV := (JR.asD (<- JR.sub (<- JR.mul l_ax l_ey) (<- JR.mul l_ay l_ex)))
            if true then
                let mut l_rayIndex : JV := (JR.asI (JV.int 0))
                let mut jfor9 := true
                repeat
                    if !jfor9 then
                        l_rayIndex := (JR.inc l_rayIndex)
                        pure ()
                    jfor9 := false
                    if !(JR.truth (<- JR.lt l_rayIndex (<- JR.getStatic "GDLightMap" "RAYS"))) then break
                    let mut l_determinant : JV := (JR.asD (<- JR.sub (<- JR.mul (<- JR.aget (<- JR.getField this "dx") l_rayIndex) l_ey) (<- JR.mul (<- JR.aget (<- JR.getField this "dy") l_rayIndex) l_ex)))
                    if JR.truth (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_determinant]) (JV.double 0.000001)) then
                        continue
                    let mut l_distance : JV := (JR.asD (<- JR.div l_cross l_determinant))
                    if JR.truth (<- JR.cor (<- JR.lt l_distance (JV.double 0.0)) (do pure (<- JR.ge (<- JR.mul l_distance l_distance) (<- JR.aget (<- JR.getField this "reach") l_rayIndex)))) then
                        continue
                    let mut l_position : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.mul l_ax (<- JR.aget (<- JR.getField this "dy") l_rayIndex)) (<- JR.mul l_ay (<- JR.aget (<- JR.getField this "dx") l_rayIndex)))) l_determinant))
                    if JR.truth (<- JR.cand (<- JR.ge l_position (JV.double 0.0)) (do pure (<- JR.le l_position (JV.double 1.0)))) then
                        JR.aset (<- JR.getField this "reach") l_rayIndex (JR.asD (<- JR.mul l_distance l_distance))
                        pure ()
                    pure ()
                pure ()
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
            pure ()
        pure ()
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_radius : JV := (JR.asI (JR.arg jargs 1))
    let mut l_red : JV := (JR.asI (JR.arg jargs 2))
    let mut l_green : JV := (JR.asI (JR.arg jargs 3))
    let mut l_blue : JV := (JR.asI (JR.arg jargs 4))
    let mut l_texture : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layer" l_layer
    JR.setField this "textured" (JR.not (<- JR.call l_texture "isEmpty_0" #[]))
    JR.setField this "radius" (JR.asI l_radius)
    let mut l_side : JV := (JR.asI (<- JR.mul l_radius (JV.int 2)))
    JR.setField this "tint" (<- JR.newArray "I" 1 #[(<- JR.mul l_side l_side)])
    JR.setField this "ray" (<- JR.newArray "S" 1 #[(<- JR.mul l_side l_side)])
    let mut l_width : JV := (JR.asI (JV.int 1))
    let mut l_height : JV := (JR.asI (JV.int 1))
    let mut l_source : JV := (<- JR.arrayOf "I" #[(JV.int (-1))])
    if JR.truth (JR.not (<- JR.call l_texture "isEmpty_0" #[])) then
        let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_texture])
        l_width := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
        l_height := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
        l_source := (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
        let _ := (<- JR.call l_image "getRGB_7" #[l_source, (JV.int 0), l_width, (JV.int 0), (JV.int 0), l_width, l_height])
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.getStatic "GDLightMap" "RAYS"))) then break
            JR.aset (<- JR.getField this "dx") l_i (JR.asD (<- JR.callStatic "Math" "cos_1" #[(<- JR.mul (JR.toD l_i) (<- JR.getStatic "GDLightMap" "ANGLE"))]))
            JR.aset (<- JR.getField this "dy") l_i (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.mul (JR.toD l_i) (<- JR.getStatic "GDLightMap" "ANGLE"))]))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y l_side)) then break
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                let mut jfor7 := true
                repeat
                    if !jfor7 then
                        l_x := (JR.inc l_x)
                        pure ()
                    jfor7 := false
                    if !(JR.truth (<- JR.lt l_x l_side)) then break
                    let mut l_index : JV := (JR.asI (<- JR.add (<- JR.mul l_y l_side) l_x))
                    let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub l_x l_radius), (<- JR.sub l_y l_radius)]))
                    if JR.truth (<- JR.ge l_distance (JR.toD l_radius)) then
                        continue
                    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub l_y l_radius), (<- JR.sub l_x l_radius)]))
                    JR.aset (<- JR.getField this "ray") l_index (JR.asS (JR.toS ((<- JR.band (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div l_angle (<- JR.getStatic "GDLightMap" "ANGLE"))])) ((<- JR.sub (<- JR.getStatic "GDLightMap" "RAYS") (JV.int 1)))))))
                    let mut l_pixel : JV := (JR.asI (<- JR.aget l_source (<- JR.add (<- JR.mul ((<- JR.div (<- JR.mul l_y l_height) l_side)) l_width) (<- JR.div (<- JR.mul l_x l_width) l_side))))
                    let mut l_strength : JV := (JR.asD (<- JR.div (<- JR.mul (<- JR.mul ((<- JR.sub (JV.double 1.0) (<- JR.div l_distance (JR.toD l_radius)))) (JR.toD ((<- JR.ushr l_pixel (JV.int 24))))) (JR.toD ((<- JR.band l_pixel (JV.int 255))))) (JV.double 65025.0)))
                    JR.aset (<- JR.getField this "tint") l_index (JR.asI (<- JR.bor (<- JR.bor ((<- JR.shl (JR.toI ((<- JR.mul (JR.toD l_red) l_strength))) (JV.int 16))) ((<- JR.shl (JR.toI ((<- JR.mul (JR.toD l_green) l_strength))) (JV.int 8)))) (JR.toI ((<- JR.mul (JR.toD l_blue) l_strength)))))
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDLightMap_Light",
    javaName := "org.allbinary.game.layer.GDLightMap$Light",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layer", JV.null), ("textured", (JV.bool false)), ("radius", (JV.int 0)), ("tint", JV.null), ("ray", JV.null), ("reach", JV.null), ("dx", JV.null), ("dy", JV.null)],
    statics := #[],
    methods := #[
        ("shadow_1", #["doubleArr"], false, m_shadow_1), 
        ("jinit_6", #["GDGameLayer", "int", "int", "int", "int", "String"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLightMap_Light


namespace jclass_GDLightMap_Obstacle

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "layer") "gdObject") "Angle_0" #[])]))
    let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_angle]))
    let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_angle]))
    let mut l_w : JV := (JR.asI (<- JR.getField (<- JR.getField (<- JR.getField this "layer") "gdObject") "width"))
    let mut l_h : JV := (JR.asI (<- JR.getField (<- JR.getField (<- JR.getField this "layer") "gdObject") "height"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "vertices")))) then break
            let mut l_x : JV := (JR.asD (<- JR.mul ((<- JR.sub (<- JR.div (<- JR.aget (<- JR.getField this "vertices") l_i) (<- JR.getField this "width")) (JV.double 0.5))) l_w))
            let mut l_y : JV := (JR.asD (<- JR.mul ((<- JR.sub (<- JR.div (<- JR.aget (<- JR.getField this "vertices") (<- JR.add l_i (JV.int 1))) (<- JR.getField this "height")) (JV.double 0.5))) l_h))
            JR.aset (<- JR.getField this "world") l_i (JR.asD (<- JR.sub (<- JR.add (<- JR.add (<- JR.call (<- JR.getField this "layer") "getXP_0" #[]) (<- JR.mul (JR.toD l_w) (JV.double 0.5))) (<- JR.mul l_cos l_x)) (<- JR.mul l_sin l_y)))
            JR.aset (<- JR.getField this "world") (<- JR.add l_i (JV.int 1)) (JR.asD (<- JR.add (<- JR.add (<- JR.add (<- JR.call (<- JR.getField this "layer") "getYP_0" #[]) (<- JR.mul (JR.toD l_h) (JV.double 0.5))) (<- JR.mul l_sin l_x)) (<- JR.mul l_cos l_y)))
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
            pure ()
        pure ()
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asD (JR.arg jargs 1))
    let mut l_height : JV := (JR.asD (JR.arg jargs 2))
    let mut l_vertices : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layer" l_layer
    JR.setField this "width" l_width
    JR.setField this "height" l_height
    JR.setField this "vertices" l_vertices
    JR.setField this "world" (<- JR.newArray "D" 1 #[(<- JR.alen l_vertices)])
    pure this

initialize JR.registerClass {
    name := "GDLightMap_Obstacle",
    javaName := "org.allbinary.game.layer.GDLightMap$Obstacle",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layer", JV.null), ("vertices", JV.null), ("world", JV.null), ("width", (JV.double 0.0)), ("height", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("update_0", #[], false, m_update_0), 
        ("jinit_4", #["GDGameLayer", "double", "double", "doubleArr"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLightMap_Obstacle


