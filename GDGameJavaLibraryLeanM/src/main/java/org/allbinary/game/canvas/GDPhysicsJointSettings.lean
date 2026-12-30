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
        if JR.truth (<- JR.call (JV.str "DistanceJointDampingRatio") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getDampingRatio_0" #[]))
        if JR.truth (<- JR.call (JV.str "DistanceJointFrequency") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getFrequency_0" #[]))
        if JR.truth (<- JR.call (JV.str "DistanceJointLength") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getLength_0" #[]) l_scale))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "RevoluteJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "RevoluteJointReferenceAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getReferenceAngle_0" #[])]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getJointAngle_0" #[])]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointSpeed") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getJointSpeed_0" #[])]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointMinAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getLowerLimit_0" #[])]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointMaxAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getUpperLimit_0" #[])]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointMaxMotorTorque") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMaxMotorTorque_0" #[]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointMotorTorque") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMotorTorque_1" #[l_inverseDt]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointMotorSpeed") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getMotorSpeed_0" #[])]))
        if JR.truth (<- JR.call (JV.str "RevoluteJointMotorEnabled") "equals_1" #[l_property]) then
            return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isMotorEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
        if JR.truth (<- JR.call (JV.str "RevoluteJointLimitsEnabled") "equals_1" #[l_property]) then
            return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isLimitEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "PrismaticJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "PrismaticJointAxisAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "axisAngle_1" #[(<- JR.call l_current "getLocalAxisA_0" #[])]))
        if JR.truth (<- JR.call (JV.str "PrismaticJointSpeed") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getJointSpeed_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PrismaticJointTranslation") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getJointTranslation_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PrismaticJointReferenceAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getReferenceAngle_0" #[])]))
        if JR.truth (<- JR.call (JV.str "PrismaticJointMinTranslation") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getLowerLimit_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PrismaticJointMaxTranslation") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getUpperLimit_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PrismaticJointMotorForce") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMotorForce_1" #[l_inverseDt]))
        if JR.truth (<- JR.call (JV.str "PrismaticJointMotorSpeed") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getMotorSpeed_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PrismaticJointMaxMotorForce") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMaxMotorForce_0" #[]))
        if JR.truth (<- JR.call (JV.str "PrismaticJointMotorEnabled") "equals_1" #[l_property]) then
            return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isMotorEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
        if JR.truth (<- JR.call (JV.str "PrismaticJointLimitsEnabled") "equals_1" #[l_property]) then
            return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isLimitEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "PulleyJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "PulleyJointFirstLength") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getLengthA_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PulleyJointSecondLength") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getLengthB_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "PulleyJointFirstGroundAnchorX") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorA_0" #[]) "x") l_scale))
        if JR.truth (<- JR.call (JV.str "PulleyJointFirstGroundAnchorY") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorA_0" #[]) "y") l_scale))
        if JR.truth (<- JR.call (JV.str "PulleyJointSecondGroundAnchorX") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorB_0" #[]) "x") l_scale))
        if JR.truth (<- JR.call (JV.str "PulleyJointSecondGroundAnchorY") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getGroundAnchorB_0" #[]) "y") l_scale))
        if JR.truth (<- JR.call (JV.str "PulleyJointRatio") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getRatio_0" #[]))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "GearJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "GearJointRatio") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getRatio_0" #[]))
        if JR.truth (<- JR.call (JV.str "GearJointFirstJoint") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "id_2" #[l_joints, (<- JR.call l_current "getJoint1_0" #[])]))
        if JR.truth (<- JR.call (JV.str "GearJointSecondJoint") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "id_2" #[l_joints, (<- JR.call l_current "getJoint2_0" #[])]))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "MouseJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "MouseJointTargetX") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getTarget_0" #[]) "x") l_scale))
        if JR.truth (<- JR.call (JV.str "MouseJointTargetY") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.getField (<- JR.call l_current "getTarget_0" #[]) "y") l_scale))
        if JR.truth (<- JR.call (JV.str "MouseJointMaxForce") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMaxForce_0" #[]))
        if JR.truth (<- JR.call (JV.str "MouseJointFrequency") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getFrequency_0" #[]))
        if JR.truth (<- JR.call (JV.str "MouseJointDampingRatio") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getDampingRatio_0" #[]))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "WheelJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "WheelJointAxisAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "axisAngle_1" #[(<- JR.call l_current "getLocalAxisA_0" #[])]))
        if JR.truth (<- JR.call (JV.str "WheelJointTranslation") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getJointTranslation_0" #[]) l_scale))
        if JR.truth (<- JR.call (JV.str "WheelJointSpeed") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getJointSpeed_0" #[])]))
        if JR.truth (<- JR.call (JV.str "WheelJointMaxMotorTorque") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMaxMotorTorque_0" #[]))
        if JR.truth (<- JR.call (JV.str "WheelJointMotorTorque") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMotorTorque_1" #[l_inverseDt]))
        if JR.truth (<- JR.call (JV.str "WheelJointMotorSpeed") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getMotorSpeed_0" #[])]))
        if JR.truth (<- JR.call (JV.str "WheelJointFrequency") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getSpringFrequencyHz_0" #[]))
        if JR.truth (<- JR.call (JV.str "WheelJointDampingRatio") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getSpringDampingRatio_0" #[]))
        if JR.truth (<- JR.call (JV.str "WheelJointMotorEnabled") "equals_1" #[l_property]) then
            return (JR.asD (JR.toD (<- JR.cond (<- JR.call l_current "isMotorEnabled_0" #[]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "FrictionJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "FrictionJointMaxForce") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMaxForce_0" #[]))
        if JR.truth (<- JR.call (JV.str "FrictionJointMaxTorque") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getMaxTorque_0" #[]))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "RopeJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "RopeJointMaxLength") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.mul (<- JR.call l_current "getMaxLength_0" #[]) l_scale))
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.instanceOf l_joint "WeldJoint") then
        let mut l_current : JV := l_joint
        if JR.truth (<- JR.call (JV.str "WeldJointReferenceAngle") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call l_current "getReferenceAngle_0" #[])]))
        if JR.truth (<- JR.call (JV.str "WeldJointFrequency") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getFrequency_0" #[]))
        if JR.truth (<- JR.call (JV.str "WeldJointDampingRatio") "equals_1" #[l_property]) then
            return (JR.asD (<- JR.call l_current "getDampingRatio_0" #[]))
        return (JR.asD (JV.double 0.0))
    return (JR.asD (JV.double 0.0))


def m_update_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_joint : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    let mut l_scale : JV := (JR.asF (JR.arg jargs 3))
    if JR.truth (<- JR.cor (<- JR.callStatic "Double" "isNaN_1" #[l_value]) (do pure (<- JR.callStatic "Double" "isInfinite_1" #[l_value]))) then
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


