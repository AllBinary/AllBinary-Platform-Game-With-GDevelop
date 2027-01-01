# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPhysicsJoints
extends JObject

const jinterfaces_GDPhysicsJoints = " "
const jclassname_GDPhysicsJoints = "org.allbinary.game.canvas.GDPhysicsJoints"

func jfields_GDPhysicsJoints():
    return self

func jinit_GDPhysicsJoints_0():
    super.jinit_JObject_0()
    self.jfields_GDPhysicsJoints()
    pass
    return self

static func enabled_1(value):
    var jcN128109 = J.s_equalsIgnoreCase_1("yes", value)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((jcN128109 or J.s_equals_1("1", value)) or Boolean.parseBoolean_1(value))

static func angle_1(degrees):
    return J.jtofloat(Math.toRadians_1(degrees))

static func axis_2(owner, degrees):
    var angle = (Math.toRadians_1(degrees) - float(owner.getAngle_0()))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return Vec2.of_2(J.jtofloat(Math.cos_1(angle)), J.jtofloat(Math.sin_1(angle)))

static func position_3(action, index, scale):
    var jcN128609 = action.n_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN128602 = J.jtofloat(J.jtofloat(jcN128609) / scale)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN128657 = action.n_1((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN128650 = J.jtofloat(J.jtofloat(jcN128657) / scale)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return Vec2.of_2(jcN128602, jcN128650)

static func create_5(type, a, b, data, scale):
    var first = GDPhysicsJoints.position_3(data, 2, scale)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var second = GDPhysicsJoints.position_3(data, 5, scale)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var localA = a.getLocalPoint_1(first)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var localB = b.getLocalPoint_1(second)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var result = null
    if J.s_equals_1("Physics2::AddDistanceJoint", type):
        var distance = DistanceJointDef.new().jinit_DistanceJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        distance.initialize_4(a, b, first, second)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((data.n_1(7) > 0.0)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN133072 = data.n_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN133065 = J.jtofloat(J.jtofloat(jcN133072) / scale)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            distance.length = J.jd2i(jcN133065)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN133161 = data.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        distance.frequencyHz = J.jtofloat(Math.max_2(0, jcN133161))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN133230 = data.p_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN133223 = J.s_length_0(jcN133230)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        distance.dampingRatio = (float(1) if (jcN133223 == 0) else J.jtofloat(Math.max_2(0, data.n_1(9))))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = distance
    elif J.s_equals_1("Physics2::AddRevoluteJointBetweenTwoBodies", type):
        var pivot = RevoluteJointDef.new().jinit_RevoluteJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.localAnchorA.set_1(localA)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.localAnchorB.set_1(localB)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132427 = data.p_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132410 = GDPhysicsJoints.enabled_1(jcN132427)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.enableLimit = jcN132410
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132494 = data.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132477 = GDPhysicsJoints.angle_1(jcN132494)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.referenceAngle = jcN132477
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132561 = data.n_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132544 = GDPhysicsJoints.angle_1(jcN132561)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.lowerAngle = jcN132544
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132628 = data.n_1(10)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132611 = GDPhysicsJoints.angle_1(jcN132628)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.upperAngle = jcN132611
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132695 = data.p_1(11)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132678 = GDPhysicsJoints.enabled_1(jcN132695)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.enableMotor = jcN132678
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132762 = data.n_1(12)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132745 = GDPhysicsJoints.angle_1(jcN132762)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.motorSpeed = jcN132745
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132836 = data.n_1(13)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pivot.maxMotorTorque = J.jtofloat(Math.max_2(0, jcN132836))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = pivot
    elif J.s_equals_1("Physics2::AddPrismaticJoint", type):
        var slider = PrismaticJointDef.new().jinit_PrismaticJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.localAnchorA.set_1(localA)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.localAnchorB.set_1(localB)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jrN131672 = slider.localAxisA
        var jcN131715 = data.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131690 = GDPhysicsJoints.axis_2(a, jcN131715)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        jrN131672.set_1(jcN131690)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131783 = data.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131766 = GDPhysicsJoints.angle_1(jcN131783)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.referenceAngle = jcN131766
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131850 = data.p_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131833 = GDPhysicsJoints.enabled_1(jcN131850)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.enableLimit = jcN131833
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131907 = data.n_1(10)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131900 = J.jtofloat(J.jtofloat(jcN131907) / scale)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.lowerTranslation = jcN131900
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131976 = data.n_1(11)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131969 = J.jtofloat(J.jtofloat(jcN131976) / scale)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.upperTranslation = jcN131969
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132055 = data.p_1(12)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132038 = GDPhysicsJoints.enabled_1(jcN132055)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.enableMotor = jcN132038
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132112 = data.n_1(13)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132105 = J.jtofloat(J.jtofloat(jcN132112) / scale)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.motorSpeed = jcN132105
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN132198 = data.n_1(14)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        slider.maxMotorForce = J.jtofloat(Math.max_2(0, jcN132198))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = slider
    elif J.s_equals_1("Physics2::AddPulleyJoint", type):
        var pulley = PulleyJointDef.new().jinit_PulleyJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var ratio = J.jtofloat(data.n_1(13))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131151 = GDPhysicsJoints.position_3(data, 7, scale)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN131190 = GDPhysicsJoints.position_3(data, 9, scale)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        pulley.initialize_7(a, b, jcN131151, jcN131190, first, second, (ratio if (ratio > 0.0) else float(1)))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((data.n_1(11) > 0.0)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN131351 = data.n_1(11)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN131344 = J.jtofloat(J.jtofloat(jcN131351) / scale)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            pulley.lengthA = jcN131344
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((data.n_1(12) > 0.0)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN131463 = data.n_1(12)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN131456 = J.jtofloat(J.jtofloat(jcN131463) / scale)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            pulley.lengthB = jcN131456
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = pulley
    elif J.s_equals_1("Physics2::AddWheelJoint", type):
        var wheel = WheelJointDef.new().jinit_WheelJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.localAnchorA.set_1(localA)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.localAnchorB.set_1(localB)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jrN130516 = wheel.localAxisA
        var jcN130559 = data.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130534 = GDPhysicsJoints.axis_2(a, jcN130559)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        jrN130516.set_1(jcN130534)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130617 = data.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.frequencyHz = (J.jtofloat(data.n_1(8)) if (jcN130617 > 0.0) else float(1))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130730 = data.n_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.dampingRatio = J.jtofloat(Math.max_2(0, jcN130730))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130802 = data.p_1(10)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130785 = GDPhysicsJoints.enabled_1(jcN130802)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.enableMotor = jcN130785
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130869 = data.n_1(11)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130852 = GDPhysicsJoints.angle_1(jcN130869)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.motorSpeed = jcN130852
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130943 = data.n_1(12)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        wheel.maxMotorTorque = J.jtofloat(Math.max_2(0, jcN130943))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = wheel
    elif J.s_equals_1("Physics2::AddWeldJoint", type):
        var weld = WeldJointDef.new().jinit_WeldJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        weld.localAnchorA.set_1(localA)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        weld.localAnchorB.set_1(localB)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130147 = data.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130130 = GDPhysicsJoints.angle_1(jcN130147)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        weld.referenceAngle = jcN130130
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130204 = data.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        weld.frequencyHz = (J.jtofloat(data.n_1(8)) if (jcN130204 > 0.0) else float(1))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN130317 = data.n_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        weld.dampingRatio = J.jtofloat(Math.max_2(0, jcN130317))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = weld
    elif J.s_equals_1("Physics2::AddRopeJoint", type):
        var rope = RopeJointDef.new().jinit_RopeJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        rope.localAnchorA.set_1(localA)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        rope.localAnchorB.set_1(localB)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN129840 = data.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        rope.maxLength = (J.jtofloat(J.jtofloat(data.n_1(7)) / scale) if (jcN129840 > 0.0) else float(second.sub_1(first).length_0()))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = rope
    elif J.s_equals_1("Physics2::AddFrictionJoint", type):
        var friction = FrictionJointDef.new().jinit_FrictionJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        friction.localAnchorA.set_1(localA)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        friction.localAnchorB.set_1(localB)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN129542 = data.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        friction.maxForce = J.jtofloat(Math.max_2(0, jcN129542))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN129621 = data.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        friction.maxTorque = J.jtofloat(Math.max_2(0, jcN129621))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        result = friction
    else:
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(type))
        return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    result.bodyA = a
    result.bodyB = b
    var jcN133475 = data.parameterCount_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN133454 = data.p_1((((int(jcN133475 - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN133437 = GDPhysicsJoints.enabled_1(jcN133454)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    result.collideConnected = jcN133437
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return result

