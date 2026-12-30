-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPhysicsJoints

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_enabled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[l_value]) (do pure (<- JR.call (JV.str "1") "equals_1" #[l_value]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[l_value])))


def m_angle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asF (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_degrees])))


def m_axis_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 1))
    let mut l_angle : JV := (JR.asD (<- JR.sub (<- JR.callStatic "Math" "toRadians_1" #[l_degrees]) (<- JR.call l_owner "getAngle_0" #[])))
    return (<- JR.new "Vec2" #[(JR.toF (<- JR.callStatic "Math" "cos_1" #[l_angle])), (JR.toF (<- JR.callStatic "Math" "sin_1" #[l_angle]))])


def m_position_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_action : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_scale : JV := (JR.asF (JR.arg jargs 2))
    return (<- JR.new "Vec2" #[(<- JR.div (JR.toF (<- JR.call l_action "n_1" #[l_index])) l_scale), (<- JR.div (JR.toF (<- JR.call l_action "n_1" #[(<- JR.add l_index (JV.int 1))])) l_scale)])


def m_create_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_a : JV := (JR.arg jargs 1)
    let mut l_b : JV := (JR.arg jargs 2)
    let mut l_data : JV := (JR.arg jargs 3)
    let mut l_scale : JV := (JR.asF (JR.arg jargs 4))
    let mut l_first : JV := (<- JR.callStatic "GDPhysicsJoints" "position_3" #[l_data, (JV.int 2), l_scale])
    let mut l_second : JV := (<- JR.callStatic "GDPhysicsJoints" "position_3" #[l_data, (JV.int 5), l_scale])
    let mut l_localA : JV := (<- JR.call l_a "getLocalPoint_1" #[l_first])
    let mut l_localB : JV := (<- JR.call l_b "getLocalPoint_1" #[l_second])
    let mut l_result : JV := JV.null
    if true then
        let jsw0 : JV := l_type
        let mut jfall0 := false
        let mut l_distance : JV := JV.null
        let mut l_pivot : JV := JV.null
        let mut l_slider : JV := JV.null
        let mut l_pulley : JV := JV.null
        let mut l_ratio : JV := JV.null
        let mut l_wheel : JV := JV.null
        let mut l_weld : JV := JV.null
        let mut l_rope : JV := JV.null
        let mut l_friction : JV := JV.null
        repeat
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddDistanceJoint")] then
                jfall0 := true
                l_distance := (<- JR.new "DistanceJointDef" #[])
                let _ := (<- JR.call l_distance "initialize_4" #[l_a, l_b, l_first, l_second])
                if JR.truth (<- JR.gt (<- JR.call l_data "n_1" #[(JV.int 7)]) (JV.double 0.0)) then
                    JR.setField l_distance "length" (JR.asI (JR.toI (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 7)])) l_scale)))
                    pure ()
                JR.setField l_distance "frequencyHz" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 8)])]))
                JR.setField l_distance "dampingRatio" (<- JR.cond (<- JR.call (<- JR.call l_data "p_1" #[(JV.int 9)]) "isEmpty_0" #[]) (do pure (JV.int 1)) (do pure (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 9)])]))))
                l_result := l_distance
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddRevoluteJointBetweenTwoBodies")] then
                jfall0 := true
                l_pivot := (<- JR.new "RevoluteJointDef" #[])
                let _ := (<- JR.call (<- JR.getField l_pivot "localAnchorA") "set_1" #[l_localA])
                let _ := (<- JR.call (<- JR.getField l_pivot "localAnchorB") "set_1" #[l_localB])
                JR.setField l_pivot "enableLimit" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 7)])])
                JR.setField l_pivot "referenceAngle" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 8)])])
                JR.setField l_pivot "lowerAngle" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 9)])])
                JR.setField l_pivot "upperAngle" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 10)])])
                JR.setField l_pivot "enableMotor" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 11)])])
                JR.setField l_pivot "motorSpeed" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 12)])])
                JR.setField l_pivot "maxMotorTorque" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 13)])]))
                l_result := l_pivot
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddPrismaticJoint")] then
                jfall0 := true
                l_slider := (<- JR.new "PrismaticJointDef" #[])
                let _ := (<- JR.call (<- JR.getField l_slider "localAnchorA") "set_1" #[l_localA])
                let _ := (<- JR.call (<- JR.getField l_slider "localAnchorB") "set_1" #[l_localB])
                let _ := (<- JR.call (<- JR.getField l_slider "localAxisA") "set_1" #[(<- JR.callStatic "GDPhysicsJoints" "axis_2" #[l_a, (<- JR.call l_data "n_1" #[(JV.int 7)])])])
                JR.setField l_slider "referenceAngle" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 8)])])
                JR.setField l_slider "enableLimit" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 9)])])
                JR.setField l_slider "lowerTranslation" (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 10)])) l_scale)
                JR.setField l_slider "upperTranslation" (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 11)])) l_scale)
                JR.setField l_slider "enableMotor" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 12)])])
                JR.setField l_slider "motorSpeed" (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 13)])) l_scale)
                JR.setField l_slider "maxMotorForce" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 14)])]))
                l_result := l_slider
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddPulleyJoint")] then
                jfall0 := true
                l_pulley := (<- JR.new "PulleyJointDef" #[])
                l_ratio := (JR.asF (JR.toF (<- JR.call l_data "n_1" #[(JV.int 13)])))
                let _ := (<- JR.call l_pulley "initialize_7" #[l_a, l_b, (<- JR.callStatic "GDPhysicsJoints" "position_3" #[l_data, (JV.int 7), l_scale]), (<- JR.callStatic "GDPhysicsJoints" "position_3" #[l_data, (JV.int 9), l_scale]), l_first, l_second, (<- JR.cond (<- JR.gt l_ratio (JV.float 0.0)) (do pure l_ratio) (do pure (JV.int 1)))])
                if JR.truth (<- JR.gt (<- JR.call l_data "n_1" #[(JV.int 11)]) (JV.double 0.0)) then
                    JR.setField l_pulley "lengthA" (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 11)])) l_scale)
                    pure ()
                if JR.truth (<- JR.gt (<- JR.call l_data "n_1" #[(JV.int 12)]) (JV.double 0.0)) then
                    JR.setField l_pulley "lengthB" (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 12)])) l_scale)
                    pure ()
                l_result := l_pulley
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddWheelJoint")] then
                jfall0 := true
                l_wheel := (<- JR.new "WheelJointDef" #[])
                let _ := (<- JR.call (<- JR.getField l_wheel "localAnchorA") "set_1" #[l_localA])
                let _ := (<- JR.call (<- JR.getField l_wheel "localAnchorB") "set_1" #[l_localB])
                let _ := (<- JR.call (<- JR.getField l_wheel "localAxisA") "set_1" #[(<- JR.callStatic "GDPhysicsJoints" "axis_2" #[l_a, (<- JR.call l_data "n_1" #[(JV.int 7)])])])
                JR.setField l_wheel "frequencyHz" (<- JR.cond (<- JR.gt (<- JR.call l_data "n_1" #[(JV.int 8)]) (JV.double 0.0)) (do pure (JR.toF (<- JR.call l_data "n_1" #[(JV.int 8)]))) (do pure (JV.int 1)))
                JR.setField l_wheel "dampingRatio" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 9)])]))
                JR.setField l_wheel "enableMotor" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 10)])])
                JR.setField l_wheel "motorSpeed" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 11)])])
                JR.setField l_wheel "maxMotorTorque" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 12)])]))
                l_result := l_wheel
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddWeldJoint")] then
                jfall0 := true
                l_weld := (<- JR.new "WeldJointDef" #[])
                let _ := (<- JR.call (<- JR.getField l_weld "localAnchorA") "set_1" #[l_localA])
                let _ := (<- JR.call (<- JR.getField l_weld "localAnchorB") "set_1" #[l_localB])
                JR.setField l_weld "referenceAngle" (<- JR.callStatic "GDPhysicsJoints" "angle_1" #[(<- JR.call l_data "n_1" #[(JV.int 7)])])
                JR.setField l_weld "frequencyHz" (<- JR.cond (<- JR.gt (<- JR.call l_data "n_1" #[(JV.int 8)]) (JV.double 0.0)) (do pure (JR.toF (<- JR.call l_data "n_1" #[(JV.int 8)]))) (do pure (JV.int 1)))
                JR.setField l_weld "dampingRatio" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 9)])]))
                l_result := l_weld
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddRopeJoint")] then
                jfall0 := true
                l_rope := (<- JR.new "RopeJointDef" #[])
                let _ := (<- JR.call (<- JR.getField l_rope "localAnchorA") "set_1" #[l_localA])
                let _ := (<- JR.call (<- JR.getField l_rope "localAnchorB") "set_1" #[l_localB])
                JR.setField l_rope "maxLength" (<- JR.cond (<- JR.gt (<- JR.call l_data "n_1" #[(JV.int 7)]) (JV.double 0.0)) (do pure (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 7)])) l_scale)) (do pure (<- JR.call (<- JR.call l_second "sub_1" #[l_first]) "length_0" #[])))
                l_result := l_rope
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Physics2::AddFrictionJoint")] then
                jfall0 := true
                l_friction := (<- JR.new "FrictionJointDef" #[])
                let _ := (<- JR.call (<- JR.getField l_friction "localAnchorA") "set_1" #[l_localA])
                let _ := (<- JR.call (<- JR.getField l_friction "localAnchorB") "set_1" #[l_localB])
                JR.setField l_friction "maxForce" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 7)])]))
                JR.setField l_friction "maxTorque" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 8)])]))
                l_result := l_friction
                break
            if jfall0 || !(JR.caseOf jsw0 #[(JV.str "Physics2::AddDistanceJoint"), (JV.str "Physics2::AddRevoluteJointBetweenTwoBodies"), (JV.str "Physics2::AddPrismaticJoint"), (JV.str "Physics2::AddPulleyJoint"), (JV.str "Physics2::AddWheelJoint"), (JV.str "Physics2::AddWeldJoint"), (JV.str "Physics2::AddRopeJoint"), (JV.str "Physics2::AddFrictionJoint")]) then
                jfall0 := true
                throw (<- JR.new "IllegalArgumentException" #[l_type])
            break
        pure ()
    JR.setField l_result "bodyA" l_a
    JR.setField l_result "bodyB" l_b
    JR.setField l_result "collideConnected" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(<- JR.sub (<- JR.call l_data "parameterCount_0" #[]) (JV.int 2))])])
    return l_result


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPhysicsJoints",
    javaName := "org.allbinary.game.canvas.GDPhysicsJoints",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("enabled_1", #["String"], true, m_enabled_1), 
        ("angle_1", #["double"], true, m_angle_1), 
        ("axis_2", #["Body", "double"], true, m_axis_2), 
        ("position_3", #["GDInstruction", "int", "float"], true, m_position_3), 
        ("create_5", #["String", "Body", "Body", "GDInstruction", "float"], true, m_create_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsJoints


