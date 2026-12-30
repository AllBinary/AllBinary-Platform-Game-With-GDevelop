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
            if java_equals("DistanceJointDampingRatio", property):
                return current.getDampingRatio()
            if java_equals("DistanceJointFrequency", property):
                return current.getFrequency()
            if java_equals("DistanceJointLength", property):
                return current.getLength() * scale
            return 0.0
        if isinstance(joint, RevoluteJoint):
            current: RevoluteJoint = joint
            if java_equals("RevoluteJointReferenceAngle", property):
                return math.degrees(current.getReferenceAngle())
            if java_equals("RevoluteJointAngle", property):
                return math.degrees(current.getJointAngle())
            if java_equals("RevoluteJointSpeed", property):
                return math.degrees(current.getJointSpeed())
            if java_equals("RevoluteJointMinAngle", property):
                return math.degrees(current.getLowerLimit())
            if java_equals("RevoluteJointMaxAngle", property):
                return math.degrees(current.getUpperLimit())
            if java_equals("RevoluteJointMaxMotorTorque", property):
                return current.getMaxMotorTorque()
            if java_equals("RevoluteJointMotorTorque", property):
                return current.getMotorTorque(inverseDt)
            if java_equals("RevoluteJointMotorSpeed", property):
                return math.degrees(current.getMotorSpeed())
            if java_equals("RevoluteJointMotorEnabled", property):
                return float((1 if java_predicate(current, "isMotorEnabled") else 0))
            if java_equals("RevoluteJointLimitsEnabled", property):
                return float((1 if java_predicate(current, "isLimitEnabled") else 0))
            return 0.0
        if isinstance(joint, PrismaticJoint):
            current: PrismaticJoint = joint
            if java_equals("PrismaticJointAxisAngle", property):
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            if java_equals("PrismaticJointSpeed", property):
                return current.getJointSpeed() * scale
            if java_equals("PrismaticJointTranslation", property):
                return current.getJointTranslation() * scale
            if java_equals("PrismaticJointReferenceAngle", property):
                return math.degrees(current.getReferenceAngle())
            if java_equals("PrismaticJointMinTranslation", property):
                return current.getLowerLimit() * scale
            if java_equals("PrismaticJointMaxTranslation", property):
                return current.getUpperLimit() * scale
            if java_equals("PrismaticJointMotorForce", property):
                return current.getMotorForce(inverseDt)
            if java_equals("PrismaticJointMotorSpeed", property):
                return current.getMotorSpeed() * scale
            if java_equals("PrismaticJointMaxMotorForce", property):
                return current.getMaxMotorForce()
            if java_equals("PrismaticJointMotorEnabled", property):
                return float((1 if java_predicate(current, "isMotorEnabled") else 0))
            if java_equals("PrismaticJointLimitsEnabled", property):
                return float((1 if java_predicate(current, "isLimitEnabled") else 0))
            return 0.0
        if isinstance(joint, PulleyJoint):
            current: PulleyJoint = joint
            if java_equals("PulleyJointFirstLength", property):
                return current.getLengthA() * scale
            if java_equals("PulleyJointSecondLength", property):
                return current.getLengthB() * scale
            if java_equals("PulleyJointFirstGroundAnchorX", property):
                return current.getGroundAnchorA().x * scale
            if java_equals("PulleyJointFirstGroundAnchorY", property):
                return current.getGroundAnchorA().y * scale
            if java_equals("PulleyJointSecondGroundAnchorX", property):
                return current.getGroundAnchorB().x * scale
            if java_equals("PulleyJointSecondGroundAnchorY", property):
                return current.getGroundAnchorB().y * scale
            if java_equals("PulleyJointRatio", property):
                return current.getRatio()
            return 0.0
        if isinstance(joint, GearJoint):
            current: GearJoint = joint
            if java_equals("GearJointRatio", property):
                return current.getRatio()
            if java_equals("GearJointFirstJoint", property):
                return float(GDPhysicsJointSettings.id(joints, current.getJoint1()))
            if java_equals("GearJointSecondJoint", property):
                return float(GDPhysicsJointSettings.id(joints, current.getJoint2()))
            return 0.0
        if isinstance(joint, MouseJoint):
            current: MouseJoint = joint
            if java_equals("MouseJointTargetX", property):
                return current.getTarget().x * scale
            if java_equals("MouseJointTargetY", property):
                return current.getTarget().y * scale
            if java_equals("MouseJointMaxForce", property):
                return current.getMaxForce()
            if java_equals("MouseJointFrequency", property):
                return current.getFrequency()
            if java_equals("MouseJointDampingRatio", property):
                return current.getDampingRatio()
            return 0.0
        if isinstance(joint, WheelJoint):
            current: WheelJoint = joint
            if java_equals("WheelJointAxisAngle", property):
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            if java_equals("WheelJointTranslation", property):
                return current.getJointTranslation() * scale
            if java_equals("WheelJointSpeed", property):
                return math.degrees(current.getJointSpeed())
            if java_equals("WheelJointMaxMotorTorque", property):
                return current.getMaxMotorTorque()
            if java_equals("WheelJointMotorTorque", property):
                return current.getMotorTorque(inverseDt)
            if java_equals("WheelJointMotorSpeed", property):
                return math.degrees(current.getMotorSpeed())
            if java_equals("WheelJointFrequency", property):
                return current.getSpringFrequencyHz()
            if java_equals("WheelJointDampingRatio", property):
                return current.getSpringDampingRatio()
            if java_equals("WheelJointMotorEnabled", property):
                return float((1 if java_predicate(current, "isMotorEnabled") else 0))
            return 0.0
        if isinstance(joint, FrictionJoint):
            current: FrictionJoint = joint
            if java_equals("FrictionJointMaxForce", property):
                return current.getMaxForce()
            if java_equals("FrictionJointMaxTorque", property):
                return current.getMaxTorque()
            return 0.0
        if isinstance(joint, RopeJoint):
            current: RopeJoint = joint
            if java_equals("RopeJointMaxLength", property):
                return current.getMaxLength() * scale
            return 0.0
        if isinstance(joint, WeldJoint):
            current: WeldJoint = joint
            if java_equals("WeldJointReferenceAngle", property):
                return math.degrees(current.getReferenceAngle())
            if java_equals("WeldJointFrequency", property):
                return current.getFrequency()
            if java_equals("WeldJointDampingRatio", property):
                return current.getDampingRatio()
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
        if math.isnan(value) or math.isinf(value):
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


