# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK


# Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints:
    

    def __init__(self) -> None:
        pass
    

    @staticmethod
    def enabled(value: str) -> bool:
        return ("yes".lower() == str(value).lower()) or java_equals("1", value) or (str(value).lower() == "true")
    

    @staticmethod
    def angle(degrees: float) -> float:
        return math.radians(degrees)
    

    @staticmethod
    def axis(owner: Body, degrees: float) -> Vec2:
        from org.jbox2d.common.Vec2 import Vec2
        from org.jbox2d.dynamics.Body import Body
        angle: float = math.radians(degrees) - owner.getAngle()
        return Vec2(math.cos(angle), math.sin(angle))
    

    # throws Exception
    @staticmethod
    def position(action: GDInstruction, index: int, scale: float) -> Vec2:
        from org.jbox2d.common.Vec2 import Vec2
        return Vec2((float(action.n(index)) / scale if scale else java_fdiv(float(action.n(index)), scale)), (float(action.n((_jw if (_jw := index + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) / scale if scale else java_fdiv(float(action.n((_jw if (_jw := index + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), scale)))
    

    # throws Exception
    @staticmethod
    def create(type_: str, a: Body, b: Body, data: GDInstruction, scale: float) -> JointDef:
        from org.jbox2d.common.Vec2 import Vec2
        from org.jbox2d.dynamics.Body import Body
        from org.jbox2d.dynamics.joints.DistanceJointDef import DistanceJointDef
        from org.jbox2d.dynamics.joints.FrictionJointDef import FrictionJointDef
        from org.jbox2d.dynamics.joints.JointDef import JointDef
        from org.jbox2d.dynamics.joints.PrismaticJointDef import PrismaticJointDef
        from org.jbox2d.dynamics.joints.PulleyJointDef import PulleyJointDef
        from org.jbox2d.dynamics.joints.RevoluteJointDef import RevoluteJointDef
        from org.jbox2d.dynamics.joints.RopeJointDef import RopeJointDef
        from org.jbox2d.dynamics.joints.WeldJointDef import WeldJointDef
        from org.jbox2d.dynamics.joints.WheelJointDef import WheelJointDef
        first: Vec2 = GDPhysicsJoints.position(data, 2, scale)
        second: Vec2 = GDPhysicsJoints.position(data, 5, scale)
        localA: Vec2 = a.getLocalPoint(first)
        localB: Vec2 = b.getLocalPoint(second)
        result: JointDef = None
        switch_value = type_
        try:
            if switch_value in ("Physics2::AddDistanceJoint",):
                    distance: DistanceJointDef = DistanceJointDef()
                    distance.initialize(a, b, first, second)
                    if data.n(7) > 0:
                        distance.length = java_d2i((float(data.n(7)) / scale if scale else java_fdiv(float(data.n(7)), scale)))
                    distance.frequencyHz = float(max(0, data.n(8)))
                    distance.dampingRatio = (1 if java_predicate(data.p(9), "isEmpty") else float(max(0, data.n(9))))
                    result = distance
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddRevoluteJointBetweenTwoBodies",):
                    pivot: RevoluteJointDef = RevoluteJointDef()
                    pivot.localAnchorA.set(localA)
                    pivot.localAnchorB.set(localB)
                    pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7))
                    pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8))
                    pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9))
                    pivot.upperAngle = GDPhysicsJoints.angle(data.n(10))
                    pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11))
                    pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12))
                    pivot.maxMotorTorque = float(max(0, data.n(13)))
                    result = pivot
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddPrismaticJoint",):
                    slider: PrismaticJointDef = PrismaticJointDef()
                    slider.localAnchorA.set(localA)
                    slider.localAnchorB.set(localB)
                    slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
                    slider.referenceAngle = GDPhysicsJoints.angle(data.n(8))
                    slider.enableLimit = GDPhysicsJoints.enabled(data.p(9))
                    slider.lowerTranslation = (float(data.n(10)) / scale if scale else java_fdiv(float(data.n(10)), scale))
                    slider.upperTranslation = (float(data.n(11)) / scale if scale else java_fdiv(float(data.n(11)), scale))
                    slider.enableMotor = GDPhysicsJoints.enabled(data.p(12))
                    slider.motorSpeed = (float(data.n(13)) / scale if scale else java_fdiv(float(data.n(13)), scale))
                    slider.maxMotorForce = float(max(0, data.n(14)))
                    result = slider
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddPulleyJoint",):
                    pulley: PulleyJointDef = PulleyJointDef()
                    ratio: float = float(data.n(13))
                    pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio if ratio > 0.0 else 1))
                    if data.n(11) > 0:
                        pulley.lengthA = (float(data.n(11)) / scale if scale else java_fdiv(float(data.n(11)), scale))
                    if data.n(12) > 0:
                        pulley.lengthB = (float(data.n(12)) / scale if scale else java_fdiv(float(data.n(12)), scale))
                    result = pulley
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddWheelJoint",):
                    wheel: WheelJointDef = WheelJointDef()
                    wheel.localAnchorA.set(localA)
                    wheel.localAnchorB.set(localB)
                    wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
                    wheel.frequencyHz = (float(data.n(8)) if data.n(8) > 0 else 1)
                    wheel.dampingRatio = float(max(0, data.n(9)))
                    wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10))
                    wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11))
                    wheel.maxMotorTorque = float(max(0, data.n(12)))
                    result = wheel
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddWeldJoint",):
                    weld: WeldJointDef = WeldJointDef()
                    weld.localAnchorA.set(localA)
                    weld.localAnchorB.set(localB)
                    weld.referenceAngle = GDPhysicsJoints.angle(data.n(7))
                    weld.frequencyHz = (float(data.n(8)) if data.n(8) > 0 else 1)
                    weld.dampingRatio = float(max(0, data.n(9)))
                    result = weld
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddRopeJoint",):
                    rope: RopeJointDef = RopeJointDef()
                    rope.localAnchorA.set(localA)
                    rope.localAnchorB.set(localB)
                    rope.maxLength = ((float(data.n(7)) / scale if scale else java_fdiv(float(data.n(7)), scale)) if data.n(7) > 0 else __import__("java.lang.JavaRuntimeStatic", fromlist=["java_length"]).java_length(second.sub(first)))
                    result = rope
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddFrictionJoint",):
                    friction: FrictionJointDef = FrictionJointDef()
                    friction.localAnchorA.set(localA)
                    friction.localAnchorB.set(localB)
                    friction.maxForce = float(max(0, data.n(7)))
                    friction.maxTorque = float(max(0, data.n(8)))
                    result = friction
                    raise JAVA_SWITCH_BREAK
            else:
                    raise ValueError(type_)
        except JavaSwitchBreak:
            pass
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2))
        return result
# from org.jbox2d.common.Vec2 import Vec2
# from org.jbox2d.dynamics.Body import Body
# from org.jbox2d.dynamics.joints.DistanceJointDef import DistanceJointDef
# from org.jbox2d.dynamics.joints.FrictionJointDef import FrictionJointDef
# from org.jbox2d.dynamics.joints.JointDef import JointDef
# from org.jbox2d.dynamics.joints.PrismaticJointDef import PrismaticJointDef
# from org.jbox2d.dynamics.joints.PulleyJointDef import PulleyJointDef
# from org.jbox2d.dynamics.joints.RevoluteJointDef import RevoluteJointDef
# from org.jbox2d.dynamics.joints.RopeJointDef import RopeJointDef
# from org.jbox2d.dynamics.joints.WeldJointDef import WeldJointDef
# from org.jbox2d.dynamics.joints.WheelJointDef import WheelJointDef


