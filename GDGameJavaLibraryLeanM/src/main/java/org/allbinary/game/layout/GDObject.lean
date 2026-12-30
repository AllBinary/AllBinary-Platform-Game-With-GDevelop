-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDObject

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "noDecimalTrigTable" (<- JR.callStatic "NoDecimalTrigTable" "getInstance_0" #[])
    JR.setField this "initialVariables" (<- JR.callStatic "GDInitialVariables" "getInstance_0" #[])
    JR.setField this "behaviorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[]) "MAX")])
    JR.setField this "isBehaviorEnabledArray" (<- JR.newArray "Z" 1 #[(JV.int 10)])
    JR.setField this "hasBehaviorArray" (<- JR.newArray "Z" 1 #[(JV.int 10)])
    JR.setField this "gdLayerName" (JV.str "")
    JR.setField this "sharedFrame" (<- JR.getStatic "GDObject" "NO_SHARED_FRAME")
    JR.setField this "scaleX" (JR.asF (JV.float 1.0))
    JR.setField this "scaleY" (JR.asF (JV.float 1.0))
    JR.setField this "initScaleX" (JR.asF (JV.float 1.0))
    JR.setField this "initScaleY" (JR.asF (JV.float 1.0))
    JR.setField this "customScale" (JR.asF (JV.float 1.0))
    JR.setField this "video" (<- JR.getStatic "GDVideoTimeline" "EMPTY")
    JR.setField this "turrets" (<- JR.getStatic "GDObject" "NO_TURRETS")
    JR.setField this "timeScale" (JR.asF (JV.float 1.0))
    JR.setField this "opacity" (JR.asF (JV.float 255.0))
    JR.setField this "basicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")
    JR.setField this "forceAngle" (JR.asI (JV.int 0))
    JR.setField this "centeredParts" (<- JR.getStatic "GDObject" "NO_PARTS")
    JR.setField this "animationParts" (<- JR.getStatic "GDObject" "NO_ANIMATION_PARTS")
    JR.setField this "offsetX" (JR.asF (<- JR.call (<- JR.callStatic "GDConfig" "getInstance_0" #[]) "getInverseScale_0" #[]))
    JR.setField this "offsetY" (JR.asF (JV.float 1.00))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDObject" "NO_SHARED_FRAME" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setStatic "GDObject" "NO_TURRETS" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setStatic "GDObject" "NO_PARTS" (<- JR.newArray "D" 2 #[(JV.int 0)])
    JR.setStatic "GDObject" "NO_ANIMATION_PARTS" (<- JR.newArray "D" 3 #[(JV.int 0)])
    pure JV.null


def m_configureTurret_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_minimum : JV := (JR.asD (JR.arg jargs 1))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 2))
    let mut l_speedMax : JV := (JR.asD (JR.arg jargs 3))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 4))
    let mut l_deceleration : JV := (JR.asD (JR.arg jargs 5))
    let mut l_rotate : JV := (JR.arg jargs 6)
    let mut l_configured : JV := (<- JR.newArray "L" 1 #[(<- JR.add (<- JR.alen (<- JR.getField this "turrets")) (JV.int 1))])
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "turrets"), (JV.int 0), l_configured, (JV.int 0), (<- JR.alen (<- JR.getField this "turrets"))])
    JR.aset l_configured (<- JR.alen (<- JR.getField this "turrets")) (<- JR.new "GDTurret" #[l_name, l_minimum, l_maximum, l_speedMax, l_acceleration, l_deceleration, l_rotate])
    JR.setField this "turrets" l_configured
    pure JV.null


def m_turret_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    for jeach0 in (<- JR.elements (<- JR.getField this "turrets")) do
        let mut l_turret : JV := jeach0
        if JR.truth (<- JR.call (<- JR.getField l_turret "name") "equals_1" #[l_name]) then
            return l_turret
        pure ()
    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unknown turret ") l_name)])


def m_configureClip_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frames : JV := (JR.asI (JR.arg jargs 0))
    let mut l_strip : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rate : JV := (JR.asD (JR.arg jargs 2))
    let mut l_loop : JV := (JR.arg jargs 3)
    let mut l_volume : JV := (JR.asD (JR.arg jargs 4))
    JR.setField this "video" (<- JR.new "GDVideoTimeline" #[l_frames, l_strip, l_rate, l_loop, l_volume])
    pure JV.null


def m_set_4_String_double_double_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unknown : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_zOrder : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call this "set_4" #[l_unknown, (JR.toI l_x), (JR.toI l_y), l_zOrder])
    pure JV.null


def m_set_4_String_int_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unknown : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_zOrder : JV := (JR.asI (JR.arg jargs 3))
    JR.setField this "xP" (JR.asI l_x)
    JR.setField this "yP" (JR.asI l_y)
    JR.setField this "remainderX" (JR.asD (JV.double 0.0))
    JR.setField this "remainderY" (JR.asD (JV.double 0.0))
    JR.setField this "zOrder" (JR.asI l_zOrder)
    JR.setField this "placementDepthBase" (JR.asI (JV.int 0))
    pure JV.null


def m_updateScale_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 0))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 1))
    JR.setField this "initScaleX" (JR.asF l_scaleX)
    JR.setField this "initScaleY" (JR.asF l_scaleY)
    let _ := (<- JR.call this "updateSize_2" #[(JR.toI ((<- JR.mul (JR.toF (<- JR.getField this "width")) l_scaleX))), (JR.toI ((<- JR.mul (JR.toF (<- JR.getField this "height")) l_scaleY)))])
    pure JV.null


def m_updateSize_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "halfWidth" (JR.asI (<- JR.div l_width (JV.int 2)))
    JR.setField this "halfHeight" (JR.asI (<- JR.div l_height (JV.int 2)))
    pure JV.null


def m_hasEffect_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_usesMultipleDirections_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_Direction_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "directionOrAngle_0" #[]))


def m_Animation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "animation"))


def m_directionOrAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asI (JR.toI (<- JR.call this "Angle_0" #[])))
    if JR.truth (<- JR.call this "usesMultipleDirections_0" #[]) then
        let mut l_normalized : JV := (JR.asI (<- JR.rem ((<- JR.add ((<- JR.rem l_angle (JV.int 360))) (JV.int 360))) (JV.int 360)))
        return (JR.asI (<- JR.rem ((<- JR.div ((<- JR.add l_normalized (JV.int 22))) (JV.int 45))) (JV.int 8)))
    return (JR.asI l_angle)


def m_ForceAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "forceAngle"))


def m_animationFrameCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_setAnimationByIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call this "setAnimation_1" #[(<- JR.call this "getAnimationFromIndex_1" #[l_index])])


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_Width_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicsCanBeNull : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.getField this "width"))


def m_Height_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicsCanBeNull : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.getField this "height"))


def m_addX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_change : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "remainderX" (JR.castLike (<- JR.getField this "remainderX") (<- JR.add (<- JR.getField this "remainderX") l_change))
    let mut l_delta : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "remainderX")])))
    JR.setField this "remainderX" (JR.castLike (<- JR.getField this "remainderX") (<- JR.sub (<- JR.getField this "remainderX") (JR.toD l_delta)))
    JR.setField this "xP" (JR.castLike (<- JR.getField this "xP") (<- JR.add (<- JR.getField this "xP") l_delta))
    pure JV.null


def m_setX_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call this "setX_1" #[(JR.toI l_x)])
    pure JV.null


def m_setX_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "xP" (JR.asI l_x)
    pure JV.null


def m_addY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_change : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "remainderY" (JR.castLike (<- JR.getField this "remainderY") (<- JR.add (<- JR.getField this "remainderY") l_change))
    let mut l_delta : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "remainderY")])))
    JR.setField this "remainderY" (JR.castLike (<- JR.getField this "remainderY") (<- JR.sub (<- JR.getField this "remainderY") (JR.toD l_delta)))
    JR.setField this "yP" (JR.castLike (<- JR.getField this "yP") (<- JR.add (<- JR.getField this "yP") l_delta))
    pure JV.null


def m_setY_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call this "setY_1" #[(JR.toI l_y)])
    pure JV.null


def m_setY_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "yP" (JR.asI l_y)
    pure JV.null


def m_X_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "xP"))


def m_Y_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "yP"))


def m_AngleToObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_other : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call this "AngleToPosition_2" #[(<- JR.call l_other "CenterX_0" #[]), (<- JR.call l_other "CenterY_0" #[])]))


def m_AngleToPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub l_y (<- JR.call this "CenterY_0" #[])), (<- JR.sub l_x (<- JR.call this "CenterX_0" #[]))])])])))


def m_BoundingBoxLeft_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "X_0" #[]))


def m_BoundingBoxBottom_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "Y2_0" #[]))


def m_BoundingBoxTop_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "Y_0" #[]))


def m_XFromAngleAndDistance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 0))
    let mut l_distance : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.add (JR.toD (<- JR.call this "CenterX_0" #[])) (<- JR.mul l_distance (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])]))))


def m_YFromAngleAndDistance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 0))
    let mut l_distance : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.add (JR.toD (<- JR.call this "CenterY_0" #[])) (<- JR.mul l_distance (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])]))))


def m_BoundingBoxCenterX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CenterX_0" #[]))


def m_BoundingBoxCenterY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CenterY_0" #[]))


def m_BoundingBoxRight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "X2_0" #[]))


def m_ScaleX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (<- JR.getField this "scaleX"))


def m_ScaleY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (<- JR.getField this "scaleY"))


def m_collisionParts_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cond (<- JR.cand (<- JR.ge (<- JR.getField this "animation") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "animation") (<- JR.alen (<- JR.getField this "animationParts"))))) (do pure (<- JR.aget (<- JR.getField this "animationParts") (<- JR.getField this "animation"))) (do pure (<- JR.getField this "centeredParts")))


def m_intersectsCenteredParts_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_box : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "scaleX") (JV.float 0.0)) (do pure (<- JR.eq (<- JR.getField this "scaleY") (JV.float 0.0)))) then
        return (JV.bool false)
    let mut l_cx : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.sub (<- JR.add (<- JR.call l_box "X_0" #[]) (<- JR.mul (<- JR.getField l_box "width") (JV.double 0.5))) (<- JR.mul (<- JR.getField l_box "boxOriginX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_box "scaleX")]))) (<- JR.call this "X_0" #[]))) (<- JR.getField this "scaleX")))
    let mut l_cy : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.sub (<- JR.add (<- JR.call l_box "Y_0" #[]) (<- JR.mul (<- JR.getField l_box "height") (JV.double 0.5))) (<- JR.mul (<- JR.getField l_box "boxOriginY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_box "scaleY")]))) (<- JR.call this "Y_0" #[]))) (<- JR.getField this "scaleY")))
    let mut l_halfWidth : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.div (<- JR.mul (<- JR.getField l_box "width") (JV.double 0.5)) (<- JR.getField this "scaleX"))]))
    let mut l_halfHeight : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.div (<- JR.mul (<- JR.getField l_box "height") (JV.double 0.5)) (<- JR.getField this "scaleY"))]))
    for jeach1 in (<- JR.elements (<- JR.call this "collisionParts_0" #[])) do
        let mut l_vertices : JV := jeach1
        let mut l_separated : JV := (JV.bool false)
        if true then
            let mut l_edge : JV := (JR.asI (JV.int (-4)))
            let mut jfor0 := true
            repeat
                if !jfor0 then
                    l_edge := (JR.castLike l_edge (<- JR.add l_edge (JV.int 2)))
                    pure ()
                jfor0 := false
                if !(JR.truth (<- JR.lt l_edge (<- JR.alen l_vertices))) then break
                let mut l_next : JV := (JR.asI (<- JR.cond (<- JR.eq (<- JR.add l_edge (JV.int 2)) (<- JR.alen l_vertices)) (do pure (JV.int 0)) (do pure (<- JR.add l_edge (JV.int 2)))))
                let mut l_nx : JV := (JR.asD (<- JR.cond (<- JR.lt l_edge (JV.int 0)) (do pure ((<- JR.cond (<- JR.eq l_edge (JV.int (-4))) (do pure (JV.int 1)) (do pure (JV.int 0))))) (do pure (<- JR.sub (<- JR.aget l_vertices (<- JR.add l_next (JV.int 1))) (<- JR.aget l_vertices (<- JR.add l_edge (JV.int 1)))))))
                let mut l_ny : JV := (JR.asD (<- JR.cond (<- JR.lt l_edge (JV.int 0)) (do pure ((<- JR.cond (<- JR.eq l_edge (JV.int (-2))) (do pure (JV.int 1)) (do pure (JV.int 0))))) (do pure (<- JR.sub (<- JR.aget l_vertices l_edge) (<- JR.aget l_vertices l_next)))))
                if JR.truth (<- JR.cand (<- JR.eq l_nx (JV.double 0.0)) (do pure (<- JR.eq l_ny (JV.double 0.0)))) then
                    continue
                let mut l_radius : JV := (JR.asD (<- JR.add (<- JR.mul l_halfWidth (<- JR.callStatic "Math" "abs_1" #[l_nx])) (<- JR.mul l_halfHeight (<- JR.callStatic "Math" "abs_1" #[l_ny]))))
                let mut l_min : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
                let mut l_max : JV := (JR.asD (<- JR.getStatic "Double" "NEGATIVE_INFINITY"))
                if true then
                    let mut l_point : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_point (<- JR.alen l_vertices))) then break
                        let mut l_distance : JV := (JR.asD (<- JR.add (<- JR.mul ((<- JR.sub (<- JR.aget l_vertices l_point) l_cx)) l_nx) (<- JR.mul ((<- JR.sub (<- JR.aget l_vertices (<- JR.add l_point (JV.int 1))) l_cy)) l_ny)))
                        l_min := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_min, l_distance]))
                        l_max := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_max, l_distance]))
                        l_point := (JR.castLike l_point (<- JR.add l_point (JV.int 2)))
                        pure ()
                    pure ()
                if JR.truth (<- JR.cor (<- JR.gt l_min l_radius) (do pure (<- JR.lt l_max (JR.neg l_radius)))) then
                    l_separated := (JV.bool true)
                    break
                pure ()
            pure ()
        if JR.truth (JR.not l_separated) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_rotateAboutOrigin_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originX : JV := (JR.asD (JR.arg jargs 0))
    let mut l_originY : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "centerAtOrigin" (JV.bool true)
    let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "Angle_0" #[])]))
    let mut l_cosine : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_radians]))
    let mut l_sine : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_radians]))
    let mut l_x : JV := (JR.asD (<- JR.sub (<- JR.mul (JR.toD (<- JR.getField this "width")) (JV.double 0.5)) l_originX))
    let mut l_y : JV := (JR.asD (<- JR.sub (<- JR.mul (JR.toD (<- JR.getField this "height")) (JV.double 0.5)) l_originY))
    JR.setField this "boxOriginX" (JR.asD (<- JR.sub (<- JR.mul (JR.toD (<- JR.getField this "width")) (JV.double 0.5)) ((<- JR.sub (<- JR.mul l_x l_cosine) (<- JR.mul l_y l_sine)))))
    JR.setField this "boxOriginY" (JR.asD (<- JR.sub (<- JR.mul (JR.toD (<- JR.getField this "height")) (JV.double 0.5)) ((<- JR.add (<- JR.mul l_x l_sine) (<- JR.mul l_y l_cosine)))))
    pure JV.null


def m_CenterX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.cond (<- JR.getField this "centerAtOrigin") (do pure (<- JR.call this "X_0" #[])) (do pure (<- JR.sub (<- JR.add (<- JR.call this "X_0" #[]) (<- JR.div (<- JR.getField this "width") (JV.int 2))) (JR.toI ((<- JR.mul (JR.toD (<- JR.getField this "width")) (<- JR.getField this "maskAnchorX"))))))))


def m_CenterY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.cond (<- JR.getField this "centerAtOrigin") (do pure (<- JR.call this "Y_0" #[])) (do pure (<- JR.sub (<- JR.add (<- JR.call this "Y_0" #[]) (<- JR.div (<- JR.getField this "height") (JV.int 2))) (JR.toI ((<- JR.mul (JR.toD (<- JR.getField this "height")) (<- JR.getField this "maskAnchorY"))))))))


def m_X2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.getField this "xP") (<- JR.getField this "width")))


def m_Y2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.getField this "yP") (<- JR.getField this "height")))


def m_PointX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_adjustedAngle : JV := (JR.asI (JR.toI (<- JR.getField this "angleP")))
    repeat
        if !(JR.truth (<- JR.gt l_adjustedAngle (JV.int 359))) then break
        l_adjustedAngle := (JR.castLike l_adjustedAngle (<- JR.sub l_adjustedAngle (JV.int 360)))
        pure ()
    repeat
        if !(JR.truth (<- JR.lt l_adjustedAngle (JV.int 0))) then break
        l_adjustedAngle := (JR.castLike l_adjustedAngle (<- JR.add l_adjustedAngle (JV.int 360)))
        pure ()
    let mut l_x : JV := (JR.asI (<- JR.div (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "noDecimalTrigTable") "cos_1" #[l_adjustedAngle]) ((<- JR.sub (<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.getField this "halfWidth")) ((<- JR.div (<- JR.getField this "halfWidth") (JV.int 2)))))))) (<- JR.getField (<- JR.getField this "noDecimalTrigTable") "SCALE")))
    return (JR.asI (JR.toI ((<- JR.add (<- JR.add (JR.toF (<- JR.getField this "xP")) ((<- JR.mul (JR.toF l_x) (<- JR.getField this "offsetX")))) (<- JR.call (<- JR.getField this "offsetBehavior") "PointX_1" #[(<- JR.getField this "halfWidth")])))))


def m_PointY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_adjustedAngle : JV := (JR.asI (JR.toI (<- JR.getField this "angleP")))
    repeat
        if !(JR.truth (<- JR.gt l_adjustedAngle (JV.int 359))) then break
        l_adjustedAngle := (JR.castLike l_adjustedAngle (<- JR.sub l_adjustedAngle (JV.int 360)))
        pure ()
    repeat
        if !(JR.truth (<- JR.lt l_adjustedAngle (JV.int 0))) then break
        l_adjustedAngle := (JR.castLike l_adjustedAngle (<- JR.add l_adjustedAngle (JV.int 360)))
        pure ()
    if JR.truth (<- JR.gt (<- JR.call l_point "getX_0" #[]) (<- JR.getField this "halfWidth")) then
        let mut l_y : JV := (JR.asI (<- JR.div (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "noDecimalTrigTable") "sin_1" #[l_adjustedAngle]) ((<- JR.sub (<- JR.call l_point "getY_0" #[]) ((<- JR.div (<- JR.getField this "halfHeight") (JV.int 2)))))))) (<- JR.getField (<- JR.getField this "noDecimalTrigTable") "SCALE")))
        return (JR.asI (JR.toI ((<- JR.add (<- JR.add (JR.toF (<- JR.getField this "yP")) ((<- JR.mul (JR.toF l_y) (<- JR.getField this "offsetY")))) (<- JR.call (<- JR.getField this "offsetBehavior") "PointY_1" #[(<- JR.getField this "halfHeight")])))))
    else
        let mut l_y : JV := (JR.asI (<- JR.div (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "noDecimalTrigTable") "sin_1" #[l_adjustedAngle]) (JR.neg ((<- JR.sub (<- JR.call l_point "getY_0" #[]) ((<- JR.div (<- JR.getField this "halfHeight") (JV.int 2))))))))) (<- JR.getField (<- JR.getField this "noDecimalTrigTable") "SCALE")))
        return (JR.asI (JR.toI ((<- JR.add (<- JR.add (JR.toF (<- JR.getField this "yP")) ((<- JR.mul (JR.toF l_y) (<- JR.getField this "offsetY")))) (<- JR.call (<- JR.getField this "offsetBehavior") "PointY_1" #[(<- JR.getField this "halfHeight")])))))
    pure JV.null


def m_setAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asS (JR.arg jargs 0))
    JR.setField this "angleP" (JR.asS l_angle)
    pure JV.null


def m_setAngle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asS (JR.arg jargs 0))
    let mut l_gameLayer : JV := (JR.arg jargs 1)
    JR.setField this "updateSinceSetAngle" (JV.bool false)
    let mut l_adjustedAngle : JV := (JR.asS l_angle)
    repeat
        if !(JR.truth (<- JR.gt (JR.toI l_adjustedAngle) (JV.int 359))) then break
        l_adjustedAngle := (JR.asS (JR.toS (<- JR.sub l_adjustedAngle (JV.int 360))))
        pure ()
    repeat
        if !(JR.truth (<- JR.lt (JR.toI l_adjustedAngle) (JV.int 0))) then break
        l_adjustedAngle := (JR.asS (JR.toS (<- JR.add l_adjustedAngle (JV.int 360))))
        pure ()
    let mut l_change : JV := (JR.asS (JR.toS ((<- JR.sub l_adjustedAngle (<- JR.getField this "angleP")))))
    JR.setField this "angleP" (JR.asS l_adjustedAngle)
    let _ := (<- JR.call l_gameLayer "setRotation_1" #[l_change])
    pure JV.null


def m_Angle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    return (JR.asS (<- JR.getField this "angleP"))


def m_Angle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asS (<- JR.getField this "angleP"))


def m_Variable_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_Variable_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF l_value)


def m_VariableChildCount_1_intArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_VariableChildCount_1_StringArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_ObjectName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getBehavior_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.aget (<- JR.getField this "behaviorArray") l_index)


def m_toShortString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_gdObjectStrings : JV := (<- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    let mut l_positionStrings : JV := (<- JR.callStatic "PositionStrings" "getInstance_0" #[])
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let mut l_stringBuilder : JV := (<- JR.new "StringMaker" #[])
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_gdObjectStrings "GDOBJECT")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON")]) "append_1" #[(<- JR.getField this "name")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_positionStrings "X_LABEL")]) "appendint_1" #[(<- JR.getField this "xP")]) "append_1" #[(<- JR.getField l_positionStrings "Y_LABEL")]) "appendint_1" #[(<- JR.getField this "yP")]) "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")]) "appendint_1" #[(<- JR.getField this "width")]) "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")]) "appendint_1" #[(<- JR.getField this "height")]) "toString_0" #[])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_graphicsStrings : JV := (<- JR.callStatic "GraphicsStrings" "getInstance_0" #[])
    let mut l_positionStrings : JV := (<- JR.callStatic "PositionStrings" "getInstance_0" #[])
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let mut l_gdObjectStrings : JV := (<- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    let mut l_stringBuilder : JV := (<- JR.new "StringMaker" #[])
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_gdObjectStrings "GDOBJECT")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON")]) "append_1" #[(<- JR.getField this "name")]) "appendint_1" #[(<- JR.callInherited this "GDObject" "hashCode_0" #[])]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_positionStrings "X_LABEL")]) "appendint_1" #[(<- JR.getField this "xP")]) "append_1" #[(<- JR.getField l_positionStrings "Y_LABEL")]) "appendint_1" #[(<- JR.getField this "yP")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_positionStrings "Z_LABEL")]) "appendint_1" #[(<- JR.getField this "zOrder")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")]) "appendint_1" #[(<- JR.getField this "width")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")]) "appendint_1" #[(<- JR.getField this "height")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")]) "appendint_1" #[(<- JR.getField this "halfWidth")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")]) "appendint_1" #[(<- JR.getField this "halfHeight")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_graphicsStrings "ANIMATION")]) "appendint_1" #[(<- JR.getField this "animation")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_graphicsStrings "ANGLE")]) "append_1" #[(<- JR.getField l_commonSeps "COLON")]) "appendint_1" #[(JR.toI (<- JR.getField this "angleP"))]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_graphicsStrings "MOVEMENT_ANGLE")]) "append_1" #[(<- JR.getField l_commonSeps "COLON")]) "appendint_1" #[(<- JR.getField this "movement_angle")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_graphicsStrings "ROTATION")]) "append_1" #[(<- JR.getField l_commonSeps "COLON")]) "appendfloat_1" #[(<- JR.getField this "rotationP")]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.getField l_graphicsStrings "OPACITY")]) "append_1" #[(<- JR.getField l_commonSeps "COLON")]) "appendfloat_1" #[(<- JR.getField this "opacity")]) "toString_0" #[])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "type" l_type
    let _ := (<- JR.call this "updateSize_2" #[l_width, l_height])
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    if JR.truth (<- JR.cor (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) then
        JR.setField this "offsetBehavior" (<- JR.callStatic "BaseOffsetBehavior" "getInstance_0" #[])
        pure ()
    else
        JR.setField this "offsetBehavior" (<- JR.callStatic "OffsetBehavior" "getInstance_0" #[])
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDObject",
    javaName := "org.allbinary.game.layout.GDObject",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("noDecimalTrigTable", JV.null), ("initialVariables", JV.null), ("name", JV.null), ("type", JV.null), ("behaviorArray", JV.null), ("isBehaviorEnabledArray", JV.null), ("hasBehaviorArray", JV.null), ("offsetBehavior", JV.null), ("xP", (JV.int 0)), ("yP", (JV.int 0)), ("zOrder", (JV.int 0)), ("placementDepthBase", (JV.int 0)), ("gdLayerName", JV.null), ("sharedFrame", JV.null), ("rotationP", (JV.float 0.0)), ("rotationZP", (JV.float 0.0)), ("angleP", (JV.short 0)), ("movement_angle", (JV.int 0)), ("scaleX", (JV.float 0.0)), ("scaleY", (JV.float 0.0)), ("initScaleX", (JV.float 0.0)), ("initScaleY", (JV.float 0.0)), ("customScale", (JV.float 0.0)), ("maskAnchorX", (JV.double 0.0)), ("maskAnchorY", (JV.double 0.0)), ("animation", (JV.int 0)), ("video", JV.null), ("turrets", JV.null), ("timeScale", (JV.float 0.0)), ("animationMixingDuration", (JV.float 0.0)), ("opacity", (JV.float 0.0)), ("basicColor", JV.null), ("widthAtInitialScale", (JV.int 0)), ("heightAtInitialScale", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("halfWidth", (JV.int 0)), ("halfHeight", (JV.int 0)), ("updateSinceSetAngle", (JV.bool false)), ("forceAngle", (JV.int 0)), ("remainderX", (JV.double 0.0)), ("remainderY", (JV.double 0.0)), ("centeredParts", JV.null), ("animationParts", JV.null), ("orbitSurface", (JV.bool false)), ("boxOriginX", (JV.double 0.0)), ("boxOriginY", (JV.double 0.0)), ("centerAtOrigin", (JV.bool false)), ("offsetX", (JV.float 0.0)), ("offsetY", (JV.float 0.0))],
    statics := #[("NO_SHARED_FRAME", JV.null), ("NO_TURRETS", JV.null), ("NO_PARTS", JV.null), ("NO_ANIMATION_PARTS", JV.null)],
    methods := #[
        ("configureTurret_7", #["String", "double", "double", "double", "double", "double", "boolean"], false, m_configureTurret_7), 
        ("turret_1", #["String"], false, m_turret_1), 
        ("configureClip_5", #["int", "int", "double", "boolean", "double"], false, m_configureClip_5), 
        ("set_4", #["String", "double", "double", "int"], false, m_set_4_String_double_double_int), 
        ("set_4", #["String", "int", "int", "int"], false, m_set_4_String_int_int_int), 
        ("updateScale_2", #["float", "float"], false, m_updateScale_2), 
        ("updateSize_2", #["int", "int"], false, m_updateSize_2), 
        ("hasEffect_1", #["String"], false, m_hasEffect_1), 
        ("usesMultipleDirections_0", #[], false, m_usesMultipleDirections_0), 
        ("Direction_0", #[], false, m_Direction_0), 
        ("Animation_0", #[], false, m_Animation_0), 
        ("directionOrAngle_0", #[], false, m_directionOrAngle_0), 
        ("ForceAngle_0", #[], false, m_ForceAngle_0), 
        ("animationFrameCount_0", #[], false, m_animationFrameCount_0), 
        ("setAnimationByIndex_1", #["int"], false, m_setAnimationByIndex_1), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("Width_1", #["Graphics"], false, m_Width_1), 
        ("Height_1", #["Graphics"], false, m_Height_1), 
        ("addX_1", #["double"], false, m_addX_1), 
        ("setX_1", #["double"], false, m_setX_1_double), 
        ("setX_1", #["int"], false, m_setX_1_int), 
        ("addY_1", #["double"], false, m_addY_1), 
        ("setY_1", #["double"], false, m_setY_1_double), 
        ("setY_1", #["int"], false, m_setY_1_int), 
        ("X_0", #[], false, m_X_0), 
        ("Y_0", #[], false, m_Y_0), 
        ("AngleToObject_1", #["GDObject"], false, m_AngleToObject_1), 
        ("AngleToPosition_2", #["int", "int"], false, m_AngleToPosition_2), 
        ("BoundingBoxLeft_0", #[], false, m_BoundingBoxLeft_0), 
        ("BoundingBoxBottom_0", #[], false, m_BoundingBoxBottom_0), 
        ("BoundingBoxTop_0", #[], false, m_BoundingBoxTop_0), 
        ("XFromAngleAndDistance_2", #["double", "double"], false, m_XFromAngleAndDistance_2), 
        ("YFromAngleAndDistance_2", #["double", "double"], false, m_YFromAngleAndDistance_2), 
        ("BoundingBoxCenterX_0", #[], false, m_BoundingBoxCenterX_0), 
        ("BoundingBoxCenterY_0", #[], false, m_BoundingBoxCenterY_0), 
        ("BoundingBoxRight_0", #[], false, m_BoundingBoxRight_0), 
        ("ScaleX_0", #[], false, m_ScaleX_0), 
        ("ScaleY_0", #[], false, m_ScaleY_0), 
        ("collisionParts_0", #[], false, m_collisionParts_0), 
        ("intersectsCenteredParts_1", #["GDObject"], false, m_intersectsCenteredParts_1), 
        ("rotateAboutOrigin_2", #["double", "double"], false, m_rotateAboutOrigin_2), 
        ("CenterX_0", #[], false, m_CenterX_0), 
        ("CenterY_0", #[], false, m_CenterY_0), 
        ("X2_0", #[], false, m_X2_0), 
        ("Y2_0", #[], false, m_Y2_0), 
        ("PointX_1", #["GPoint"], false, m_PointX_1), 
        ("PointY_1", #["GPoint"], false, m_PointY_1), 
        ("setAngle_1", #["short"], false, m_setAngle_1), 
        ("setAngle_2", #["short", "GDGameLayer"], false, m_setAngle_2), 
        ("Angle_1", #["GDGameLayer"], false, m_Angle_1), 
        ("Angle_0", #[], false, m_Angle_0), 
        ("Variable_1", #["int"], false, m_Variable_1_int), 
        ("Variable_1", #["float"], false, m_Variable_1_float), 
        ("VariableChildCount_1", #["intArr"], false, m_VariableChildCount_1_intArr), 
        ("VariableChildCount_1", #["StringArr"], false, m_VariableChildCount_1_StringArr), 
        ("ObjectName_0", #[], false, m_ObjectName_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getBehavior_1", #["int"], false, m_getBehavior_1), 
        ("toShortString_0", #[], false, m_toShortString_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["int", "int", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDObject


