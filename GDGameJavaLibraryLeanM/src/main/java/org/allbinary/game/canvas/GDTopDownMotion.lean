-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTopDownMotion

def jfields (this : JV) : JM JV := do
    JR.setField this "motions" (<- JR.new "WeakHashMap" #[])
    JR.setField this "bounds" (<- JR.new "HashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "motions") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "bounds") "clear_0" #[])
    pure JV.null


def m_grid_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_cellSize : JV := (JR.asI (JR.arg jargs 1))
    let mut l_offsetX : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offsetY : JV := (JR.asI (JR.arg jargs 3))
    let mut l_motion : JV := (<- JR.call this "motion_1" #[l_layer])
    JR.setField l_motion "cellSize" l_cellSize
    JR.setField l_motion "offsetX" l_offsetX
    JR.setField l_motion "offsetY" l_offsetY
    pure JV.null


def m_usesGrid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_layer]) (do pure (<- JR.gt (<- JR.getField (<- JR.call (<- JR.getField this "motions") "get_1" #[l_layer]) "cellSize") (JV.int 0))))


def m_velocity_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_motion : JV := (<- JR.call this "motion_1" #[l_layer])
    return (JR.asD (<- JR.cond l_horizontal (do pure (<- JR.getField l_motion "vx")) (do pure (<- JR.getField l_motion "vy"))))


def m_angle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.getField (<- JR.call this "motion_1" #[l_layer]) "movementAngle"))


def m_stoppingCell_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 1))
    let mut l_deceleration : JV := (JR.asD (JR.arg jargs 2))
    let mut l_cellSize : JV := (JR.asI (JR.arg jargs 3))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 4))
    let mut l_distance : JV := (JR.asD (<- JR.cond (<- JR.gt l_deceleration (JV.double 0.0)) (do pure (<- JR.div (<- JR.mul l_speed (<- JR.callStatic "Math" "abs_1" #[l_speed])) ((<- JR.mul (JV.double 2.0) l_deceleration)))) (do pure (JV.int 0))))
    let mut l_index : JV := (JR.asD (<- JR.div ((<- JR.add (JR.toD (<- JR.sub l_position l_offset)) l_distance)) (JR.toD l_cellSize)))
    return (JR.asI (<- JR.add l_offset (<- JR.mul l_cellSize (JR.toI ((<- JR.cond (<- JR.lt l_speed (JV.double 0.0)) (do pure (<- JR.callStatic "Math" "floor_1" #[l_index])) (do pure (<- JR.callStatic "Math" "ceil_1" #[l_index]))))))))


def m_arrivalVelocity_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_distance : JV := (JR.asI (JR.arg jargs 0))
    let mut l_limit : JV := (JR.asD (JR.arg jargs 1))
    let mut l_deceleration : JV := (JR.asD (JR.arg jargs 2))
    let mut l_dt : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (<- JR.le l_dt (JV.double 0.0)) then
        return (JR.asD (JV.double 0.0))
    let mut l_speed : JV := (JR.asD (<- JR.cond (<- JR.gt l_deceleration (JV.double 0.0)) (do pure (<- JR.callStatic "Math" "min_2" #[l_limit, (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.mul (<- JR.mul (JV.double 2.0) l_deceleration) (<- JR.callStatic "Math" "abs_1" #[l_distance]))])])) (do pure l_limit)))
    return (JR.asD (<- JR.callStatic "Math" "copySign_2" #[(<- JR.callStatic "Math" "min_2" #[l_speed, (<- JR.div (<- JR.callStatic "Math" "abs_1" #[l_distance]) l_dt)]), l_distance]))


def m_animateDirection_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_prefix : JV := (JR.arg jargs 1)
    let mut l_directions : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 3))
    let mut l_body : JV := (<- JR.call this "motion_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.lt l_directions (JV.int 1)) (do pure (JR.not (<- JR.call this "moving_1" #[l_layer])))) then
        return JV.null
    let mut l_degrees : JV := (JR.asD (<- JR.sub (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_body "vy"), (<- JR.getField l_body "vx")])]) l_offset))
    let mut l_heading : JV := (JR.asI (<- JR.callStatic "Math" "floorMod_2" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul l_degrees (JR.toD l_directions)) (JV.double 360.0))])), l_directions]))
    let mut l_animation : JV := (<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[(<- JR.concat l_prefix l_heading)])
    if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[l_animation]) then
        let _ := (<- JR.call l_layer "resetAnimation_0" #[])
        pure ()
    pure JV.null


def m_active_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_behavior : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call l_state "enabled_2" #[l_layer, l_behavior]) then
        return (JV.bool true)
    let mut l_body : JV := (<- JR.call this "motion_1" #[l_layer])
    JR.setField l_body "controls" (JV.int 0)
    JR.setField l_body "vx" (JV.int 0)
    JR.setField l_body "vy" (JV.int 0)
    JR.setField l_body "remainderX" (JV.int 0)
    JR.setField l_body "remainderY" (JV.int 0)
    JR.setField l_body "brakingX" (JV.bool false)
    JR.setField l_body "brakingY" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField l_body "barriers") "clear_0" #[])
    return (JV.bool false)


def m_usePixelIsometry_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    JR.setField (<- JR.call this "motion_1" #[l_layer]) "pixelIsometric" (JV.bool true)
    pure JV.null


def m_needsBounds_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "bounds") "isEmpty_0" #[])


def m_registerBounds_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_animation : JV := (JR.asI (JR.arg jargs 1))
    let mut l_originX : JV := (JR.asD (JR.arg jargs 2))
    let mut l_originY : JV := (JR.asD (JR.arg jargs 3))
    let mut l_polygons : JV := (JR.arg jargs 4)
    let mut l_rectangles : JV := (<- JR.new "ArrayList" #[])
    for jeach0 in (<- JR.elements l_polygons) do
        let mut l_points : JV := jeach0
        if JR.truth (<- JR.lt (<- JR.alen l_points) (JV.int 6)) then
            continue
        let mut l_left : JV := (JR.asD (<- JR.aget l_points (JV.int 0)))
        let mut l_right : JV := (JR.asD l_left)
        let mut l_top : JV := (JR.asD (<- JR.aget l_points (JV.int 1)))
        let mut l_bottom : JV := (JR.asD l_top)
        if true then
            let mut l_i : JV := (JR.asI (JV.int 2))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen l_points))) then break
                l_left := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_left, (<- JR.aget l_points l_i)]))
                l_right := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_right, (<- JR.aget l_points l_i)]))
                l_top := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_top, (<- JR.aget l_points (<- JR.add l_i (JV.int 1)))]))
                l_bottom := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_bottom, (<- JR.aget l_points (<- JR.add l_i (JV.int 1)))]))
                l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
                pure ()
            pure ()
        if JR.truth (<- JR.cand (<- JR.gt l_right l_left) (do pure (<- JR.gt l_bottom l_top))) then
            let _ := (<- JR.call l_rectangles "add_1" #[(<- JR.arrayOf "I" #[(JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.sub l_left l_originX)])), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.sub l_top l_originY)])), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.sub l_right l_originX)])), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.sub l_bottom l_originY)]))])])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "bounds") "put_2" #[(<- JR.concat (<- JR.concat l_name (JV.str "/")) l_animation), (<- JR.call l_rectangles "toArray_1" #[(<- JR.newArray "I" 2 #[(JV.int 0)])])])
    pure JV.null


def m_motion_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[l_layer, (<- JR.new "GDTopDownMotion_Motion" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "motions") "get_1" #[l_layer])


def m_movingAround_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_center : JV := (JR.asD (JR.arg jargs 1))
    let mut l_tolerance : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call this "moving_1" #[l_layer])) then
        return (JV.bool false)
    let mut l_body : JV := (<- JR.call this "motion_1" #[l_layer])
    let mut l_delta : JV := (JR.asD (<- JR.sub (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_body "vy"), (<- JR.getField l_body "vx")])]) l_center))
    return (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.callStatic "Math" "IEEEremainder_2" #[l_delta, (JV.double 360.0)])]) l_tolerance)


def m_moving_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[l_layer])
    return (<- JR.cand (<- JR.ne l_body JV.null) (do pure ((<- JR.cor (<- JR.ne (<- JR.getField l_body "vx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField l_body "vy") (JV.int 0)))))))


def m_remappedControls_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_behavior : JV := (JR.arg jargs 2)
    let mut l_up : JV := (JR.arg jargs 3)
    let mut l_left : JV := (JR.arg jargs 4)
    let mut l_down : JV := (JR.arg jargs 5)
    let mut l_right : JV := (JR.arg jargs 6)
    if JR.truth (JR.not (<- JR.call l_state "enabled_2" #[l_layer, l_behavior])) then
        return JV.null
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_up "isEmpty_0" #[])) (do pure (<- JR.call l_state "held_1" #[l_up]))) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Up")])
        pure ()
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_left "isEmpty_0" #[])) (do pure (<- JR.call l_state "held_1" #[l_left]))) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Left")])
        pure ()
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_down "isEmpty_0" #[])) (do pure (<- JR.call l_state "held_1" #[l_down]))) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Down")])
        pure ()
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_right "isEmpty_0" #[])) (do pure (<- JR.call l_state "held_1" #[l_right]))) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Right")])
        pure ()
    pure JV.null


def m_control_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "motion_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "Left") "equalsIgnoreCase_1" #[l_name]) then
        JR.setField l_body "controls" (JR.castLike (<- JR.getField l_body "controls") (<- JR.bor (<- JR.getField l_body "controls") (JV.int 1)))
        pure ()
    if JR.truth (<- JR.call (JV.str "Right") "equalsIgnoreCase_1" #[l_name]) then
        JR.setField l_body "controls" (JR.castLike (<- JR.getField l_body "controls") (<- JR.bor (<- JR.getField l_body "controls") (JV.int 2)))
        pure ()
    if JR.truth (<- JR.call (JV.str "Up") "equalsIgnoreCase_1" #[l_name]) then
        JR.setField l_body "controls" (JR.castLike (<- JR.getField l_body "controls") (<- JR.bor (<- JR.getField l_body "controls") (JV.int 4)))
        pure ()
    if JR.truth (<- JR.call (JV.str "Down") "equalsIgnoreCase_1" #[l_name]) then
        JR.setField l_body "controls" (JR.castLike (<- JR.getField l_body "controls") (<- JR.bor (<- JR.getField l_body "controls") (JV.int 8)))
        pure ()
    pure JV.null


def m_useNavigationCollision_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    JR.setField (<- JR.call this "motion_1" #[l_layer]) "navigationCollision" (JV.bool true)
    pure JV.null


def m_separate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_obstacle : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "motion_1" #[l_layer])
    if JR.truth (JR.not (<- JR.call (<- JR.getField l_body "barriers") "contains_1" #[l_obstacle])) then
        let _ := (<- JR.call (<- JR.getField l_body "barriers") "add_1" #[l_obstacle])
        pure ()
    let _ := (<- JR.call this "pushOut_3" #[l_layer, l_obstacle, l_body])
    pure JV.null


def m_pushOut_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_obstacle : JV := (JR.arg jargs 1)
    let mut l_body : JV := (JR.arg jargs 2)
    let mut l_surfaces : JV := (<- JR.getField l_obstacle "tileSurfaces")
    if JR.truth (<- JR.ne l_surfaces (<- JR.getStatic "GDGameLayer" "NO_TILE_SURFACES")) then
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen l_surfaces))) then break
                let _ := (<- JR.call this "separateRectangle_6" #[l_layer, l_body, (<- JR.add (<- JR.call l_obstacle "getXP_0" #[]) (<- JR.aget l_surfaces l_i)), (<- JR.add (<- JR.call l_obstacle "getYP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 1)))), (<- JR.add (<- JR.call l_obstacle "getXP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 2)))), (<- JR.add (<- JR.call l_obstacle "getYP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 3))))])
                l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 4)))
                pure ()
            pure ()
        return JV.null
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.getField l_obstacle "gdObject") "name") (JV.str "/")) (<- JR.getField (<- JR.getField l_obstacle "gdObject") "animation"))
    if JR.truth (<- JR.call (<- JR.getField this "bounds") "containsKey_1" #[l_key]) then
        for jeach1 in (<- JR.elements (<- JR.call (<- JR.getField this "bounds") "get_1" #[l_key])) do
            let mut l_rectangle : JV := jeach1
            let _ := (<- JR.call this "separateRectangle_6" #[l_layer, l_body, (<- JR.add (<- JR.call l_obstacle "getXP_0" #[]) (<- JR.aget l_rectangle (JV.int 0))), (<- JR.add (<- JR.call l_obstacle "getYP_0" #[]) (<- JR.aget l_rectangle (JV.int 1))), (<- JR.add (<- JR.call l_obstacle "getXP_0" #[]) (<- JR.aget l_rectangle (JV.int 2))), (<- JR.add (<- JR.call l_obstacle "getYP_0" #[]) (<- JR.aget l_rectangle (JV.int 3)))])
            pure ()
        pure ()
    else
        let _ := (<- JR.call this "separateRectangle_6" #[l_layer, l_body, (<- JR.call l_obstacle "getXP_0" #[]), (<- JR.call l_obstacle "getYP_0" #[]), (<- JR.add (<- JR.call l_obstacle "getXP_0" #[]) (<- JR.getField (<- JR.getField l_obstacle "gdObject") "width")), (<- JR.add (<- JR.call l_obstacle "getYP_0" #[]) (<- JR.getField (<- JR.getField l_obstacle "gdObject") "height"))])
        pure ()
    pure JV.null


def m_separateRectangle_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (JR.arg jargs 1)
    let mut l_minX : JV := (JR.asI (JR.arg jargs 2))
    let mut l_minY : JV := (JR.asI (JR.arg jargs 3))
    let mut l_maxX : JV := (JR.asI (JR.arg jargs 4))
    let mut l_maxY : JV := (JR.asI (JR.arg jargs 5))
    let mut l_x : JV := (JR.asI (<- JR.call l_layer "getXP_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call l_layer "getYP_0" #[]))
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.getField l_layer "gdObject") "name") (JV.str "/")) (<- JR.getField (<- JR.getField l_layer "gdObject") "animation"))
    let mut l_shapes : JV := (<- JR.call (<- JR.getField this "bounds") "get_1" #[l_key])
    if JR.truth (<- JR.ne l_shapes JV.null) then
        for jeach2 in (<- JR.elements l_shapes) do
            let mut l_shape : JV := jeach2
            let _ := (<- JR.call this "resolveOverlap_6" #[l_layer, l_body, (<- JR.sub (<- JR.add (<- JR.call l_layer "getXP_0" #[]) (<- JR.aget l_shape (JV.int 2))) l_minX), (<- JR.sub (<- JR.sub l_maxX (<- JR.call l_layer "getXP_0" #[])) (<- JR.aget l_shape (JV.int 0))), (<- JR.sub (<- JR.add (<- JR.call l_layer "getYP_0" #[]) (<- JR.aget l_shape (JV.int 3))) l_minY), (<- JR.sub (<- JR.sub l_maxY (<- JR.call l_layer "getYP_0" #[])) (<- JR.aget l_shape (JV.int 1)))])
            pure ()
        pure ()
    else
        let _ := (<- JR.call this "resolveOverlap_6" #[l_layer, l_body, (<- JR.sub (<- JR.add l_x (<- JR.getField (<- JR.getField l_layer "gdObject") "width")) l_minX), (<- JR.sub l_maxX l_x), (<- JR.sub (<- JR.add l_y (<- JR.getField (<- JR.getField l_layer "gdObject") "height")) l_minY), (<- JR.sub l_maxY l_y)])
        pure ()
    pure JV.null


def m_resolveOverlap_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (JR.arg jargs 1)
    let mut l_left : JV := (JR.asI (JR.arg jargs 2))
    let mut l_right : JV := (JR.asI (JR.arg jargs 3))
    let mut l_top : JV := (JR.asI (JR.arg jargs 4))
    let mut l_bottom : JV := (JR.asI (JR.arg jargs 5))
    let mut l_x : JV := (JR.asI (<- JR.call l_layer "getXP_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call l_layer "getYP_0" #[]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le l_left (JV.int 0)) (do pure (<- JR.le l_right (JV.int 0)))) (do pure (<- JR.le l_top (JV.int 0)))) (do pure (<- JR.le l_bottom (JV.int 0)))) then
        return JV.null
    if JR.truth (<- JR.lt (<- JR.callStatic "Math" "min_2" #[l_left, l_right]) (<- JR.callStatic "Math" "min_2" #[l_top, l_bottom])) then
        let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.add l_x ((<- JR.cond (<- JR.lt l_left l_right) (do pure (JR.neg l_left)) (do pure l_right)))), l_y, (<- JR.call l_layer "getZP_0" #[])])
        JR.setField l_body "vx" (JV.int 0)
        JR.setField l_body "remainderX" (JV.int 0)
        pure ()
    else
        let _ := (<- JR.call l_layer "setPosition_3" #[l_x, (<- JR.add l_y ((<- JR.cond (<- JR.lt l_top l_bottom) (do pure (JR.neg l_top)) (do pure l_bottom)))), (<- JR.call l_layer "getZP_0" #[])])
        JR.setField l_body "vy" (JV.int 0)
        JR.setField l_body "remainderY" (JV.int 0)
        pure ()
    let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def m_ignoreDefaultControls_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_ignore : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call this "motion_1" #[l_layer]) "defaultControls" (<- JR.cond l_ignore (do pure (JV.int 0)) (do pure (JV.int 1)))
    pure JV.null


def m_setting_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_speed : JV := (JR.arg jargs 1)
    let mut l_initial : JV := (JR.asD (JR.arg jargs 2))
    let mut l_motion : JV := (<- JR.call this "motion_1" #[l_layer])
    let mut l_setting : JV := (JR.asD (<- JR.cond l_speed (do pure (<- JR.getField l_motion "speedSetting")) (do pure (<- JR.getField l_motion "decelerationSetting"))))
    return (JR.asD (<- JR.cond (<- JR.lt l_setting (JV.double 0.0)) (do pure l_initial) (do pure l_setting)))


def m_configure_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_speed : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth l_speed then
        JR.setField (<- JR.call this "motion_1" #[l_layer]) "speedSetting" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
        pure ()
    else
        JR.setField (<- JR.call this "motion_1" #[l_layer]) "decelerationSetting" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
        pure ()
    pure JV.null


def m_step_12 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 2))
    let mut l_initialControls : JV := (JR.arg jargs 3)
    let mut l_diagonals : JV := (JR.arg jargs 4)
    let mut l_defaultSpeed : JV := (JR.asD (JR.arg jargs 5))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 6))
    let mut l_defaultDeceleration : JV := (JR.asD (JR.arg jargs 7))
    let mut l_rotate : JV := (JR.arg jargs 8)
    let mut l_turnRate : JV := (JR.asD (JR.arg jargs 9))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 10))
    let mut l_movementOffset : JV := (JR.asD (JR.arg jargs 11))
    let mut l_body : JV := (<- JR.call this "motion_1" #[l_layer])
    let mut l_speed : JV := (JR.asD (<- JR.cond (<- JR.lt (<- JR.getField l_body "speedSetting") (JV.int 0)) (do pure l_defaultSpeed) (do pure (<- JR.getField l_body "speedSetting"))))
    let mut l_defaults : JV := (<- JR.cond (<- JR.lt (<- JR.getField l_body "defaultControls") (JV.int 0)) (do pure l_initialControls) (do pure (<- JR.eq (<- JR.getField l_body "defaultControls") (JV.int 1))))
    let mut l_deceleration : JV := (JR.asD (<- JR.cond (<- JR.lt (<- JR.getField l_body "decelerationSetting") (JV.int 0)) (do pure l_defaultDeceleration) (do pure (<- JR.getField l_body "decelerationSetting"))))
    let mut l_dt : JV := (JR.asD (<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_elapsed]) (JV.double 0.001)))
    let mut l_keys : JV := (JR.asI (<- JR.getField l_body "controls"))
    JR.setField l_body "controls" (JV.int 0)
    let mut l_x : JV := (JR.asI (<- JR.sub ((<- JR.cond (<- JR.cor (<- JR.ne ((<- JR.band l_keys (JV.int 2))) (JV.int 0)) (do pure (<- JR.cand l_defaults (do pure (<- JR.call l_state "held_1" #[(JV.str "Right")]))))) (do pure (JV.int 1)) (do pure (JV.int 0)))) ((<- JR.cond (<- JR.cor (<- JR.ne ((<- JR.band l_keys (JV.int 1))) (JV.int 0)) (do pure (<- JR.cand l_defaults (do pure (<- JR.call l_state "held_1" #[(JV.str "Left")]))))) (do pure (JV.int 1)) (do pure (JV.int 0))))))
    let mut l_y : JV := (JR.asI (<- JR.cond (<- JR.cand (JR.not l_diagonals) (do pure (<- JR.ne l_x (JV.int 0)))) (do pure (JV.int 0)) (do pure (<- JR.sub ((<- JR.cond (<- JR.cor (<- JR.ne ((<- JR.band l_keys (JV.int 8))) (JV.int 0)) (do pure (<- JR.cand l_defaults (do pure (<- JR.call l_state "held_1" #[(JV.str "Down")]))))) (do pure (JV.int 1)) (do pure (JV.int 0)))) ((<- JR.cond (<- JR.cor (<- JR.ne ((<- JR.band l_keys (JV.int 4))) (JV.int 0)) (do pure (<- JR.cand l_defaults (do pure (<- JR.call l_state "held_1" #[(JV.str "Up")]))))) (do pure (JV.int 1)) (do pure (JV.int 0))))))))
    let mut l_grid : JV := (<- JR.cand (<- JR.gt (<- JR.getField l_body "cellSize") (JV.int 0)) (do pure (<- JR.eq l_movementOffset (JV.double 0.0))))
    let mut l_brakeX : JV := (<- JR.cand (<- JR.cand l_grid (do pure (<- JR.eq l_x (JV.int 0)))) (do pure (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_body "vx")]) (JV.double 0.00001))))
    let mut l_brakeY : JV := (<- JR.cand (<- JR.cand l_grid (do pure (<- JR.eq l_y (JV.int 0)))) (do pure (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_body "vy")]) (JV.double 0.00001))))
    if JR.truth (<- JR.cand l_brakeX (do pure (JR.not (<- JR.getField l_body "brakingX")))) then
        JR.setField l_body "targetX" (<- JR.callStatic "GDTopDownMotion" "stoppingCell_5" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.getField l_body "vx"), l_deceleration, (<- JR.getField l_body "cellSize"), (<- JR.getField l_body "offsetX")])
        pure ()
    if JR.truth (<- JR.cand l_brakeY (do pure (JR.not (<- JR.getField l_body "brakingY")))) then
        JR.setField l_body "targetY" (<- JR.callStatic "GDTopDownMotion" "stoppingCell_5" #[(<- JR.call l_layer "getYP_0" #[]), (<- JR.getField l_body "vy"), l_deceleration, (<- JR.getField l_body "cellSize"), (<- JR.getField l_body "offsetY")])
        pure ()
    JR.setField l_body "brakingX" l_brakeX
    JR.setField l_body "brakingY" l_brakeY
    let mut l_active : JV := (<- JR.cor (<- JR.ne l_x (JV.int 0)) (do pure (<- JR.ne l_y (JV.int 0))))
    let mut l_heading : JV := (JR.asD (<- JR.add (<- JR.callStatic "Math" "atan2_2" #[l_y, l_x]) (<- JR.callStatic "Math" "toRadians_1" #[l_movementOffset])))
    let mut l_goalX : JV := (JR.asD (<- JR.cond l_active (do pure (<- JR.mul l_speed (<- JR.callStatic "Math" "cos_1" #[l_heading]))) (do pure (JV.int 0))))
    let mut l_goalY : JV := (JR.asD (<- JR.cond l_active (do pure (<- JR.mul l_speed (<- JR.callStatic "Math" "sin_1" #[l_heading]))) (do pure (JV.int 0))))
    let mut l_difference : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub l_goalX (<- JR.getField l_body "vx")), (<- JR.sub l_goalY (<- JR.getField l_body "vy"))]))
    let mut l_limit : JV := (JR.asD (<- JR.mul l_dt ((<- JR.cond l_active (do pure l_acceleration) (do pure l_deceleration)))))
    if JR.truth (<- JR.le l_difference l_limit) then
        JR.setField l_body "vx" l_goalX
        JR.setField l_body "vy" l_goalY
        pure ()
    else
        JR.setField l_body "vx" (JR.castLike (<- JR.getField l_body "vx") (<- JR.add (<- JR.getField l_body "vx") (<- JR.div (<- JR.mul ((<- JR.sub l_goalX (<- JR.getField l_body "vx"))) l_limit) l_difference)))
        JR.setField l_body "vy" (JR.castLike (<- JR.getField l_body "vy") (<- JR.add (<- JR.getField l_body "vy") (<- JR.div (<- JR.mul ((<- JR.sub l_goalY (<- JR.getField l_body "vy"))) l_limit) l_difference)))
        pure ()
    if JR.truth l_brakeX then
        JR.setField l_body "vx" (<- JR.callStatic "GDTopDownMotion" "arrivalVelocity_4" #[(<- JR.sub (<- JR.getField l_body "targetX") (<- JR.call l_layer "getXP_0" #[])), l_speed, l_deceleration, l_dt])
        if JR.truth (JR.not l_diagonals) then
            JR.setField l_body "vy" (JV.int 0)
            pure ()
        pure ()
    if JR.truth l_brakeY then
        JR.setField l_body "vy" (<- JR.callStatic "GDTopDownMotion" "arrivalVelocity_4" #[(<- JR.sub (<- JR.getField l_body "targetY") (<- JR.call l_layer "getYP_0" #[])), l_speed, l_deceleration, l_dt])
        if JR.truth (JR.not l_diagonals) then
            JR.setField l_body "vx" (JV.int 0)
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.call this "moving_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField l_body "barriers") "clear_0" #[])
        return JV.null
    JR.setField l_body "movementAngle" (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_body "vy"), (<- JR.getField l_body "vx")])])
    if JR.truth (<- JR.getField l_body "pixelIsometric") then
        let mut l_projected : JV := (JR.asD (<- JR.mul (<- JR.callStatic "Math" "sqrt_1" #[(JV.double 0.5)]) l_dt))
        JR.setField l_body "remainderX" (JR.castLike (<- JR.getField l_body "remainderX") (<- JR.add (<- JR.getField l_body "remainderX") (<- JR.mul ((<- JR.sub (<- JR.getField l_body "vx") (<- JR.getField l_body "vy"))) l_projected)))
        JR.setField l_body "remainderY" (JR.castLike (<- JR.getField l_body "remainderY") (<- JR.add (<- JR.getField l_body "remainderY") (<- JR.mul (<- JR.mul ((<- JR.add (<- JR.getField l_body "vx") (<- JR.getField l_body "vy"))) l_projected) (JV.double 0.5))))
        pure ()
    else
        JR.setField l_body "remainderX" (JR.castLike (<- JR.getField l_body "remainderX") (<- JR.add (<- JR.getField l_body "remainderX") (<- JR.mul (<- JR.getField l_body "vx") l_dt)))
        JR.setField l_body "remainderY" (JR.castLike (<- JR.getField l_body "remainderY") (<- JR.add (<- JR.getField l_body "remainderY") (<- JR.mul (<- JR.getField l_body "vy") l_dt)))
        pure ()
    let mut l_dx : JV := (JR.asI (JR.toI (<- JR.getField l_body "remainderX")))
    let mut l_dy : JV := (JR.asI (JR.toI (<- JR.getField l_body "remainderY")))
    JR.setField l_body "remainderX" (JR.castLike (<- JR.getField l_body "remainderX") (<- JR.sub (<- JR.getField l_body "remainderX") l_dx))
    JR.setField l_body "remainderY" (JR.castLike (<- JR.getField l_body "remainderY") (<- JR.sub (<- JR.getField l_body "remainderY") l_dy))
    if JR.truth l_rotate then
        let mut l_diff : JV := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (<- JR.add (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_body "vy"), (<- JR.getField l_body "vx")])]) l_offset) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[]))), (JV.int 360)]))
        JR.setField l_body "remainderAngle" (JR.castLike (<- JR.getField l_body "remainderAngle") (<- JR.add (<- JR.getField l_body "remainderAngle") (<- JR.callStatic "Math" "max_2" #[(<- JR.mul (JR.neg l_turnRate) l_dt), (<- JR.callStatic "Math" "min_2" #[l_diff, (<- JR.mul l_turnRate l_dt)])])))
        let mut l_change : JV := (JR.asI (JR.toI (<- JR.getField l_body "remainderAngle")))
        JR.setField l_body "remainderAngle" (JR.castLike (<- JR.getField l_body "remainderAngle") (<- JR.sub (<- JR.getField l_body "remainderAngle") l_change))
        if JR.truth (<- JR.ne l_change (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS ((<- JR.add (JR.toI (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])) l_change))), l_layer])
            pure ()
        pure ()
    if JR.truth (<- JR.cand l_brakeX (do pure (<- JR.eq (<- JR.add (<- JR.call l_layer "getXP_0" #[]) l_dx) (<- JR.getField l_body "targetX")))) then
        JR.setField l_body "vx" (JV.int 0)
        JR.setField l_body "remainderX" (JV.int 0)
        pure ()
    if JR.truth (<- JR.cand l_brakeY (do pure (<- JR.eq (<- JR.add (<- JR.call l_layer "getYP_0" #[]) l_dy) (<- JR.getField l_body "targetY")))) then
        JR.setField l_body "vy" (JV.int 0)
        JR.setField l_body "remainderY" (JV.int 0)
        pure ()
    let mut l_nextX : JV := (JR.asI (<- JR.add (<- JR.call l_layer "getXP_0" #[]) l_dx))
    let mut l_nextY : JV := (JR.asI (<- JR.add (<- JR.call l_layer "getYP_0" #[]) l_dy))
    if JR.truth (<- JR.cand (<- JR.getField l_body "navigationCollision") (do pure (JR.not (<- JR.call (<- JR.getField l_state "navigation") "traversable_2" #[l_nextX, l_nextY])))) then
        if JR.truth (<- JR.call (<- JR.getField l_state "navigation") "traversable_2" #[l_nextX, (<- JR.call l_layer "getYP_0" #[])]) then
            l_nextY := (JR.asI (<- JR.call l_layer "getYP_0" #[]))
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getField l_state "navigation") "traversable_2" #[(<- JR.call l_layer "getXP_0" #[]), l_nextY]) then
                l_nextX := (JR.asI (<- JR.call l_layer "getXP_0" #[]))
                pure ()
            else
                l_nextX := (JR.asI (<- JR.call l_layer "getXP_0" #[]))
                l_nextY := (JR.asI (<- JR.call l_layer "getYP_0" #[]))
                pure ()
        pure ()
    JR.setField l_body "navigationCollision" (JV.bool false)
    let _ := (<- JR.call l_layer "setPosition_3" #[l_nextX, l_nextY, (<- JR.call l_layer "getZP_0" #[])])
    let _ := (<- JR.call l_layer "updateGDObject_1" #[l_elapsed])
    for jeach3 in (<- JR.elements (<- JR.getField l_body "barriers")) do
        let mut l_barrier : JV := jeach3
        if JR.truth (JR.not (<- JR.call l_barrier "isDestroyed_0" #[])) then
            let _ := (<- JR.call this "pushOut_3" #[l_layer, l_barrier, l_body])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField l_body "barriers") "clear_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDTopDownMotion",
    javaName := "org.allbinary.game.canvas.GDTopDownMotion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("motions", JV.null), ("bounds", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("grid_4", #["GDGameLayer", "int", "int", "int"], false, m_grid_4), 
        ("usesGrid_1", #["GDGameLayer"], false, m_usesGrid_1), 
        ("velocity_2", #["GDGameLayer", "boolean"], false, m_velocity_2), 
        ("angle_1", #["GDGameLayer"], false, m_angle_1), 
        ("stoppingCell_5", #["int", "double", "double", "int", "int"], true, m_stoppingCell_5), 
        ("arrivalVelocity_4", #["int", "double", "double", "double"], true, m_arrivalVelocity_4), 
        ("animateDirection_4", #["GDGameLayer", "String", "int", "double"], false, m_animateDirection_4), 
        ("active_3", #["GDGameLayer", "GDInstructionState", "String"], false, m_active_3), 
        ("usePixelIsometry_1", #["GDGameLayer"], false, m_usePixelIsometry_1), 
        ("needsBounds_0", #[], false, m_needsBounds_0), 
        ("registerBounds_5", #["String", "int", "double", "double", "doubleArrArr"], false, m_registerBounds_5), 
        ("motion_1", #["GDGameLayer"], false, m_motion_1), 
        ("movingAround_3", #["GDGameLayer", "double", "double"], false, m_movingAround_3), 
        ("moving_1", #["GDGameLayer"], false, m_moving_1), 
        ("remappedControls_7", #["GDGameLayer", "GDInstructionState", "String", "String", "String", "String", "String"], false, m_remappedControls_7), 
        ("control_2", #["GDGameLayer", "String"], false, m_control_2), 
        ("useNavigationCollision_1", #["GDGameLayer"], false, m_useNavigationCollision_1), 
        ("separate_2", #["GDGameLayer", "GDGameLayer"], false, m_separate_2), 
        ("pushOut_3", #["GDGameLayer", "GDGameLayer", "Motion"], false, m_pushOut_3), 
        ("separateRectangle_6", #["GDGameLayer", "Motion", "int", "int", "int", "int"], false, m_separateRectangle_6), 
        ("resolveOverlap_6", #["GDGameLayer", "Motion", "int", "int", "int", "int"], false, m_resolveOverlap_6), 
        ("ignoreDefaultControls_2", #["GDGameLayer", "boolean"], false, m_ignoreDefaultControls_2), 
        ("setting_3", #["GDGameLayer", "boolean", "double"], false, m_setting_3), 
        ("configure_3", #["GDGameLayer", "boolean", "double"], false, m_configure_3), 
        ("step_12", #["GDGameLayer", "GDInstructionState", "long", "boolean", "boolean", "double", "double", "double", "boolean", "double", "double", "double"], false, m_step_12), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTopDownMotion


namespace jclass_GDTopDownMotion_Motion

def jfields (this : JV) : JM JV := do
    JR.setField this "speedSetting" (JR.asD (JR.toD (JV.int (-1))))
    JR.setField this "decelerationSetting" (JR.asD (JR.toD (JV.int (-1))))
    JR.setField this "defaultControls" (JR.asI (JV.int (-1)))
    JR.setField this "barriers" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDTopDownMotion_Motion",
    javaName := "org.allbinary.game.canvas.GDTopDownMotion$Motion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("vx", (JV.double 0.0)), ("vy", (JV.double 0.0)), ("remainderX", (JV.double 0.0)), ("remainderY", (JV.double 0.0)), ("remainderAngle", (JV.double 0.0)), ("movementAngle", (JV.double 0.0)), ("speedSetting", (JV.double 0.0)), ("decelerationSetting", (JV.double 0.0)), ("defaultControls", (JV.int 0)), ("controls", (JV.int 0)), ("cellSize", (JV.int 0)), ("offsetX", (JV.int 0)), ("offsetY", (JV.int 0)), ("brakingX", (JV.bool false)), ("brakingY", (JV.bool false)), ("pixelIsometric", (JV.bool false)), ("navigationCollision", (JV.bool false)), ("targetX", (JV.int 0)), ("targetY", (JV.int 0)), ("barriers", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTopDownMotion_Motion


