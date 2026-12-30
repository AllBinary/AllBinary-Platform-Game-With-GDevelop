-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDEventForces

def jfields (this : JV) : JM JV := do
    JR.setField this "motions" (<- JR.new "WeakHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setVelocity_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_motion : JV := (<- JR.new "GDEventForces_Motion" #[])
    JR.setField l_motion "vx" l_x
    JR.setField l_motion "vy" l_y
    let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[(<- JR.getField l_layer "gdObject"), l_motion])
    pure JV.null


def m_add_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 1))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.new "GDEventForces_Motion" #[])])
        pure ()
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    JR.setField l_motion "vx" (JR.castLike (<- JR.getField l_motion "vx") (<- JR.add (<- JR.getField l_motion "vx") (<- JR.mul (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])]) l_speed)))
    JR.setField l_motion "vy" (JR.castLike (<- JR.getField l_motion "vy") (<- JR.add (<- JR.getField l_motion "vy") (<- JR.mul (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])]) l_speed)))
    pure JV.null


def m_speed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        return (JR.asD (JV.double 0.0))
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    return (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.getField l_motion "vx"), (<- JR.getField l_motion "vy")]))


def m_angle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "ForceAngle_0" #[])))
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    return (JR.asD (<- JR.rem ((<- JR.add (JV.double 360.0) (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_motion "vy"), (<- JR.getField l_motion "vx")])]))) (JV.double 360.0)))


def m_reflectNormal_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_nx : JV := (JR.asD (JR.arg jargs 1))
    let mut l_ny : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        return JV.null
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    let mut l_dot : JV := (JR.asD (<- JR.add (<- JR.mul (<- JR.getField l_motion "vx") l_nx) (<- JR.mul (<- JR.getField l_motion "vy") l_ny)))
    if JR.truth (<- JR.ge l_dot (JV.double 0.0)) then
        return JV.null
    JR.setField l_motion "vx" (JR.castLike (<- JR.getField l_motion "vx") (<- JR.sub (<- JR.getField l_motion "vx") (<- JR.mul (<- JR.mul (JV.double 2.0) l_dot) l_nx)))
    JR.setField l_motion "vy" (JR.castLike (<- JR.getField l_motion "vy") (<- JR.sub (<- JR.getField l_motion "vy") (<- JR.mul (<- JR.mul (JV.double 2.0) l_dot) l_ny)))
    JR.setField l_motion "xFraction" (JV.int 0)
    JR.setField l_motion "yFraction" (JV.int 0)
    pure JV.null


def m_reflect_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_sign : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        return JV.null
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    if JR.truth l_horizontal then
        JR.setField l_motion "vx" (<- JR.mul l_sign (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_motion "vx")]))
        JR.setField l_motion "xFraction" (JV.int 0)
        pure ()
    else
        JR.setField l_motion "vy" (<- JR.mul l_sign (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_motion "vy")]))
        JR.setField l_motion "yFraction" (JV.int 0)
        pure ()
    pure JV.null


def m_stop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "motions") "remove_1" #[(<- JR.getField l_layer "gdObject")])
    let _ := (<- JR.call l_layer "StopForce_0" #[])
    pure JV.null


def m_impulse_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 1))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 2))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    if JR.truth (<- JR.cor (<- JR.le l_elapsed (JV.long 0)) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) then
        return JV.null
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.new "GDEventForces_Motion" #[])])
        pure ()
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    let mut l_distance : JV := (JR.asD (<- JR.div (<- JR.mul l_speed (JR.toD l_elapsed)) (JV.double 1000.0)))
    let _ := (<- JR.call this "advance_5" #[l_layer, l_motion, (<- JR.mul (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])]) l_distance), (<- JR.mul (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])]) l_distance), l_elapsed])
    pure JV.null


def m_component_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 2))
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    if JR.truth (<- JR.eq l_motion JV.null) then
        return (JR.asD (JV.double 0.0))
    let mut l_base : JV := (JR.asD (<- JR.cond l_horizontal (do pure (<- JR.getField l_motion "vx")) (do pure (<- JR.getField l_motion "vy"))))
    if JR.truth (<- JR.ne (<- JR.getField l_motion "impulseFrame") l_frame) then
        return (JR.asD l_base)
    return (JR.asD (<- JR.add l_base ((<- JR.cond l_horizontal (do pure (<- JR.getField l_motion "frameX")) (do pure (<- JR.getField l_motion "frameY"))))))


def m_impulseXY_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_vx : JV := (JR.asD (JR.arg jargs 1))
    let mut l_vy : JV := (JR.asD (JR.arg jargs 2))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    let _ := (<- JR.call this "moveBy_4" #[l_layer, (<- JR.div (<- JR.mul l_vx (JR.toD l_elapsed)) (JV.double 1000.0)), (<- JR.div (<- JR.mul l_vy (JR.toD l_elapsed)) (JV.double 1000.0)), l_elapsed])
    pure JV.null


def m_impulseXY_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_vx : JV := (JR.asD (JR.arg jargs 1))
    let mut l_vy : JV := (JR.asD (JR.arg jargs 2))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 4))
    let _ := (<- JR.call this "impulseXY_4" #[l_layer, l_vx, l_vy, l_elapsed])
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    if JR.truth (<- JR.ne (<- JR.getField l_motion "impulseFrame") l_frame) then
        JR.setField l_motion "frameX" (JV.int 0)
        JR.setField l_motion "frameY" (JV.int 0)
        JR.setField l_motion "impulseFrame" l_frame
        pure ()
    JR.setField l_motion "frameX" (JR.castLike (<- JR.getField l_motion "frameX") (<- JR.add (<- JR.getField l_motion "frameX") l_vx))
    JR.setField l_motion "frameY" (JR.castLike (<- JR.getField l_motion "frameY") (<- JR.add (<- JR.getField l_motion "frameY") l_vy))
    pure JV.null


def m_moveBy_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asD (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asD (JR.arg jargs 2))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.new "GDEventForces_Motion" #[])])
        pure ()
    let _ := (<- JR.call this "advance_5" #[l_layer, (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")]), l_dx, l_dy, l_elapsed])
    pure JV.null


def m_rotate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.new "GDEventForces_Motion" #[])])
        pure ()
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
    JR.setField l_motion "angleFraction" (JR.castLike (<- JR.getField l_motion "angleFraction") (<- JR.add (<- JR.getField l_motion "angleFraction") l_degrees))
    let mut l_turn : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_motion "angleFraction")])))
    JR.setField l_motion "angleFraction" (JR.castLike (<- JR.getField l_motion "angleFraction") (<- JR.sub (<- JR.getField l_motion "angleFraction") l_turn))
    if JR.truth (<- JR.ne l_turn (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS ((<- JR.add (JR.toI (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])) l_turn))), l_layer])
        pure ()
    pure JV.null


def m_advance_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_motion : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 4))
    JR.setField l_motion "xFraction" (JR.castLike (<- JR.getField l_motion "xFraction") (<- JR.add (<- JR.getField l_motion "xFraction") l_x))
    JR.setField l_motion "yFraction" (JR.castLike (<- JR.getField l_motion "yFraction") (<- JR.add (<- JR.getField l_motion "yFraction") l_y))
    let mut l_dx : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_motion "xFraction")])))
    let mut l_dy : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_motion "yFraction")])))
    JR.setField l_motion "xFraction" (JR.castLike (<- JR.getField l_motion "xFraction") (<- JR.sub (<- JR.getField l_motion "xFraction") l_dx))
    JR.setField l_motion "yFraction" (JR.castLike (<- JR.getField l_motion "yFraction") (<- JR.sub (<- JR.getField l_motion "yFraction") l_dy))
    let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.add (<- JR.call l_layer "getXP_0" #[]) l_dx), (<- JR.add (<- JR.call l_layer "getYP_0" #[]) l_dy), (<- JR.call l_layer "getZP_0" #[])])
    let _ := (<- JR.call l_layer "updateGDObject_1" #[l_elapsed])
    pure JV.null


def m_step_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 1))
    if JR.truth (<- JR.le l_elapsed (JV.long 0)) then
        return JV.null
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
            if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) then
                continue
            let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[(<- JR.getField l_layer "gdObject")])
            let _ := (<- JR.call this "advance_5" #[l_layer, l_motion, (<- JR.div (<- JR.mul (<- JR.getField l_motion "vx") l_elapsed) (JV.double 1000.0)), (<- JR.div (<- JR.mul (<- JR.getField l_motion "vy") l_elapsed) (JV.double 1000.0)), l_elapsed])
            pure ()
        pure ()
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "motions") "clear_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDEventForces",
    javaName := "org.allbinary.game.canvas.GDEventForces",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("motions", JV.null)],
    statics := #[],
    methods := #[
        ("setVelocity_3", #["GDGameLayer", "double", "double"], false, m_setVelocity_3), 
        ("add_3", #["GDGameLayer", "double", "double"], false, m_add_3), 
        ("speed_1", #["GDGameLayer"], false, m_speed_1), 
        ("angle_1", #["GDGameLayer"], false, m_angle_1), 
        ("reflectNormal_3", #["GDGameLayer", "double", "double"], false, m_reflectNormal_3), 
        ("reflect_3", #["GDGameLayer", "boolean", "int"], false, m_reflect_3), 
        ("stop_1", #["GDGameLayer"], false, m_stop_1), 
        ("impulse_4", #["GDGameLayer", "double", "double", "long"], false, m_impulse_4), 
        ("component_3", #["GDGameLayer", "boolean", "long"], false, m_component_3), 
        ("impulseXY_4", #["GDGameLayer", "double", "double", "long"], false, m_impulseXY_4), 
        ("impulseXY_5", #["GDGameLayer", "double", "double", "long", "long"], false, m_impulseXY_5), 
        ("moveBy_4", #["GDGameLayer", "double", "double", "long"], false, m_moveBy_4), 
        ("rotate_2", #["GDGameLayer", "double"], false, m_rotate_2), 
        ("advance_5", #["GDGameLayer", "Motion", "double", "double", "long"], false, m_advance_5), 
        ("step_2", #["BasicArrayList", "long"], false, m_step_2), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDEventForces


namespace jclass_GDEventForces_Motion

def jfields (this : JV) : JM JV := do
    JR.setField this "impulseFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDEventForces_Motion",
    javaName := "org.allbinary.game.canvas.GDEventForces$Motion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("vx", (JV.double 0.0)), ("vy", (JV.double 0.0)), ("xFraction", (JV.double 0.0)), ("yFraction", (JV.double 0.0)), ("angleFraction", (JV.double 0.0)), ("impulseFrame", (JV.long 0)), ("frameX", (JV.double 0.0)), ("frameY", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDEventForces_Motion


