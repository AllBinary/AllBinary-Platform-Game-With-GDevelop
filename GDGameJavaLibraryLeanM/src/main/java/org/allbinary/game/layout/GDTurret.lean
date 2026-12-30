-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTurret

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_degrees_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.sub l_value (<- JR.mul (JV.double 360.0) (<- JR.callStatic "Math" "floor_1" #[(<- JR.div l_value (JV.double 360.0))]))))


def m_limit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.eq (<- JR.getField this "minimum") (<- JR.getField this "maximum")) then
        return (JR.asD (<- JR.callStatic "GDTurret" "degrees_1" #[l_value]))
    if JR.truth (<- JR.lt (<- JR.getField this "minimum") (<- JR.getField this "maximum")) then
        return (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "minimum"), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "maximum"), l_value])]))
    return (JR.asD l_value)


def m_target_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_direction : JV := (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub l_y (JR.toD (<- JR.call l_anyType "Y_0" #[]))), (<- JR.sub l_x (JR.toD (<- JR.call l_anyType "X_0" #[])))])]))
    return (JR.asD (<- JR.add (<- JR.getField this "origin") (<- JR.callStatic "GDTurret" "degrees_1" #[(<- JR.sub l_direction (<- JR.getField this "origin"))])))


def m_angle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "angle"))


def m_moving_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "moved")


def m_moveClockwise_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "clockwise" (JV.bool true)
    pure JV.null


def m_moveCounterClockwise_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "counterClockwise" (JV.bool true)
    pure JV.null


def m_moveToward_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_margin : JV := (JR.asD (JR.arg jargs 3))
    let mut l_target : JV := (JR.asD (<- JR.call this "target_3" #[l_anyType, l_x, l_y]))
    if JR.truth (<- JR.lt (<- JR.getField this "minimum") (<- JR.getField this "maximum")) then
        if JR.truth (<- JR.gt (<- JR.getField this "angle") (<- JR.add l_target l_margin)) then
            let _ := (<- JR.call this "moveCounterClockwise_0" #[])
            pure ()
        if JR.truth (<- JR.lt (<- JR.getField this "angle") (<- JR.sub l_target l_margin)) then
            let _ := (<- JR.call this "moveClockwise_0" #[])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.getField this "minimum") (<- JR.getField this "maximum")) then
            if JR.truth (<- JR.lt (<- JR.callStatic "GDTurret" "degrees_1" #[(<- JR.sub (<- JR.add (JV.double 180.0) l_target) (<- JR.getField this "angle"))]) (<- JR.sub (JV.double 180.0) l_margin)) then
                let _ := (<- JR.call this "moveCounterClockwise_0" #[])
                pure ()
            if JR.truth (<- JR.lt (<- JR.callStatic "GDTurret" "degrees_1" #[(<- JR.sub (<- JR.add (JV.double 180.0) (<- JR.getField this "angle")) l_target)]) (<- JR.sub (JV.double 180.0) l_margin)) then
                let _ := (<- JR.call this "moveClockwise_0" #[])
                pure ()
            pure ()
    pure JV.null


def m_aimToward_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let _ := (<- JR.call this "aim_2" #[l_layer, (<- JR.call this "target_3" #[(<- JR.getField l_layer "gdObject"), l_x, l_y])])
    pure JV.null


def m_aim_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "angle" (JR.asD (<- JR.call this "limit_1" #[l_value]))
    if JR.truth (<- JR.getField this "rotate") then
        let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS (<- JR.getField this "angle")), l_layer])
        pure ()
    pure JV.null


def m_step_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_elapsedMillis : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_seconds : JV := (JR.asD (<- JR.div (JR.toD l_elapsedMillis) (JV.double 1000.0)))
    if JR.truth (<- JR.eq (<- JR.getField this "clockwise") (<- JR.getField this "counterClockwise")) then
        if JR.truth (<- JR.gt (<- JR.getField this "speed") (JV.double 0.0)) then
            JR.setField this "speed" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField this "speed") (<- JR.mul (<- JR.getField this "deceleration") l_seconds))]))
            pure ()
        else
            if JR.truth (<- JR.lt (<- JR.getField this "speed") (JV.double 0.0)) then
                JR.setField this "speed" (JR.asD (<- JR.callStatic "Math" "min_2" #[(JV.int 0), (<- JR.add (<- JR.getField this "speed") (<- JR.mul (<- JR.getField this "deceleration") l_seconds))]))
                pure ()
        pure ()
    else
        JR.setField this "speed" (JR.castLike (<- JR.getField this "speed") (<- JR.add (<- JR.getField this "speed") (<- JR.mul ((<- JR.cond (<- JR.getField this "clockwise") (do pure (<- JR.getField this "acceleration")) (do pure (JR.neg (<- JR.getField this "acceleration"))))) l_seconds)))
        JR.setField this "speed" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JR.neg (<- JR.getField this "speedMax")), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "speedMax"), (<- JR.getField this "speed")])]))
        pure ()
    let _ := (<- JR.call this "aim_2" #[l_layer, (<- JR.add (<- JR.getField this "angle") (<- JR.mul (<- JR.getField this "speed") l_seconds))])
    JR.setField this "moved" (<- JR.ne (<- JR.getField this "speed") (JV.double 0.0))
    JR.setField this "clockwise" (JV.bool false)
    JR.setField this "counterClockwise" (JV.bool false)
    pure JV.null


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_minimum : JV := (JR.asD (JR.arg jargs 1))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 2))
    let mut l_speedMax : JV := (JR.asD (JR.arg jargs 3))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 4))
    let mut l_deceleration : JV := (JR.asD (JR.arg jargs 5))
    let mut l_rotate : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "minimum" (JR.asD l_minimum)
    JR.setField this "maximum" (JR.asD l_maximum)
    JR.setField this "speedMax" (JR.asD l_speedMax)
    JR.setField this "acceleration" (JR.asD l_acceleration)
    JR.setField this "deceleration" (JR.asD l_deceleration)
    JR.setField this "rotate" l_rotate
    JR.setField this "angle" (JR.asD (<- JR.call this "limit_1" #[(<- JR.div ((<- JR.add l_minimum l_maximum)) (JV.double 2.0))]))
    JR.setField this "origin" (JR.asD (<- JR.sub (<- JR.div ((<- JR.add l_minimum l_maximum)) (JV.double 2.0)) (JV.double 180.0)))
    pure this

initialize JR.registerClass {
    name := "GDTurret",
    javaName := "org.allbinary.game.layout.GDTurret",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("minimum", (JV.double 0.0)), ("maximum", (JV.double 0.0)), ("speedMax", (JV.double 0.0)), ("acceleration", (JV.double 0.0)), ("deceleration", (JV.double 0.0)), ("rotate", (JV.bool false)), ("origin", (JV.double 0.0)), ("angle", (JV.double 0.0)), ("speed", (JV.double 0.0)), ("clockwise", (JV.bool false)), ("counterClockwise", (JV.bool false)), ("moved", (JV.bool false))],
    statics := #[],
    methods := #[
        ("degrees_1", #["double"], true, m_degrees_1), 
        ("limit_1", #["double"], false, m_limit_1), 
        ("target_3", #["GDObject", "double", "double"], false, m_target_3), 
        ("angle_0", #[], false, m_angle_0), 
        ("moving_0", #[], false, m_moving_0), 
        ("moveClockwise_0", #[], false, m_moveClockwise_0), 
        ("moveCounterClockwise_0", #[], false, m_moveCounterClockwise_0), 
        ("moveToward_4", #["GDObject", "double", "double", "double"], false, m_moveToward_4), 
        ("aimToward_3", #["GDGameLayer", "double", "double"], false, m_aimToward_3), 
        ("aim_2", #["GDGameLayer", "double"], false, m_aim_2), 
        ("step_2", #["GDGameLayer", "long"], false, m_step_2), 
        ("jinit_7", #["String", "double", "double", "double", "double", "double", "boolean"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTurret


