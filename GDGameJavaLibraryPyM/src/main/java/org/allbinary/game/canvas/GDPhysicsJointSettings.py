# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings:
    

    @staticmethod
    def axisAngle(axis: Vec2) -> float:
        from org.jbox2d.common.Vec2 import Vec2
        return math.degrees(math.atan2(axis.y, axis.x))
    

    @staticmethod
    def id(joints: HashMap[int, Joint], joint: Joint) -> int:
        from java.util.HashMap import HashMap
        from org.jbox2d.dynamics.joints.Joint import Joint
        for key in joints.keySet():
            if joint is joints.get(key):
                return key
        return 0
    

    @staticmethod
    def read(joints: HashMap[int, Joint], joint: Joint, property: str, scale: float, inverseDt: float) -> float:
        from java.util.HashMap import HashMap
        from org.jbox2d.dynamics.joints.Joint import Joint
        from org.jbox2d.dynamics.joints.DistanceJoint import DistanceJoint
        from org.jbox2d.dynamics.joints.FrictionJoint import FrictionJoint
        from org.jbox2d.dynamics.joints.GearJoint import GearJoint
        from org.jbox2d.dynamics.joints.MouseJoint import MouseJoint
        from org.jbox2d.dynamics.joints.PrismaticJoint import PrismaticJoint
        from org.jbox2d.dynamics.joints.PulleyJoint import PulleyJoint
        from org.jbox2d.dynamics.joints.RevoluteJoint import RevoluteJoint
        from org.jbox2d.dynamics.joints.RopeJoint import RopeJoint
        from org.jbox2d.dynamics.joints.WeldJoint import WeldJoint
        from org.jbox2d.dynamics.joints.WheelJoint import WheelJoint
        if isinstance(joint, DistanceJoint):
            current: DistanceJoint = joint
            switch_value = property
            if switch_value in ("DistanceJointDampingRatio",):
                    return current.getDampingRatio()
            elif switch_value in ("DistanceJointFrequency",):
                    return current.getFrequency()
            elif switch_value in ("DistanceJointLength",):
                    return current.getLength() * scale
            else:
                    return 0.0
        if isinstance(joint, RevoluteJoint):
            current: RevoluteJoint = joint
            switch_value = property
            if switch_value in ("RevoluteJointReferenceAngle",):
                    return math.degrees(current.getReferenceAngle())
            elif switch_value in ("RevoluteJointAngle",):
                    return math.degrees(current.getJointAngle())
            elif switch_value in ("RevoluteJointSpeed",):
                    return math.degrees(current.getJointSpeed())
            elif switch_value in ("RevoluteJointMinAngle",):
                    return math.degrees(current.getLowerLimit())
            elif switch_value in ("RevoluteJointMaxAngle",):
                    return math.degrees(current.getUpperLimit())
            elif switch_value in ("RevoluteJointMaxMotorTorque",):
                    return current.getMaxMotorTorque()
            elif switch_value in ("RevoluteJointMotorTorque",):
                    return current.getMotorTorque(inverseDt)
            elif switch_value in ("RevoluteJointMotorSpeed",):
                    return math.degrees(current.getMotorSpeed())
            elif switch_value in ("RevoluteJointMotorEnabled",):
                    return float((1 if java_predicate(current, "isMotorEnabled") else 0))
            elif switch_value in ("RevoluteJointLimitsEnabled",):
                    return float((1 if java_predicate(current, "isLimitEnabled") else 0))
            else:
                    return 0.0
        if isinstance(joint, PrismaticJoint):
            current: PrismaticJoint = joint
            switch_value = property
            if switch_value in ("PrismaticJointAxisAngle",):
                    return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            elif switch_value in ("PrismaticJointSpeed",):
                    return current.getJointSpeed() * scale
            elif switch_value in ("PrismaticJointTranslation",):
                    return current.getJointTranslation() * scale
            elif switch_value in ("PrismaticJointReferenceAngle",):
                    return math.degrees(current.getReferenceAngle())
            elif switch_value in ("PrismaticJointMinTranslation",):
                    return current.getLowerLimit() * scale
            elif switch_value in ("PrismaticJointMaxTranslation",):
                    return current.getUpperLimit() * scale
            elif switch_value in ("PrismaticJointMotorForce",):
                    return current.getMotorForce(inverseDt)
            elif switch_value in ("PrismaticJointMotorSpeed",):
                    return current.getMotorSpeed() * scale
            elif switch_value in ("PrismaticJointMaxMotorForce",):
                    return current.getMaxMotorForce()
            elif switch_value in ("PrismaticJointMotorEnabled",):
                    return float((1 if java_predicate(current, "isMotorEnabled") else 0))
            elif switch_value in ("PrismaticJointLimitsEnabled",):
                    return float((1 if java_predicate(current, "isLimitEnabled") else 0))
            else:
                    return 0.0
        if isinstance(joint, PulleyJoint):
            current: PulleyJoint = joint
            switch_value = property
            if switch_value in ("PulleyJointFirstLength",):
                    return current.getLengthA() * scale
            elif switch_value in ("PulleyJointSecondLength",):
                    return current.getLengthB() * scale
            elif switch_value in ("PulleyJointFirstGroundAnchorX",):
                    return current.getGroundAnchorA().x * scale
            elif switch_value in ("PulleyJointFirstGroundAnchorY",):
                    return current.getGroundAnchorA().y * scale
            elif switch_value in ("PulleyJointSecondGroundAnchorX",):
                    return current.getGroundAnchorB().x * scale
            elif switch_value in ("PulleyJointSecondGroundAnchorY",):
                    return current.getGroundAnchorB().y * scale
            elif switch_value in ("PulleyJointRatio",):
                    return current.getRatio()
            else:
                    return 0.0
        if isinstance(joint, GearJoint):
            current: GearJoint = joint
            switch_value = property
            if switch_value in ("GearJointRatio",):
                    return current.getRatio()
            elif switch_value in ("GearJointFirstJoint",):
                    return float(GDPhysicsJointSettings.id(joints, current.getJoint1()))
            elif switch_value in ("GearJointSecondJoint",):
                    return float(GDPhysicsJointSettings.id(joints, current.getJoint2()))
            else:
                    return 0.0
        if isinstance(joint, MouseJoint):
            current: MouseJoint = joint
            switch_value = property
            if switch_value in ("MouseJointTargetX",):
                    return current.getTarget().x * scale
            elif switch_value in ("MouseJointTargetY",):
                    return current.getTarget().y * scale
            elif switch_value in ("MouseJointMaxForce",):
                    return current.getMaxForce()
            elif switch_value in ("MouseJointFrequency",):
                    return current.getFrequency()
            elif switch_value in ("MouseJointDampingRatio",):
                    return current.getDampingRatio()
            else:
                    return 0.0
        if isinstance(joint, WheelJoint):
            current: WheelJoint = joint
            switch_value = property
            if switch_value in ("WheelJointAxisAngle",):
                    return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            elif switch_value in ("WheelJointTranslation",):
                    return current.getJointTranslation() * scale
            elif switch_value in ("WheelJointSpeed",):
                    return math.degrees(current.getJointSpeed())
            elif switch_value in ("WheelJointMaxMotorTorque",):
                    return current.getMaxMotorTorque()
            elif switch_value in ("WheelJointMotorTorque",):
                    return current.getMotorTorque(inverseDt)
            elif switch_value in ("WheelJointMotorSpeed",):
                    return math.degrees(current.getMotorSpeed())
            elif switch_value in ("WheelJointFrequency",):
                    return current.getSpringFrequencyHz()
            elif switch_value in ("WheelJointDampingRatio",):
                    return current.getSpringDampingRatio()
            elif switch_value in ("WheelJointMotorEnabled",):
                    return float((1 if java_predicate(current, "isMotorEnabled") else 0))
            else:
                    return 0.0
        if isinstance(joint, FrictionJoint):
            current: FrictionJoint = joint
            switch_value = property
            if switch_value in ("FrictionJointMaxForce",):
                    return current.getMaxForce()
            elif switch_value in ("FrictionJointMaxTorque",):
                    return current.getMaxTorque()
            else:
                    return 0.0
        if isinstance(joint, RopeJoint):
            current: RopeJoint = joint
            switch_value = property
            if switch_value in ("RopeJointMaxLength",):
                    return current.getMaxLength() * scale
            else:
                    return 0.0
        if isinstance(joint, WeldJoint):
            current: WeldJoint = joint
            switch_value = property
            if switch_value in ("WeldJointReferenceAngle",):
                    return math.degrees(current.getReferenceAngle())
            elif switch_value in ("WeldJointFrequency",):
                    return current.getFrequency()
            elif switch_value in ("WeldJointDampingRatio",):
                    return current.getDampingRatio()
            else:
                    return 0.0
        return 0.0
    

    @staticmethod
    def update(joint: Joint, property: str, value: float, scale: float) -> None:
        from org.jbox2d.dynamics.joints.Joint import Joint
        from org.jbox2d.dynamics.joints.DistanceJoint import DistanceJoint
        from org.jbox2d.dynamics.joints.FrictionJoint import FrictionJoint
        from org.jbox2d.dynamics.joints.GearJoint import GearJoint
        from org.jbox2d.dynamics.joints.MouseJoint import MouseJoint
        from org.jbox2d.dynamics.joints.PrismaticJoint import PrismaticJoint
        from org.jbox2d.dynamics.joints.RevoluteJoint import RevoluteJoint
        from org.jbox2d.dynamics.joints.RopeJoint import RopeJoint
        from org.jbox2d.dynamics.joints.WeldJoint import WeldJoint
        from org.jbox2d.dynamics.joints.WheelJoint import WheelJoint
        if not (Double.isFinite(value)):
            return
        v: float = value
        if isinstance(joint, DistanceJoint):
            target: DistanceJoint = joint
            if java_equals(property, "DistanceJointLength") and v > 0.0:
                target.setLength((v / scale if scale else java_fdiv(v, scale)))
            elif java_equals(property, "DistanceJointFrequency") and v >= 0.0:
                target.setFrequency(v)
            elif java_equals(property, "DistanceJointDampingRatio") and v >= 0.0:
                target.setDampingRatio(v)
        elif isinstance(joint, RevoluteJoint):
            target: RevoluteJoint = joint
            if java_equals(property, "RevoluteJointMaxMotorTorque") and v >= 0.0:
                target.setMaxMotorTorque(v)
            elif java_equals(property, "RevoluteJointMotorSpeed"):
                target.setMotorSpeed(math.radians(value))
        elif isinstance(joint, PrismaticJoint):
            target: PrismaticJoint = joint
            if java_equals(property, "PrismaticJointMaxMotorForce") and v >= 0.0:
                target.setMaxMotorForce(v)
            elif java_equals(property, "PrismaticJointMotorSpeed"):
                target.setMotorSpeed((v / scale if scale else java_fdiv(v, scale)))
        elif isinstance(joint, MouseJoint):
            target: MouseJoint = joint
            if java_equals(property, "MouseJointFrequency") and v >= 0.0:
                target.setFrequency(v)
            elif java_equals(property, "MouseJointDampingRatio") and v >= 0.0:
                target.setDampingRatio(v)
            elif java_equals(property, "MouseJointMaxForce") and v >= 0.0:
                target.setMaxForce(v)
        elif isinstance(joint, WheelJoint):
            target: WheelJoint = joint
            if java_equals(property, "WheelJointFrequency") and v >= 0.0:
                target.setSpringFrequencyHz(v)
            elif java_equals(property, "WheelJointDampingRatio") and v >= 0.0:
                target.setSpringDampingRatio(v)
            elif java_equals(property, "WheelJointMaxMotorTorque") and v >= 0.0:
                target.setMaxMotorTorque(v)
            elif java_equals(property, "WheelJointMotorSpeed"):
                target.setMotorSpeed(math.radians(value))
        elif isinstance(joint, WeldJoint):
            target: WeldJoint = joint
            if java_equals(property, "WeldJointFrequency") and v >= 0.0:
                target.setFrequency(v)
            elif java_equals(property, "WeldJointDampingRatio") and v >= 0.0:
                target.setDampingRatio(v)
        elif isinstance(joint, FrictionJoint):
            target: FrictionJoint = joint
            if java_equals(property, "FrictionJointMaxTorque") and v >= 0.0:
                target.setMaxTorque(v)
            elif java_equals(property, "FrictionJointMaxForce") and v >= 0.0:
                target.setMaxForce(v)
        elif isinstance(joint, GearJoint) and java_equals(property, "GearJointRatio"):
            (joint).setRatio(v)
        elif isinstance(joint, RopeJoint) and java_equals(property, "RopeJointMaxLength") and v > 0.0:
            (joint).setMaxLength((v / scale if scale else java_fdiv(v, scale)))
# from java.util.HashMap import HashMap
# from org.jbox2d.common.Vec2 import Vec2
# from org.jbox2d.dynamics.joints.Joint import Joint
# from org.jbox2d.dynamics.joints.DistanceJoint import DistanceJoint
# from org.jbox2d.dynamics.joints.FrictionJoint import FrictionJoint
# from org.jbox2d.dynamics.joints.GearJoint import GearJoint
# from org.jbox2d.dynamics.joints.MouseJoint import MouseJoint
# from org.jbox2d.dynamics.joints.PrismaticJoint import PrismaticJoint
# from org.jbox2d.dynamics.joints.PulleyJoint import PulleyJoint
# from org.jbox2d.dynamics.joints.RevoluteJoint import RevoluteJoint
# from org.jbox2d.dynamics.joints.RopeJoint import RopeJoint
# from org.jbox2d.dynamics.joints.WeldJoint import WeldJoint
# from org.jbox2d.dynamics.joints.WheelJoint import WheelJoint


