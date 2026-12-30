-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDJointConnector

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_configure_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_distance : JV := (JR.asD (JR.arg jargs 0))
    let mut l_frequency : JV := (JR.asD (JR.arg jargs 1))
    let mut l_damping : JV := (JR.asD (JR.arg jargs 2))
    let mut l_breakingForce : JV := (JR.asD (JR.arg jargs 3))
    let mut l_motor : JV := (JR.arg jargs 4)
    let mut l_speed : JV := (JR.asD (JR.arg jargs 5))
    let mut l_torque : JV := (JR.asD (JR.arg jargs 6))
    let mut l_limits : JV := (JR.arg jargs 7)
    let mut l_lower : JV := (JR.asD (JR.arg jargs 8))
    let mut l_upper : JV := (JR.asD (JR.arg jargs 9))
    JR.setField this "distance" (JR.asD l_distance)
    JR.setField this "frequency" (JR.asD l_frequency)
    JR.setField this "damping" (JR.asD l_damping)
    JR.setField this "breakingForce" (JR.asD l_breakingForce)
    JR.setField this "motor" l_motor
    JR.setField this "speed" (JR.asD l_speed)
    JR.setField this "torque" (JR.asD l_torque)
    JR.setField this "limits" l_limits
    JR.setField this "lower" (JR.asD l_lower)
    JR.setField this "upper" (JR.asD l_upper)
    pure JV.null


def m_contains_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_area : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_area "Angle_0" #[])]))
    let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_angle]))
    let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_angle]))
    let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call l_point "CenterX_0" #[]) (<- JR.call l_area "CenterX_0" #[]))))
    let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call l_point "CenterY_0" #[]) (<- JR.call l_area "CenterY_0" #[]))))
    return (<- JR.cand (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.add (<- JR.mul l_dx l_cos) (<- JR.mul l_dy l_sin))]) (<- JR.mul (JR.toD (<- JR.getField l_area "width")) (JV.double 0.5))) (do pure (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.mul l_dy l_cos) (<- JR.mul l_dx l_sin))]) (<- JR.mul (JR.toD (<- JR.getField l_area "height")) (JV.double 0.5)))))


def m_number_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (<- JR.callStatic "Double" "toString_1" #[l_value])


def m_create_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_operation : JV := (JR.arg jargs 1)
    let mut l_marker : JV := (JR.arg jargs 2)
    let mut l_first : JV := (JR.arg jargs 3)
    let mut l_second : JV := (JR.arg jargs 4)
    let mut l_commonAnchor : JV := (JR.arg jargs 5)
    let mut l_a : JV := (<- JR.cond l_commonAnchor (do pure (<- JR.getField l_marker "gdObject")) (do pure (<- JR.getField l_first "gdObject")))
    let mut l_b : JV := (<- JR.cond l_commonAnchor (do pure (<- JR.getField l_marker "gdObject")) (do pure (<- JR.getField l_second "gdObject")))
    let mut l_x1 : JV := (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_a "CenterX_0" #[])])
    let mut l_y1 : JV := (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_a "CenterY_0" #[])])
    let mut l_x2 : JV := (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_b "CenterX_0" #[])])
    let mut l_y2 : JV := (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_b "CenterY_0" #[])])
    let mut l_angle : JV := (<- JR.callStatic "Integer" "toString_1" #[(<- JR.sub (<- JR.call (<- JR.getField l_second "gdObject") "Angle_0" #[]) (<- JR.call (<- JR.getField l_first "gdObject") "Angle_0" #[]))])
    let mut l_args : JV := JV.null
    let mut l_type : JV := JV.null
    let jsw0 : JV := l_operation
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "CreateRevoluteJoints")] then
            jfall0 := true
            l_type := (JV.str "Physics2::AddRevoluteJointBetweenTwoBodies")
            l_args := (<- JR.arrayOf "L" #[(JV.str ""), (JV.str ""), l_x1, l_y1, (JV.str ""), l_x2, l_y2, (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.getField this "limits")]), l_angle, (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "lower")]), (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "upper")]), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.getField this "motor")]), (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "speed")]), (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "torque")]), (JV.str "no"), (JV.str "")])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "CreateWeldJoints")] then
            jfall0 := true
            l_type := (JV.str "Physics2::AddWeldJoint")
            l_args := (<- JR.arrayOf "L" #[(JV.str ""), (JV.str ""), l_x1, l_y1, (JV.str ""), l_x2, l_y2, l_angle, (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getStatic "GDJointConnector" "WELD_FREQUENCY")]), (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getStatic "GDJointConnector" "WELD_DAMPING")]), (JV.str "no"), (JV.str "")])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "CreateDistanceJoints")] then
            jfall0 := true
            l_type := (JV.str "Physics2::AddDistanceJoint")
            l_args := (<- JR.arrayOf "L" #[(JV.str ""), (JV.str ""), l_x1, l_y1, (JV.str ""), l_x2, l_y2, (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "distance")]), (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "frequency")]), (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "damping")]), (JV.str "no"), (JV.str "")])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "CreateRopeJoints")] then
            jfall0 := true
            l_type := (JV.str "Physics2::AddRopeJoint")
            l_args := (<- JR.arrayOf "L" #[(JV.str ""), (JV.str ""), l_x1, l_y1, (JV.str ""), l_x2, l_y2, (<- JR.callStatic "GDJointConnector" "number_1" #[(<- JR.getField this "distance")]), (JV.str "no"), (JV.str "")])
            break
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "CreateRevoluteJoints"), (JV.str "CreateWeldJoints"), (JV.str "CreateDistanceJoints"), (JV.str "CreateRopeJoints")]) then
            jfall0 := true
            return (JR.asI (JV.int 0))
        break
    let mut l_action : JV := (<- JR.new "GDInstruction" #[(<- JR.getField l_data "scene"), (<- JR.getField l_data "game"), (<- JR.newArray "L" 1 #[(JV.int 0)]), l_type, (JV.bool false), l_args])
    return (JR.asI (<- JR.call (<- JR.call (<- JR.getField l_data "state") "physics_0" #[]) "connect_4" #[l_type, l_first, l_second, l_action]))


def m_connect_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_operation : JV := (JR.arg jargs 1)
    let mut l_marker : JV := (JR.arg jargs 2)
    let mut l_bodies : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField this "joint") (JV.int 0)) (do pure (<- JR.call l_marker "isDestroyed_0" #[]))) then
        return JV.null
    let mut l_common : JV := (<- JR.cor (<- JR.call l_operation "equals_1" #[(JV.str "CreateWeldJoints")]) (do pure (<- JR.call l_operation "equals_1" #[(JV.str "CreateRevoluteJoints")])))
    let mut l_first : JV := l_marker
    for jeach0 in (<- JR.elements l_bodies) do
        let mut l_candidate : JV := jeach0
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_candidate l_first) (do pure (<- JR.eq l_candidate l_marker))) (do pure (<- JR.call l_candidate "isDestroyed_0" #[]))) then
            continue
        if JR.truth (JR.not ((<- JR.cond l_common (do pure (<- JR.callStatic "GDJointConnector" "contains_2" #[(<- JR.getField l_candidate "gdObject"), (<- JR.getField l_marker "gdObject")])) (do pure (<- JR.callStatic "GDJointConnector" "contains_2" #[(<- JR.getField l_marker "gdObject"), (<- JR.getField l_candidate "gdObject")]))))) then
            continue
        if JR.truth (<- JR.eq l_first l_marker) then
            l_first := l_candidate
            let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_first, l_marker])
            pure ()
        else
            JR.setField this "joint" (JR.asI (<- JR.call this "create_6" #[l_data, l_operation, l_marker, l_first, l_candidate, l_common]))
            if JR.truth (<- JR.ne (<- JR.getField this "joint") (JV.int 0)) then
                let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_candidate, l_marker])
                let _ := (<- JR.call (<- JR.getField l_data "variables") "set_3" #[(<- JR.getField l_marker "gdObject"), (<- JR.getStatic "GDJointConnector" "ID"), (<- JR.getField this "joint")])
                pure ()
            break
        pure ()
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_operation : JV := (JR.arg jargs 1)
    let jsw1 : JV := l_operation
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetBreakingForce")] then
            jfall1 := true
            JR.setField this "breakingForce" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetEnableMotor")] then
            jfall1 := true
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetMotorEnabled")] then
            jfall1 := true
            JR.setField this "motor" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])])
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetMotorStrength")] then
            jfall1 := true
            JR.setField this "torque" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetMotorSpeed")] then
            jfall1 := true
            JR.setField this "speed" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetEnableAngleLimits")] then
            jfall1 := true
            JR.setField this "limits" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])])
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetClockwiseAngleLimit")] then
            jfall1 := true
            JR.setField this "upper" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetCounterClockwiseAngleLimit")] then
            jfall1 := true
            JR.setField this "lower" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetFrequency")] then
            jfall1 := true
            JR.setField this "frequency" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetDampingRatio")] then
            jfall1 := true
            JR.setField this "damping" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SetMaxDistance")] then
            jfall1 := true
            JR.setField this "distance" (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BreakJointIfNeeded")] then
            jfall1 := true
            if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "joint") (JV.int 0)) (do pure (<- JR.ge (<- JR.call (<- JR.call (<- JR.getField l_data "state") "physics_0" #[]) "reactionForce_1" #[(<- JR.getField this "joint")]) (<- JR.getField this "breakingForce")))) then
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_data "state") "physics_0" #[]) "remove_1" #[(<- JR.getField this "joint")])
                JR.setField this "joint" (JR.asI (JV.int (-1)))
                pure ()
            break
        if jfall1 || !(JR.caseOf jsw1 #[(JV.str "SetBreakingForce"), (JV.str "SetEnableMotor"), (JV.str "SetMotorEnabled"), (JV.str "SetMotorStrength"), (JV.str "SetMotorSpeed"), (JV.str "SetEnableAngleLimits"), (JV.str "SetClockwiseAngleLimit"), (JV.str "SetCounterClockwiseAngleLimit"), (JV.str "SetFrequency"), (JV.str "SetDampingRatio"), (JV.str "SetMaxDistance"), (JV.str "BreakJointIfNeeded")]) then
            jfall1 := true
            return (JV.bool false)
        break
    return (JV.bool true)


def m_execute_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_picked : JV := (JR.arg jargs 2)
    let mut l_index : JV := (JR.asI (JR.arg jargs 3))
    let mut l_operation : JV := (<- JR.call l_type "substring_1" #[(<- JR.add (<- JR.call l_type "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    if JR.truth (<- JR.call l_operation "startsWith_1" #[(JV.str "Create")]) then
        let mut l_bodies : JV := (<- JR.new "ArrayList" #[])
        let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 1)]), l_bodies])
        let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 3)]), (<- JR.getField l_data "selection")])
        for jeach1 in (<- JR.elements (<- JR.getField l_data "selection")) do
            let mut l_marker : JV := jeach1
            let _ := (<- JR.call (<- JR.call (<- JR.getField l_data "state") "jointConnector_1" #[l_marker]) "connect_4" #[l_data, l_operation, l_marker, l_bodies])
            pure ()
        return (JV.bool true)
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 0)]), (<- JR.getField l_data "selection")])
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        return (<- JR.cand (<- JR.lt l_index (<- JR.call (<- JR.getField l_data "selection") "size_0" #[])) (do pure (<- JR.call (<- JR.call (<- JR.getField l_data "state") "jointConnector_1" #[(<- JR.call (<- JR.getField l_data "selection") "get_1" #[l_index])]) "update_2" #[l_data, l_operation])))
    for jeach2 in (<- JR.elements l_picked) do
        let mut l_marker : JV := jeach2
        if JR.truth (<- JR.cand (<- JR.ne l_marker JV.null) (do pure (<- JR.call (<- JR.getField l_data "selection") "contains_1" #[l_marker]))) then
            return (<- JR.call (<- JR.call (<- JR.getField l_data "state") "jointConnector_1" #[l_marker]) "update_2" #[l_data, l_operation])
        pure ()
    for jeach3 in (<- JR.elements (<- JR.getField l_data "selection")) do
        let mut l_marker : JV := jeach3
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField l_data "state") "jointConnector_1" #[l_marker]) "update_2" #[l_data, l_operation])) then
            return (JV.bool false)
        pure ()
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDJointConnector",
    javaName := "org.allbinary.game.canvas.GDJointConnector",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("joint", (JV.int 0)), ("distance", (JV.double 0.0)), ("frequency", (JV.double 0.0)), ("damping", (JV.double 0.0)), ("breakingForce", (JV.double 0.0)), ("motor", (JV.bool false)), ("speed", (JV.double 0.0)), ("torque", (JV.double 0.0)), ("limits", (JV.bool false)), ("lower", (JV.double 0.0)), ("upper", (JV.double 0.0))],
    statics := #[("ID", (JV.str "JointID")), ("WELD_FREQUENCY", (JR.asD (JV.int 30))), ("WELD_DAMPING", (JR.asD (JV.int 1)))],
    methods := #[
        ("configure_10", #["double", "double", "double", "double", "boolean", "double", "double", "boolean", "double", "double"], false, m_configure_10), 
        ("contains_2", #["GDObject", "GDObject"], true, m_contains_2), 
        ("number_1", #["double"], true, m_number_1), 
        ("create_6", #["GDInstruction", "String", "GDGameLayer", "GDGameLayer", "GDGameLayer", "boolean"], false, m_create_6), 
        ("connect_4", #["GDInstruction", "String", "GDGameLayer", "ArrayList"], false, m_connect_4), 
        ("update_2", #["GDInstruction", "String"], false, m_update_2), 
        ("execute_4", #["GDInstruction", "String", "GDGameLayerArr", "int"], true, m_execute_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDJointConnector


