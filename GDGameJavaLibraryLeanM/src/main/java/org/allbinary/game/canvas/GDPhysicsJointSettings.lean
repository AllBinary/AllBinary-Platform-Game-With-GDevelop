-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPhysicsJointSettings

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_axisAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_axis : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_axis "y"), (<- JR.getField l_axis "x")])]))


def m_id_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_joints : JV := (JR.arg jargs 0)
    let mut l_joint : JV := (JR.arg jargs 1)
    for jeach0 in (<- JR.elements (<- JR.call l_joints "keySet_0" #[])) do
        let mut l_key : JV := jeach0
        if JR.truth (<- JR.eq l_joint (<- JR.call l_joints "get_1" #[l_key])) then
            return (JR.asI l_key)
        pure ()
    return (JR.asI (JV.int 0))


def m_read_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_joints : JV := (JR.arg jargs 0)
    let mut l_joint : JV := (JR.arg jargs 1)
    let mut l_property : JV := (JR.arg jargs 2)
    let mut l_scale : JV := (JR.asF (JR.arg jargs 3))
    let mut l_inverseDt : JV := (JR.asF (JR.arg jargs 4))
    if JR.truth (<- JR.instanceOf l_joint "DistanceJoint") then
        let mut l_current : JV := l_joint
        let jsw0 : JV := l_property
        let mut jfall0 := false
        repeat
            if jfall0 || JR.caseOf jsw0 #[(JV.str "DistanceJointDampingRatio")] then
                jfall0 := true
                return (JR.asD (<- JR.call l_current "getDampingRatio_0" #[]))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "DistanceJointFrequency")] then
                jfall0 := true
                return (JR.asD (<- JR.call l_current "getFrequency_0" #[]))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "DistanceJointLength")] then
                jfall0 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getLength_0" #[]) l_scale))
            if jfall0 || !(JR.caseOf jsw0 #[(JV.str "DistanceJointDampingRatio"), (JV.str "DistanceJointFrequency"), (JV.str "DistanceJointLength")]) then
                jfall0 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "RevoluteJoint") then
        let mut l_current : JV := l_joint
        let jsw1 : JV := l_property
        let mut jfall1 := false
        repeat
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointReferenceAngle")] then
                jfall1 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getReferenceAngle_0" #[])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointAngle")] then
                jfall1 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getJointAngle_0" #[])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointSpeed")] then
                jfall1 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getJointSpeed_0" #[])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointMinAngle")] then
                jfall1 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getLowerLimit_0" #[])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointMaxAngle")] then
                jfall1 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getUpperLimit_0" #[])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointMaxMotorTorque")] then
                jfall1 := true
                return (JR.asD (<- JR.call l_current "getMaxMotorTorque_0" #[]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointMotorTorque")] then
                jfall1 := true
                return (JR.asD (<- JR.call l_current "getMotorTorque_1" #[l_inverseDt]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointMotorSpeed")] then
                jfall1 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getMotorSpeed_0" #[])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointMotorEnabled")] then
                jfall1 := true
                return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isMotorEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "RevoluteJointLimitsEnabled")] then
                jfall1 := true
                return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isLimitEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
            if jfall1 || !(JR.caseOf jsw1 #[(JV.str "RevoluteJointReferenceAngle"), (JV.str "RevoluteJointAngle"), (JV.str "RevoluteJointSpeed"), (JV.str "RevoluteJointMinAngle"), (JV.str "RevoluteJointMaxAngle"), (JV.str "RevoluteJointMaxMotorTorque"), (JV.str "RevoluteJointMotorTorque"), (JV.str "RevoluteJointMotorSpeed"), (JV.str "RevoluteJointMotorEnabled"), (JV.str "RevoluteJointLimitsEnabled")]) then
                jfall1 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "PrismaticJoint") then
        let mut l_current : JV := l_joint
        let jsw2 : JV := l_property
        let mut jfall2 := false
        repeat
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointAxisAngle")] then
                jfall2 := true
                return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "axisAngle_1" #[(<- JR.call l_current "getLocalAxisA_0" #[])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointSpeed")] then
                jfall2 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getJointSpeed_0" #[]) l_scale))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointTranslation")] then
                jfall2 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getJointTranslation_0" #[]) l_scale))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointReferenceAngle")] then
                jfall2 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getReferenceAngle_0" #[])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointMinTranslation")] then
                jfall2 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getLowerLimit_0" #[]) l_scale))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointMaxTranslation")] then
                jfall2 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getUpperLimit_0" #[]) l_scale))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointMotorForce")] then
                jfall2 := true
                return (JR.asD (<- JR.call l_current "getMotorForce_1" #[l_inverseDt]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointMotorSpeed")] then
                jfall2 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getMotorSpeed_0" #[]) l_scale))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointMaxMotorForce")] then
                jfall2 := true
                return (JR.asD (<- JR.call l_current "getMaxMotorForce_0" #[]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointMotorEnabled")] then
                jfall2 := true
                return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isMotorEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PrismaticJointLimitsEnabled")] then
                jfall2 := true
                return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isLimitEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
            if jfall2 || !(JR.caseOf jsw2 #[(JV.str "PrismaticJointAxisAngle"), (JV.str "PrismaticJointSpeed"), (JV.str "PrismaticJointTranslation"), (JV.str "PrismaticJointReferenceAngle"), (JV.str "PrismaticJointMinTranslation"), (JV.str "PrismaticJointMaxTranslation"), (JV.str "PrismaticJointMotorForce"), (JV.str "PrismaticJointMotorSpeed"), (JV.str "PrismaticJointMaxMotorForce"), (JV.str "PrismaticJointMotorEnabled"), (JV.str "PrismaticJointLimitsEnabled")]) then
                jfall2 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "PulleyJoint") then
        let mut l_current : JV := l_joint
        let jsw3 : JV := l_property
        let mut jfall3 := false
        repeat
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointFirstLength")] then
                jfall3 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getLengthA_0" #[]) l_scale))
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointSecondLength")] then
                jfall3 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getLengthB_0" #[]) l_scale))
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointFirstGroundAnchorX")] then
                jfall3 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorA_0" #[]) "x") l_scale))
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointFirstGroundAnchorY")] then
                jfall3 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorA_0" #[]) "y") l_scale))
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointSecondGroundAnchorX")] then
                jfall3 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorB_0" #[]) "x") l_scale))
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointSecondGroundAnchorY")] then
                jfall3 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorB_0" #[]) "y") l_scale))
            if jfall3 || JR.caseOf jsw3 #[(JV.str "PulleyJointRatio")] then
                jfall3 := true
                return (JR.asD (<- JR.call l_current "getRatio_0" #[]))
            if jfall3 || !(JR.caseOf jsw3 #[(JV.str "PulleyJointFirstLength"), (JV.str "PulleyJointSecondLength"), (JV.str "PulleyJointFirstGroundAnchorX"), (JV.str "PulleyJointFirstGroundAnchorY"), (JV.str "PulleyJointSecondGroundAnchorX"), (JV.str "PulleyJointSecondGroundAnchorY"), (JV.str "PulleyJointRatio")]) then
                jfall3 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "GearJoint") then
        let mut l_current : JV := l_joint
        let jsw4 : JV := l_property
        let mut jfall4 := false
        repeat
            if jfall4 || JR.caseOf jsw4 #[(JV.str "GearJointRatio")] then
                jfall4 := true
                return (JR.asD (<- JR.call l_current "getRatio_0" #[]))
            if jfall4 || JR.caseOf jsw4 #[(JV.str "GearJointFirstJoint")] then
                jfall4 := true
                return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "id_2" #[l_joints, (<- JR.call l_current "getJoint1_0" #[])]))
            if jfall4 || JR.caseOf jsw4 #[(JV.str "GearJointSecondJoint")] then
                jfall4 := true
                return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "id_2" #[l_joints, (<- JR.call l_current "getJoint2_0" #[])]))
            if jfall4 || !(JR.caseOf jsw4 #[(JV.str "GearJointRatio"), (JV.str "GearJointFirstJoint"), (JV.str "GearJointSecondJoint")]) then
                jfall4 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "MouseJoint") then
        let mut l_current : JV := l_joint
        let jsw5 : JV := l_property
        let mut jfall5 := false
        repeat
            if jfall5 || JR.caseOf jsw5 #[(JV.str "MouseJointTargetX")] then
                jfall5 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getTarget_0" #[]) "x") l_scale))
            if jfall5 || JR.caseOf jsw5 #[(JV.str "MouseJointTargetY")] then
                jfall5 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getTarget_0" #[]) "y") l_scale))
            if jfall5 || JR.caseOf jsw5 #[(JV.str "MouseJointMaxForce")] then
                jfall5 := true
                return (JR.asD (<- JR.call l_current "getMaxForce_0" #[]))
            if jfall5 || JR.caseOf jsw5 #[(JV.str "MouseJointFrequency")] then
                jfall5 := true
                return (JR.asD (<- JR.call l_current "getFrequency_0" #[]))
            if jfall5 || JR.caseOf jsw5 #[(JV.str "MouseJointDampingRatio")] then
                jfall5 := true
                return (JR.asD (<- JR.call l_current "getDampingRatio_0" #[]))
            if jfall5 || !(JR.caseOf jsw5 #[(JV.str "MouseJointTargetX"), (JV.str "MouseJointTargetY"), (JV.str "MouseJointMaxForce"), (JV.str "MouseJointFrequency"), (JV.str "MouseJointDampingRatio")]) then
                jfall5 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "WheelJoint") then
        let mut l_current : JV := l_joint
        let jsw6 : JV := l_property
        let mut jfall6 := false
        repeat
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointAxisAngle")] then
                jfall6 := true
                return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "axisAngle_1" #[(<- JR.call l_current "getLocalAxisA_0" #[])]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointTranslation")] then
                jfall6 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getJointTranslation_0" #[]) l_scale))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointSpeed")] then
                jfall6 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getJointSpeed_0" #[])]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointMaxMotorTorque")] then
                jfall6 := true
                return (JR.asD (<- JR.call l_current "getMaxMotorTorque_0" #[]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointMotorTorque")] then
                jfall6 := true
                return (JR.asD (<- JR.call l_current "getMotorTorque_1" #[l_inverseDt]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointMotorSpeed")] then
                jfall6 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getMotorSpeed_0" #[])]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointFrequency")] then
                jfall6 := true
                return (JR.asD (<- JR.call l_current "getSpringFrequencyHz_0" #[]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointDampingRatio")] then
                jfall6 := true
                return (JR.asD (<- JR.call l_current "getSpringDampingRatio_0" #[]))
            if jfall6 || JR.caseOf jsw6 #[(JV.str "WheelJointMotorEnabled")] then
                jfall6 := true
                return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isMotorEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
            if jfall6 || !(JR.caseOf jsw6 #[(JV.str "WheelJointAxisAngle"), (JV.str "WheelJointTranslation"), (JV.str "WheelJointSpeed"), (JV.str "WheelJointMaxMotorTorque"), (JV.str "WheelJointMotorTorque"), (JV.str "WheelJointMotorSpeed"), (JV.str "WheelJointFrequency"), (JV.str "WheelJointDampingRatio"), (JV.str "WheelJointMotorEnabled")]) then
                jfall6 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "FrictionJoint") then
        let mut l_current : JV := l_joint
        let jsw7 : JV := l_property
        let mut jfall7 := false
        repeat
            if jfall7 || JR.caseOf jsw7 #[(JV.str "FrictionJointMaxForce")] then
                jfall7 := true
                return (JR.asD (<- JR.call l_current "getMaxForce_0" #[]))
            if jfall7 || JR.caseOf jsw7 #[(JV.str "FrictionJointMaxTorque")] then
                jfall7 := true
                return (JR.asD (<- JR.call l_current "getMaxTorque_0" #[]))
            if jfall7 || !(JR.caseOf jsw7 #[(JV.str "FrictionJointMaxForce"), (JV.str "FrictionJointMaxTorque")]) then
                jfall7 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "RopeJoint") then
        let mut l_current : JV := l_joint
        let jsw8 : JV := l_property
        let mut jfall8 := false
        repeat
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RopeJointMaxLength")] then
                jfall8 := true
                return (JR.asD (<- JR.mul (<- JR.call l_current "getMaxLength_0" #[]) l_scale))
            if jfall8 || !(JR.caseOf jsw8 #[(JV.str "RopeJointMaxLength")]) then
                jfall8 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    if JR.truth (<- JR.instanceOf l_joint "WeldJoint") then
        let mut l_current : JV := l_joint
        let jsw9 : JV := l_property
        let mut jfall9 := false
        repeat
            if jfall9 || JR.caseOf jsw9 #[(JV.str "WeldJointReferenceAngle")] then
                jfall9 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getReferenceAngle_0" #[])]))
            if jfall9 || JR.caseOf jsw9 #[(JV.str "WeldJointFrequency")] then
                jfall9 := true
                return (JR.asD (<- JR.call l_current "getFrequency_0" #[]))
            if jfall9 || JR.caseOf jsw9 #[(JV.str "WeldJointDampingRatio")] then
                jfall9 := true
                return (JR.asD (<- JR.call l_current "getDampingRatio_0" #[]))
            if jfall9 || !(JR.caseOf jsw9 #[(JV.str "WeldJointReferenceAngle"), (JV.str "WeldJointFrequency"), (JV.str "WeldJointDampingRatio")]) then
                jfall9 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    return (JR.asD (JV.double 0.0))


def m_update_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_joint : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    let mut l_scale : JV := (JR.asF (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.callStatic "Double" "isFinite_1" #[l_value])) then
        return JV.null
    let mut l_v : JV := (JR.asF (JR.toF l_value))
    if JR.truth (<- JR.instanceOf l_joint "DistanceJoint") then
        let mut l_target : JV := l_joint
        if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "DistanceJointLength")]) (do pure (<- JR.gt l_v (JV.float 0.0)))) then
            let _ := (<- JR.call l_target "setLength_1" #[(<- JR.div l_v l_scale)])
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "DistanceJointFrequency")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                let _ := (<- JR.call l_target "setFrequency_1" #[l_v])
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "DistanceJointDampingRatio")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                    let _ := (<- JR.call l_target "setDampingRatio_1" #[l_v])
                    pure ()
        pure ()
    else
        if JR.truth (<- JR.instanceOf l_joint "RevoluteJoint") then
            let mut l_target : JV := l_joint
            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "RevoluteJointMaxMotorTorque")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                let _ := (<- JR.call l_target "setMaxMotorTorque_1" #[l_v])
                pure ()
            else
                if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "RevoluteJointMotorSpeed")]) then
                    let _ := (<- JR.call l_target "setMotorSpeed_1" #[(JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_value]))])
                    pure ()
            pure ()
        else
            if JR.truth (<- JR.instanceOf l_joint "PrismaticJoint") then
                let mut l_target : JV := l_joint
                if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "PrismaticJointMaxMotorForce")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                    let _ := (<- JR.call l_target "setMaxMotorForce_1" #[l_v])
                    pure ()
                else
                    if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "PrismaticJointMotorSpeed")]) then
                        let _ := (<- JR.call l_target "setMotorSpeed_1" #[(<- JR.div l_v l_scale)])
                        pure ()
                pure ()
            else
                if JR.truth (<- JR.instanceOf l_joint "MouseJoint") then
                    let mut l_target : JV := l_joint
                    if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "MouseJointFrequency")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                        let _ := (<- JR.call l_target "setFrequency_1" #[l_v])
                        pure ()
                    else
                        if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "MouseJointDampingRatio")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                            let _ := (<- JR.call l_target "setDampingRatio_1" #[l_v])
                            pure ()
                        else
                            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "MouseJointMaxForce")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                let _ := (<- JR.call l_target "setMaxForce_1" #[l_v])
                                pure ()
                    pure ()
                else
                    if JR.truth (<- JR.instanceOf l_joint "WheelJoint") then
                        let mut l_target : JV := l_joint
                        if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "WheelJointFrequency")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                            let _ := (<- JR.call l_target "setSpringFrequencyHz_1" #[l_v])
                            pure ()
                        else
                            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "WheelJointDampingRatio")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                let _ := (<- JR.call l_target "setSpringDampingRatio_1" #[l_v])
                                pure ()
                            else
                                if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "WheelJointMaxMotorTorque")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                    let _ := (<- JR.call l_target "setMaxMotorTorque_1" #[l_v])
                                    pure ()
                                else
                                    if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "WheelJointMotorSpeed")]) then
                                        let _ := (<- JR.call l_target "setMotorSpeed_1" #[(JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_value]))])
                                        pure ()
                        pure ()
                    else
                        if JR.truth (<- JR.instanceOf l_joint "WeldJoint") then
                            let mut l_target : JV := l_joint
                            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "WeldJointFrequency")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                let _ := (<- JR.call l_target "setFrequency_1" #[l_v])
                                pure ()
                            else
                                if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "WeldJointDampingRatio")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                    let _ := (<- JR.call l_target "setDampingRatio_1" #[l_v])
                                    pure ()
                            pure ()
                        else
                            if JR.truth (<- JR.instanceOf l_joint "FrictionJoint") then
                                let mut l_target : JV := l_joint
                                if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "FrictionJointMaxTorque")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                    let _ := (<- JR.call l_target "setMaxTorque_1" #[l_v])
                                    pure ()
                                else
                                    if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "FrictionJointMaxForce")]) (do pure (<- JR.ge l_v (JV.float 0.0)))) then
                                        let _ := (<- JR.call l_target "setMaxForce_1" #[l_v])
                                        pure ()
                                pure ()
                            else
                                if JR.truth (<- JR.cand (<- JR.instanceOf l_joint "GearJoint") (do pure (<- JR.call l_property "equals_1" #[(JV.str "GearJointRatio")]))) then
                                    let _ := (<- JR.call (l_joint) "setRatio_1" #[l_v])
                                    pure ()
                                else
                                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.instanceOf l_joint "RopeJoint") (do pure (<- JR.call l_property "equals_1" #[(JV.str "RopeJointMaxLength")]))) (do pure (<- JR.gt l_v (JV.float 0.0)))) then
                                        let _ := (<- JR.call (l_joint) "setMaxLength_1" #[(<- JR.div l_v l_scale)])
                                        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPhysicsJointSettings",
    javaName := "org.allbinary.game.canvas.GDPhysicsJointSettings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("axisAngle_1", #["Vec2"], true, m_axisAngle_1), 
        ("id_2", #["HashMap", "Joint"], true, m_id_2), 
        ("read_5", #["HashMap", "Joint", "String", "float", "float"], true, m_read_5), 
        ("update_4", #["Joint", "String", "double", "float"], true, m_update_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsJointSettings


