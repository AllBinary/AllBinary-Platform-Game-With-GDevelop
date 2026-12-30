-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDHedgehogMotion

def jfields (this : JV) : JM JV := do
    JR.setField this "bodies" (<- JR.new "IdentityHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_body_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "bodies") "put_2" #[l_layer, (<- JR.new "GDHedgehogMotion_Body" #[l_layer])])
        pure ()
    return (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "bodies") "clear_0" #[])
    pure JV.null


def m_control_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_control : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "Left") "equals_1" #[l_control]) then
        JR.setField l_body "left" (JV.bool true)
        pure ()
    else
        if JR.truth (<- JR.call (JV.str "Right") "equals_1" #[l_control]) then
            JR.setField l_body "right" (JV.bool true)
            pure ()
        else
            if JR.truth (<- JR.call (JV.str "Jump") "equals_1" #[l_control]) then
                JR.setField l_body "jump" (JV.bool true)
                pure ()
    pure JV.null


def m_approach_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    let mut l_target : JV := (JR.asD (JR.arg jargs 1))
    let mut l_change : JV := (JR.asD (JR.arg jargs 2))
    return (JR.asD (<- JR.cond (<- JR.lt l_value l_target) (do pure (<- JR.callStatic "Math" "min_2" #[l_target, (<- JR.add l_value l_change)])) (do pure (<- JR.callStatic "Math" "max_2" #[l_target, (<- JR.sub l_value l_change)]))))


def m_step_17 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_profile : JV := (JR.arg jargs 2)
    let mut l_milliseconds : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_name : JV := (JR.arg jargs 4)
    let mut l_controls : JV := (JR.arg jargs 5)
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 6))
    let mut l_jump : JV := (JR.asD (JR.arg jargs 7))
    let mut l_maxSpeed : JV := (JR.asD (JR.arg jargs 8))
    let mut l_fallLimit : JV := (JR.asD (JR.arg jargs 9))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 10))
    let mut l_airAcceleration : JV := (JR.asD (JR.arg jargs 11))
    let mut l_friction : JV := (JR.asD (JR.arg jargs 12))
    let mut l_braking : JV := (JR.asD (JR.arg jargs 13))
    let mut l_jumpReducer : JV := (JR.asD (JR.arg jargs 14))
    let mut l_originToFoot : JV := (JR.asD (JR.arg jargs 15))
    let mut l_sensor : JV := (JR.asD (JR.arg jargs 16))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    let mut l_foot : JV := (JR.asD (JR.toD (<- JR.getField l_anyType "height")))
    if JR.truth l_controls then
        JR.setField l_body "left" (JR.castLike (<- JR.getField l_body "left") (<- JR.bor (<- JR.getField l_body "left") (<- JR.call l_state "held_1" #[(JV.str "Left")])))
        JR.setField l_body "right" (JR.castLike (<- JR.getField l_body "right") (<- JR.bor (<- JR.getField l_body "right") (<- JR.call l_state "held_1" #[(JV.str "Right")])))
        JR.setField l_body "jump" (JR.castLike (<- JR.getField l_body "jump") (<- JR.bor (<- JR.getField l_body "jump") (<- JR.call l_state "held_1" #[(JV.str "Space")])))
        pure ()
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_body "x")]) (<- JR.call l_layer "getXP_0" #[])) (do pure (<- JR.ne (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_body "y")]) (<- JR.call l_layer "getYP_0" #[])))) then
        JR.setField l_body "x" (<- JR.call l_layer "getXP_0" #[])
        JR.setField l_body "y" (<- JR.call l_layer "getYP_0" #[])
        JR.setField l_body "grounded" (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.getField l_body "placed")) then
        JR.setField l_body "y" (JR.castLike (<- JR.getField l_body "y") (<- JR.sub (<- JR.getField l_body "y") (<- JR.sub l_foot l_originToFoot)))
        JR.setField l_body "placed" (JV.bool true)
        pure ()
    let mut l_direction : JV := (JR.asI (<- JR.sub ((<- JR.cond (<- JR.getField l_body "right") (do pure (JV.int 1)) (do pure (JV.int 0)))) ((<- JR.cond (<- JR.getField l_body "left") (do pure (JV.int 1)) (do pure (JV.int 0))))))
    if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.getField l_body "jump")) (do pure (<- JR.getField l_body "previousJump"))) (do pure (<- JR.lt (<- JR.getField l_body "vy") (<- JR.mul (JR.neg l_jump) l_jumpReducer)))) then
        JR.setField l_body "vy" (<- JR.mul (JR.neg l_jump) l_jumpReducer)
        pure ()
    let mut l_steps : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_milliseconds]) (JV.double 8.0))]))]))
    let mut l_dt : JV := (JR.asD (<- JR.div (<- JR.mul (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_milliseconds]) (JV.double 0.001)) l_steps))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_steps)) then break
            let mut l_bottom : JV := (JR.asD (<- JR.add (<- JR.getField l_body "y") l_foot))
            let mut l_rate : JV := (JR.asD (<- JR.cond (<- JR.getField l_body "grounded") (do pure ((<- JR.cond (<- JR.eq l_direction (JV.int 0)) (do pure l_friction) (do pure ((<- JR.cond (<- JR.lt (<- JR.mul (<- JR.getField l_body "vx") l_direction) (JV.int 0)) (do pure l_braking) (do pure l_acceleration))))))) (do pure l_airAcceleration)))
            if JR.truth (<- JR.cor (<- JR.ne l_direction (JV.int 0)) (do pure (<- JR.getField l_body "grounded"))) then
                JR.setField l_body "vx" (<- JR.callStatic "GDHedgehogMotion" "approach_3" #[(<- JR.getField l_body "vx"), (<- JR.mul (JR.toD l_direction) l_maxSpeed), (<- JR.mul l_rate l_dt)])
                pure ()
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField l_body "grounded") (do pure (<- JR.getField l_body "jump"))) (do pure (JR.not (<- JR.getField l_body "previousJump")))) then
                JR.setField l_body "vy" (JR.neg l_jump)
                JR.setField l_body "grounded" (JV.bool false)
                pure ()
            let mut l_dx : JV := (JR.asD (<- JR.mul (<- JR.getField l_body "vx") l_dt))
            JR.setField l_body "x" (JR.castLike (<- JR.getField l_body "x") (<- JR.add (<- JR.getField l_body "x") l_dx))
            JR.setField l_body "vy" (<- JR.callStatic "Math" "min_2" #[l_fallLimit, (<- JR.add (<- JR.getField l_body "vy") (<- JR.mul l_gravity l_dt))])
            let mut l_dy : JV := (JR.asD (<- JR.mul (<- JR.getField l_body "vy") l_dt))
            let mut l_snap : JV := (JR.asD (<- JR.cond (<- JR.getField l_body "grounded") (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 3), (<- JR.add (<- JR.callStatic "Math" "abs_1" #[l_dx]) (JV.int 1))])) (do pure (JV.int 1))))
            let mut l_surface : JV := (JR.asD (<- JR.call l_profile "support_4" #[(<- JR.add (<- JR.getField l_body "x") l_sensor), l_bottom, l_snap, (<- JR.callStatic "Math" "max_2" #[l_snap, l_dy])]))
            if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField l_body "vy") (JV.int 0)) (do pure (<- JR.callStatic "Double" "isFinite_1" #[l_surface]))) then
                JR.setField l_body "y" (<- JR.sub l_surface l_foot)
                JR.setField l_body "vy" (JV.int 0)
                JR.setField l_body "grounded" (JV.bool true)
                pure ()
            else
                JR.setField l_body "grounded" (JV.bool false)
                JR.setField l_body "y" (JR.castLike (<- JR.getField l_body "y") (<- JR.add (<- JR.getField l_body "y") l_dy))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call l_anyType "setX_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_body "x")]))])
    let _ := (<- JR.call l_anyType "setY_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_body "y")]))])
    let _ := (<- JR.call l_layer "updatePosition_0" #[])
    let mut l_prefix : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") l_name) (JV.str "."))
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "GroundSpeed")), (<- JR.getField l_body "vx")])
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "SpeedX")), (<- JR.getField l_body "vx")])
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "SpeedY")), (<- JR.getField l_body "vy")])
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "IsOnFloor")), (<- JR.getField l_body "grounded")])
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "IsJumping")), (<- JR.cand (JR.not (<- JR.getField l_body "grounded")) (do pure (<- JR.lt (<- JR.getField l_body "vy") (JV.int 0))))])
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "IsLeftKeyPressed")), (<- JR.getField l_body "left")])
    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[l_anyType, (<- JR.concat l_prefix (JV.str "IsRightKeyPressed")), (<- JR.getField l_body "right")])
    JR.setField l_body "previousJump" (<- JR.getField l_body "jump")
    JR.setField l_body "left" (JV.bool false)
    JR.setField l_body "right" (JV.bool false)
    JR.setField l_body "jump" (JV.bool false)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDHedgehogMotion",
    javaName := "org.allbinary.game.canvas.GDHedgehogMotion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("bodies", JV.null)],
    statics := #[],
    methods := #[
        ("body_1", #["GDGameLayer"], false, m_body_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("control_2", #["GDGameLayer", "String"], false, m_control_2), 
        ("approach_3", #["double", "double", "double"], true, m_approach_3), 
        ("step_17", #["GDGameLayer", "GDInstructionState", "Profile", "long", "String", "boolean", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double"], false, m_step_17), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDHedgehogMotion


namespace jclass_GDHedgehogMotion_Body

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "x" (JR.asD (<- JR.call l_layer "getXP_0" #[]))
    JR.setField this "y" (JR.asD (<- JR.call l_layer "getYP_0" #[]))
    pure this

initialize JR.registerClass {
    name := "GDHedgehogMotion_Body",
    javaName := "org.allbinary.game.canvas.GDHedgehogMotion$Body",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("vx", (JV.double 0.0)), ("vy", (JV.double 0.0)), ("grounded", (JV.bool false)), ("placed", (JV.bool false)), ("left", (JV.bool false)), ("right", (JV.bool false)), ("jump", (JV.bool false)), ("previousJump", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_1", #["GDGameLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDHedgehogMotion_Body


namespace jclass_GDHedgehogMotion_Profile

def jfields (this : JV) : JM JV := do
    JR.setField this "edges" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_support_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_bottom : JV := (JR.asD (JR.arg jargs 1))
    let mut l_above : JV := (JR.asD (JR.arg jargs 2))
    let mut l_below : JV := (JR.asD (JR.arg jargs 3))
    let mut l_nearest : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor1 := true
        repeat
            if !jfor1 then
                l_i := (JR.inc l_i)
                pure ()
            jfor1 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "edges") "size_0" #[]))) then break
            let mut l_edge : JV := (<- JR.call (<- JR.getField this "edges") "get_1" #[l_i])
            if JR.truth (<- JR.cor (<- JR.lt l_x (JR.toD (<- JR.aget l_edge (JV.int 0)))) (do pure (<- JR.ge l_x (JR.toD (<- JR.aget l_edge (JV.int 2)))))) then
                continue
            let mut l_y : JV := (JR.asD (<- JR.add (JR.toD (<- JR.aget l_edge (JV.int 1))) (<- JR.div (<- JR.mul ((<- JR.sub l_x (JR.toD (<- JR.aget l_edge (JV.int 0))))) (JR.toD ((<- JR.sub (<- JR.aget l_edge (JV.int 3)) (<- JR.aget l_edge (JV.int 1)))))) (JR.toD ((<- JR.sub (<- JR.aget l_edge (JV.int 2)) (<- JR.aget l_edge (JV.int 0))))))))
            if JR.truth (<- JR.cand (<- JR.le (<- JR.sub l_bottom l_above) l_y) (do pure (<- JR.le l_y (<- JR.add l_bottom l_below)))) then
                l_nearest := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_nearest, l_y]))
                pure ()
            pure ()
        pure ()
    return (JR.asD l_nearest)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_encoded : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.lt l_index (<- JR.call l_encoded "length_0" #[]))) then break
        let mut l_edge : JV := (<- JR.newArray "I" 1 #[(JV.int 4)])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen l_edge))) then break
                let mut l_end : JV := (JR.asI (<- JR.call l_encoded "indexOf_2" #[(JV.char 44), l_index]))
                JR.aset l_edge l_i (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_encoded "substring_2" #[l_index, l_end])]))
                l_index := (JR.asI (<- JR.add l_end (JV.int 1)))
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "edges") "add_1" #[l_edge])
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDHedgehogMotion_Profile",
    javaName := "org.allbinary.game.canvas.GDHedgehogMotion$Profile",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("edges", JV.null)],
    statics := #[],
    methods := #[
        ("support_4", #["double", "double", "double", "double"], false, m_support_4), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDHedgehogMotion_Profile


