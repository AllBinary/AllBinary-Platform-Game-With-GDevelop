# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPhysicsJointSettings
extends JObject

const jinterfaces_GDPhysicsJointSettings = " "
const jclassname_GDPhysicsJointSettings = "org.allbinary.game.canvas.GDPhysicsJointSettings"

func jfields_GDPhysicsJointSettings():
    return self

func jinit_GDPhysicsJointSettings_0():
    super.jinit_JObject_0()
    self.jfields_GDPhysicsJointSettings()
    return self

static func axisAngle_1(axis):
    return Math.toDegrees_1(Math.atan2_2(axis.y, axis.x))

static func id_2(joints, joint):
    for key in J.jiterable(joints.keySet_0()):
        if (J.jsame(joint, joints.get_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
            return key
        elif jexc_pending[0] and JThrowable.pending != null: return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return 0

static func read_5(joints, joint, property, scale, inverseDt):
    if J.jinstanceof(joint, "DistanceJoint"):
        var current = joint
        if J.s_equals_1("DistanceJointDampingRatio", property):
            return float(current.getDampingRatio_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("DistanceJointFrequency", property):
            return float(current.getFrequency_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("DistanceJointLength", property):
            return float(J.jtofloat(current.getLength_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "RevoluteJoint"):
        var current = joint
        if J.s_equals_1("RevoluteJointReferenceAngle", property):
            var jcN74577 = current.getReferenceAngle_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN74577)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointAngle", property):
            var jcN74650 = current.getJointAngle_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN74650)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointSpeed", property):
            var jcN74723 = current.getJointSpeed_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN74723)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointMinAngle", property):
            var jcN74796 = current.getLowerLimit_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN74796)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointMaxAngle", property):
            var jcN74869 = current.getUpperLimit_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN74869)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointMaxMotorTorque", property):
            return float(current.getMaxMotorTorque_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointMotorTorque", property):
            return float(current.getMotorTorque_1(inverseDt))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointMotorSpeed", property):
            var jcN75061 = current.getMotorSpeed_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN75061)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointMotorEnabled", property):
            return float((1 if current.isMotorEnabled_0() else 0))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("RevoluteJointLimitsEnabled", property):
            return float((1 if current.isLimitEnabled_0() else 0))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "PrismaticJoint"):
        var current = joint
        if J.s_equals_1("PrismaticJointAxisAngle", property):
            var jcN75359 = current.getLocalAxisA_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return GDPhysicsJointSettings.axisAngle_1(jcN75359)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointSpeed", property):
            return float(J.jtofloat(current.getJointSpeed_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointTranslation", property):
            return float(J.jtofloat(current.getJointTranslation_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointReferenceAngle", property):
            var jcN75566 = current.getReferenceAngle_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN75566)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointMinTranslation", property):
            return float(J.jtofloat(current.getLowerLimit_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointMaxTranslation", property):
            return float(J.jtofloat(current.getUpperLimit_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointMotorForce", property):
            return float(current.getMotorForce_1(inverseDt))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointMotorSpeed", property):
            return float(J.jtofloat(current.getMotorSpeed_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointMaxMotorForce", property):
            return float(current.getMaxMotorForce_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointMotorEnabled", property):
            return float((1 if current.isMotorEnabled_0() else 0))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PrismaticJointLimitsEnabled", property):
            return float((1 if current.isLimitEnabled_0() else 0))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "PulleyJoint"):
        var current = joint
        if J.s_equals_1("PulleyJointFirstLength", property):
            return float(J.jtofloat(current.getLengthA_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PulleyJointSecondLength", property):
            return float(J.jtofloat(current.getLengthB_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PulleyJointFirstGroundAnchorX", property):
            return float(J.jtofloat(current.getGroundAnchorA_0().x * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PulleyJointFirstGroundAnchorY", property):
            return float(J.jtofloat(current.getGroundAnchorA_0().y * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PulleyJointSecondGroundAnchorX", property):
            return float(J.jtofloat(current.getGroundAnchorB_0().x * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PulleyJointSecondGroundAnchorY", property):
            return float(J.jtofloat(current.getGroundAnchorB_0().y * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("PulleyJointRatio", property):
            return float(current.getRatio_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "GearJoint"):
        var current = joint
        if J.s_equals_1("GearJointRatio", property):
            return float(current.getRatio_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("GearJointFirstJoint", property):
            var jcN76827 = current.getJoint1_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return GDPhysicsJointSettings.id_2(joints, jcN76827)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("GearJointSecondJoint", property):
            var jcN76908 = current.getJoint2_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return GDPhysicsJointSettings.id_2(joints, jcN76908)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "MouseJoint"):
        var current = joint
        if J.s_equals_1("MouseJointTargetX", property):
            return float(J.jtofloat(current.getTarget_0().x * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MouseJointTargetY", property):
            return float(J.jtofloat(current.getTarget_0().y * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MouseJointMaxForce", property):
            return float(current.getMaxForce_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MouseJointFrequency", property):
            return float(current.getFrequency_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MouseJointDampingRatio", property):
            return float(current.getDampingRatio_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "WheelJoint"):
        var current = joint
        if J.s_equals_1("WheelJointAxisAngle", property):
            var jcN77479 = current.getLocalAxisA_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return GDPhysicsJointSettings.axisAngle_1(jcN77479)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointTranslation", property):
            return float(J.jtofloat(current.getJointTranslation_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointSpeed", property):
            var jcN77619 = current.getJointSpeed_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN77619)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointMaxMotorTorque", property):
            return float(current.getMaxMotorTorque_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointMotorTorque", property):
            return float(current.getMotorTorque_1(inverseDt))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointMotorSpeed", property):
            var jcN77811 = current.getMotorSpeed_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN77811)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointFrequency", property):
            return float(current.getSpringFrequencyHz_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointDampingRatio", property):
            return float(current.getSpringDampingRatio_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WheelJointMotorEnabled", property):
            return float((1 if current.isMotorEnabled_0() else 0))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "FrictionJoint"):
        var current = joint
        if J.s_equals_1("FrictionJointMaxForce", property):
            return float(current.getMaxForce_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("FrictionJointMaxTorque", property):
            return float(current.getMaxTorque_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "RopeJoint"):
        var current = joint
        if J.s_equals_1("RopeJointMaxLength", property):
            return float(J.jtofloat(current.getMaxLength_0() * scale))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(joint, "WeldJoint"):
        var current = joint
        if J.s_equals_1("WeldJointReferenceAngle", property):
            var jcN78512 = current.getReferenceAngle_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.toDegrees_1(jcN78512)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WeldJointFrequency", property):
            return float(current.getFrequency_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("WeldJointDampingRatio", property):
            return float(current.getDampingRatio_0())
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return 0.0

static func update_4(joint, property, value, scale):
    var jcN78828 = Double.isNaN_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN78828 or Double.isInfinite_1(value))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var v = J.jtofloat(value)
    if J.jinstanceof(joint, "DistanceJoint"):
        var target = joint
        if ((J.s_equals_1(property, "DistanceJointLength") and (v > 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN81332 = J.jtofloat(v / scale)
            if jexc_pending[0] and JThrowable.pending != null: return
            target.setLength_1(jcN81332)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "DistanceJointFrequency") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setFrequency_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "DistanceJointDampingRatio") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setDampingRatio_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(joint, "RevoluteJoint"):
        var target = joint
        if ((J.s_equals_1(property, "RevoluteJointMaxMotorTorque") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setMaxMotorTorque_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_equals_1(property, "RevoluteJointMotorSpeed"):
            target.setMotorSpeed_1(J.jtofloat(Math.toRadians_1(value)))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(joint, "PrismaticJoint"):
        var target = joint
        if ((J.s_equals_1(property, "PrismaticJointMaxMotorForce") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setMaxMotorForce_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_equals_1(property, "PrismaticJointMotorSpeed"):
            var jcN80716 = J.jtofloat(v / scale)
            if jexc_pending[0] and JThrowable.pending != null: return
            target.setMotorSpeed_1(jcN80716)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(joint, "MouseJoint"):
        var target = joint
        if ((J.s_equals_1(property, "MouseJointFrequency") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setFrequency_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "MouseJointDampingRatio") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setDampingRatio_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "MouseJointMaxForce") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setMaxForce_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(joint, "WheelJoint"):
        var target = joint
        if ((J.s_equals_1(property, "WheelJointFrequency") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setSpringFrequencyHz_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "WheelJointDampingRatio") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setSpringDampingRatio_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "WheelJointMaxMotorTorque") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setMaxMotorTorque_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_equals_1(property, "WheelJointMotorSpeed"):
            target.setMotorSpeed_1(J.jtofloat(Math.toRadians_1(value)))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(joint, "WeldJoint"):
        var target = joint
        if ((J.s_equals_1(property, "WeldJointFrequency") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setFrequency_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "WeldJointDampingRatio") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setDampingRatio_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(joint, "FrictionJoint"):
        var target = joint
        if ((J.s_equals_1(property, "FrictionJointMaxTorque") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setMaxTorque_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_equals_1(property, "FrictionJointMaxForce") and (v >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            target.setMaxForce_1(v)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((J.jinstanceof(joint, "GearJoint") and J.s_equals_1(property, "GearJointRatio"))) and not (jexc_pending[0] and JThrowable.pending != null):
        (joint).setRatio_1(v)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif (((J.jinstanceof(joint, "RopeJoint") and J.s_equals_1(property, "RopeJointMaxLength")) and (v > 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN79266 = J.jtofloat(v / scale)
        if jexc_pending[0] and JThrowable.pending != null: return
        (joint).setMaxLength_1(jcN79266)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

