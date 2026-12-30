-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDMinimap

def jfields (this : JV) : JM JV := do
    JR.setField this "dots" (<- JR.new "ArrayList" #[])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDMinimap" "NONE" (<- JR.new "GDMinimap" #[])
    pure JV.null


def m_begin_14 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_follow : JV := (JR.arg jargs 1)
    let mut l_round : JV := (JR.arg jargs 2)
    let mut l_rotate : JV := (JR.arg jargs 3)
    let mut l_padding : JV := (JR.asD (JR.arg jargs 4))
    let mut l_range : JV := (JR.asD (JR.arg jargs 5))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 6))
    let mut l_left : JV := (JR.asD (JR.arg jargs 7))
    let mut l_top : JV := (JR.asD (JR.arg jargs 8))
    let mut l_areaWidth : JV := (JR.asD (JR.arg jargs 9))
    let mut l_areaHeight : JV := (JR.asD (JR.arg jargs 10))
    let mut l_shiftX : JV := (JR.asI (JR.arg jargs 11))
    let mut l_shiftY : JV := (JR.asI (JR.arg jargs 12))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 13))
    JR.setField this "used" (JR.asI (JV.int 0))
    JR.setField this "width" (JR.asI (<- JR.getField (<- JR.getField l_map "gdObject") "width"))
    JR.setField this "height" (JR.asI (<- JR.getField (<- JR.getField l_map "gdObject") "height"))
    JR.setField this "shiftX" (JR.asI l_shiftX)
    JR.setField this "shiftY" (JR.asI l_shiftY)
    JR.setField this "follow" l_follow
    JR.setField this "round" l_round
    JR.setField this "rotate" l_rotate
    JR.setField this "speed" (JR.asD l_speed)
    JR.setField this "sweep" (JR.asD (<- JR.rem ((<- JR.add (<- JR.getField this "sweep") (<- JR.mul (<- JR.mul (JR.toD l_elapsed) l_speed) (JV.double 0.001)))) (JV.double 360.0)))
    JR.setField this "focusX" (JR.asD (<- JR.add l_left (<- JR.div l_areaWidth (JV.double 2.0))))
    JR.setField this "focusY" (JR.asD (<- JR.add l_top (<- JR.div l_areaHeight (JV.double 2.0))))
    JR.setField this "angle" (JR.asD (JV.double 0.0))
    JR.setField this "radiusX" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub (<- JR.div (JR.toD (<- JR.getField this "width")) (JV.double 2.0)) l_padding)]))
    JR.setField this "radiusY" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub (<- JR.div (JR.toD (<- JR.getField this "height")) (JV.double 2.0)) l_padding)]))
    JR.setField this "scaleX" (JR.asD (<- JR.div (<- JR.getField this "radiusX") (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.cond l_follow (do pure l_range) (do pure (<- JR.div l_areaWidth (JV.double 2.0))))])))
    JR.setField this "scaleY" (JR.asD (<- JR.div (<- JR.getField this "radiusY") (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.cond l_follow (do pure l_range) (do pure (<- JR.div l_areaHeight (JV.double 2.0))))])))
    pure JV.null


def m_focus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_candidates : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "follow")) (do pure (<- JR.eq (<- JR.call l_candidates "size_0" #[]) (JV.int 0)))) then
        return JV.null
    let mut l_target : JV := (<- JR.call l_candidates "get_1" #[(JV.int 0)])
    JR.setField this "focusX" (JR.asD (JR.toD (<- JR.sub (<- JR.add (<- JR.call (<- JR.getField l_target "gdObject") "CenterX_0" #[]) (<- JR.getField this "shiftX")) (<- JR.getField l_target "viewOriginX"))))
    JR.setField this "focusY" (JR.asD (JR.toD (<- JR.sub (<- JR.add (<- JR.call (<- JR.getField l_target "gdObject") "CenterY_0" #[]) (<- JR.getField this "shiftY")) (<- JR.getField l_target "viewOriginY"))))
    if JR.truth (<- JR.getField this "rotate") then
        JR.setField this "angle" (JR.asD (JR.toD (JR.neg (<- JR.call (<- JR.getField l_target "gdObject") "Angle_0" #[]))))
        pure ()
    pure JV.null


def m_mark_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_color : JV := (JR.arg jargs 1)
    let mut l_shape : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asD (JR.arg jargs 3))
    let mut l_edge : JV := (JR.arg jargs 4)
    let mut l_rotateMarker : JV := (JR.arg jargs 5)
    let mut l_rgb : JV := (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[l_color]))
    let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField this "angle")])]))
    let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField this "angle")])]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
                continue
            let mut l_dx : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.sub (<- JR.add (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]) (<- JR.getField this "shiftX")) (<- JR.getField l_layer "viewOriginX"))) (<- JR.getField this "focusX")))
            let mut l_dy : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.sub (<- JR.add (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]) (<- JR.getField this "shiftY")) (<- JR.getField l_layer "viewOriginY"))) (<- JR.getField this "focusY")))
            let mut l_x : JV := (JR.asD (<- JR.mul ((<- JR.sub (<- JR.mul l_dx l_cos) (<- JR.mul l_dy l_sin))) (<- JR.getField this "scaleX")))
            let mut l_y : JV := (JR.asD (<- JR.mul ((<- JR.add (<- JR.mul l_dy l_cos) (<- JR.mul l_dx l_sin))) (<- JR.getField this "scaleY")))
            let mut l_distance : JV := (JR.asD (<- JR.cond (<- JR.getField this "round") (do pure (<- JR.callStatic "Math" "hypot_2" #[(<- JR.div l_x (<- JR.getField this "radiusX")), (<- JR.div l_y (<- JR.getField this "radiusY"))])) (do pure (<- JR.callStatic "Math" "max_2" #[(<- JR.callStatic "Math" "abs_1" #[(<- JR.div l_x (<- JR.getField this "radiusX"))]), (<- JR.callStatic "Math" "abs_1" #[(<- JR.div l_y (<- JR.getField this "radiusY"))])]))))
            if JR.truth (<- JR.gt l_distance (JV.double 1.0)) then
                if JR.truth (JR.not l_edge) then
                    continue
                l_x := (JR.castLike l_x (<- JR.div l_x l_distance))
                l_y := (JR.castLike l_y (<- JR.div l_y l_distance))
                pure ()
            if JR.truth (<- JR.eq (<- JR.getField this "used") (<- JR.call (<- JR.getField this "dots") "size_0" #[])) then
                let _ := (<- JR.call (<- JR.getField this "dots") "add_1" #[(<- JR.newArray "I" 1 #[(JV.int 6)])])
                pure ()
            let jtemp1 : JV := (<- JR.getField this "used")
            JR.setField this "used" (JR.inc jtemp1)
            let mut l_dot : JV := (<- JR.call (<- JR.getField this "dots") "get_1" #[jtemp1])
            JR.aset l_dot (JV.int 0) (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[l_x])))
            JR.aset l_dot (JV.int 1) (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[l_y])))
            JR.aset l_dot (JV.int 2) (JR.asI l_rgb)
            JR.aset l_dot (JV.int 3) (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div l_size (JV.double 2.0))]))]))
            JR.aset l_dot (JV.int 4) (JR.asI (<- JR.cond (<- JR.call (JV.str "Square") "equals_1" #[l_shape]) (do pure (JV.int 4)) (do pure (<- JR.cond (<- JR.call (JV.str "Triangle") "equals_1" #[l_shape]) (do pure (JV.int 3)) (do pure (<- JR.cond (<- JR.call (JV.str "Star") "equals_1" #[l_shape]) (do pure (JV.int 10)) (do pure (<- JR.cond (<- JR.call (JV.str "Diamond") "equals_1" #[l_shape]) (do pure (JV.int 8)) (do pure (JV.int 0))))))))))
            JR.aset l_dot (JV.int 5) (JR.asI (<- JR.add (JR.toI (<- JR.getField this "angle")) ((<- JR.cond l_rotateMarker (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])) (do pure (JV.int 0))))))
            pure ()
        pure ()
    pure JV.null


def m_finish_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "count" (JR.asI (<- JR.getField this "used"))
    pure JV.null


def m_line_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y1 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_rgb : JV := (JR.asI (JR.arg jargs 4))
    let mut l_length : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "max_2" #[(<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_x2 l_x1)]), (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_y2 l_y1)])])]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_i l_length)) then break
            let mut l_x : JV := (JR.asI (<- JR.add l_x1 (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toF ((<- JR.sub l_x2 l_x1))) (JR.toF l_i)) (JR.toF l_length))])))
            let mut l_y : JV := (JR.asI (<- JR.add l_y1 (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toF ((<- JR.sub l_y2 l_y1))) (JR.toF l_i)) (JR.toF l_length))])))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (JV.int 0)) (do pure (<- JR.lt l_x (<- JR.getField this "width")))) (do pure (<- JR.ge l_y (JV.int 0)))) (do pure (<- JR.lt l_y (<- JR.getField this "height")))) then
                JR.aset (<- JR.getField this "pixels") (<- JR.add (<- JR.mul l_y (<- JR.getField this "width")) l_x) (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_rgb))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asI (JR.arg jargs 1))
    let mut l_top : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.le (<- JR.getField this "width") (JV.int 0)) (do pure (<- JR.le (<- JR.getField this "height") (JV.int 0)))) then
        return JV.null
    if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "pixels")) (<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))) then
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
        pure ()
    else
        let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField this "pixels"), (JV.int 0)])
        pure ()
    let mut l_cx : JV := (JR.asI (<- JR.div (<- JR.getField this "width") (JV.int 2)))
    let mut l_cy : JV := (JR.asI (<- JR.div (<- JR.getField this "height") (JV.int 2)))
    if JR.truth (<- JR.ne (<- JR.getField this "speed") (JV.double 0.0)) then
        let _ := (<- JR.call this "line_5" #[l_cx, l_cy, (<- JR.add l_cx (JR.toI ((<- JR.mul (<- JR.getField this "radiusX") (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField this "sweep")])]))))), (<- JR.add l_cy (JR.toI ((<- JR.mul (<- JR.getField this "radiusY") (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField this "sweep")])]))))), (JV.int (JR.wrapI 0x55bb99))])
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.getField this "count"))) then break
            let mut l_dot : JV := (<- JR.call (<- JR.getField this "dots") "get_1" #[l_i])
            let mut l_x : JV := (JR.asI (<- JR.add l_cx (<- JR.aget l_dot (JV.int 0))))
            let mut l_y : JV := (JR.asI (<- JR.add l_cy (<- JR.aget l_dot (JV.int 1))))
            let mut l_r : JV := (JR.asI (<- JR.aget l_dot (JV.int 3)))
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.aget l_dot (JV.int 4)) (JV.int 0)) (do pure (<- JR.eq (<- JR.aget l_dot (JV.int 4)) (JV.int 4)))) then
                if true then
                    let mut l_row : JV := (JR.asI (JR.neg l_r))
                    repeat
                        if !(JR.truth (<- JR.le l_row l_r)) then break
                        let mut l_extent : JV := (JR.asI (<- JR.cond (<- JR.eq (<- JR.aget l_dot (JV.int 4)) (JV.int 4)) (do pure l_r) (do pure (JR.toI (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.sub (<- JR.mul l_r l_r) (<- JR.mul l_row l_row))])))))
                        let _ := (<- JR.call this "line_5" #[(<- JR.sub l_x l_extent), (<- JR.add l_y l_row), (<- JR.add l_x l_extent), (<- JR.add l_y l_row), (<- JR.aget l_dot (JV.int 2))])
                        l_row := (JR.inc l_row)
                        pure ()
                    pure ()
                pure ()
            else
                let mut l_sides : JV := (JR.asI (<- JR.cond (<- JR.eq (<- JR.aget l_dot (JV.int 4)) (JV.int 8)) (do pure (JV.int 4)) (do pure (<- JR.aget l_dot (JV.int 4)))))
                let mut l_previousX : JV := (JR.asI l_x)
                let mut l_previousY : JV := (JR.asI l_y)
                if true then
                    let mut l_point : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.le l_point l_sides)) then break
                        let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.add (JR.toD (<- JR.aget l_dot (JV.int 5))) (<- JR.div (<- JR.mul (JR.toD l_point) (JV.double 360.0)) (JR.toD l_sides)))]))
                        let mut l_radius : JV := (JR.asI (<- JR.cond (<- JR.cand (<- JR.eq l_sides (JV.int 10)) (do pure (<- JR.eq (<- JR.rem l_point (JV.int 2)) (JV.int 1)))) (do pure (<- JR.div l_r (JV.int 2))) (do pure l_r)))
                        let mut l_nextX : JV := (JR.asI (<- JR.add l_x (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_radius) (<- JR.callStatic "Math" "cos_1" #[l_angle]))]))))
                        let mut l_nextY : JV := (JR.asI (<- JR.add l_y (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_radius) (<- JR.callStatic "Math" "sin_1" #[l_angle]))]))))
                        if JR.truth (<- JR.gt l_point (JV.int 0)) then
                            let _ := (<- JR.call this "line_5" #[l_previousX, l_previousY, l_nextX, l_nextY, (<- JR.aget l_dot (JV.int 2))])
                            pure ()
                        l_previousX := (JR.asI l_nextX)
                        l_previousY := (JR.asI l_nextY)
                        l_point := (JR.inc l_point)
                        pure ()
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "width"), l_left, l_top, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDMinimap",
    javaName := "org.allbinary.game.layer.GDMinimap",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("dots", JV.null), ("pixels", JV.null), ("used", (JV.int 0)), ("count", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("shiftX", (JV.int 0)), ("shiftY", (JV.int 0)), ("follow", (JV.bool false)), ("round", (JV.bool false)), ("rotate", (JV.bool false)), ("sweep", (JV.double 0.0)), ("speed", (JV.double 0.0)), ("focusX", (JV.double 0.0)), ("focusY", (JV.double 0.0)), ("angle", (JV.double 0.0)), ("radiusX", (JV.double 0.0)), ("radiusY", (JV.double 0.0)), ("scaleX", (JV.double 0.0)), ("scaleY", (JV.double 0.0))],
    statics := #[("NONE", JV.null)],
    methods := #[
        ("begin_14", #["GDGameLayer", "boolean", "boolean", "boolean", "double", "double", "double", "double", "double", "double", "double", "int", "int", "long"], false, m_begin_14), 
        ("focus_1", #["BasicArrayList"], false, m_focus_1), 
        ("mark_6", #["BasicArrayList", "String", "String", "double", "boolean", "boolean"], false, m_mark_6), 
        ("finish_0", #[], false, m_finish_0), 
        ("line_5", #["int", "int", "int", "int", "int"], false, m_line_5), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDMinimap


