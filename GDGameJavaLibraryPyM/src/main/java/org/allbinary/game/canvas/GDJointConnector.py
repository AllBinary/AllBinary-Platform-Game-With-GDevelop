# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK


# Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector:
    ID: str = "JointID"
    WELD_FREQUENCY: float = 30.0
    WELD_DAMPING: float = 1.0

    def _init_fields(self) -> None:
        if "joint" not in vars(self): self.joint: int = 0
        if "distance" not in vars(self): self.distance: float = 0.0
        if "frequency" not in vars(self): self.frequency: float = 0.0
        if "damping" not in vars(self): self.damping: float = 0.0
        if "breakingForce" not in vars(self): self.breakingForce: float = 0.0
        if "motor" not in vars(self): self.motor: bool = False
        if "speed" not in vars(self): self.speed: float = 0.0
        if "torque" not in vars(self): self.torque: float = 0.0
        if "limits" not in vars(self): self.limits: bool = False
        if "lower" not in vars(self): self.lower: float = 0.0
        if "upper" not in vars(self): self.upper: float = 0.0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def configure(self, distance: float, frequency: float, damping: float, breakingForce: float, motor: bool, speed: float, torque: float, limits: bool, lower: float, upper: float) -> None:
        self.distance = distance
        self.frequency = frequency
        self.damping = damping
        self.breakingForce = breakingForce
        self.motor = motor
        self.speed = speed
        self.torque = torque
        self.limits = limits
        self.lower = lower
        self.upper = upper
    

    @staticmethod
    def contains(area: GDObject, point: GDObject) -> bool:
        from org.allbinary.game.layout.GDObject import GDObject
        angle: float = math.radians(area.Angle())
        cos: float = math.cos(angle)
        sin: float = math.sin(angle)
        dx: float = point.CenterX() - area.CenterX()
        dy: float = point.CenterY() - area.CenterY()
        return abs(dx * cos + dy * sin) <= float(area.width) * 0.5 and abs(dy * cos - dx * sin) <= float(area.height) * 0.5
    

    @staticmethod
    def number(value: float) -> str:
        return java_double_str(value)
    

    # throws Exception
    def create(self, data: GDInstruction, operation: str, marker: GDGameLayer, first: GDGameLayer, second: GDGameLayer, commonAnchor: bool) -> int:
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.util.BasicArrayList import BasicArrayList
        a: GDObject = (marker.gdObject if commonAnchor else first.gdObject)
        b: GDObject = (marker.gdObject if commonAnchor else second.gdObject)
        x1: str = java_str(a.CenterX())
        y1: str = java_str(a.CenterY())
        x2: str = java_str(b.CenterX())
        y2: str = java_str(b.CenterY())
        angle: str = java_str(second.gdObject.Angle() - first.gdObject.Angle())
        args: list[str] = None
        type_: str = None
        switch_value = operation
        try:
            if switch_value in ("CreateRevoluteJoints",):
                    type_ = "Physics2::AddRevoluteJointBetweenTwoBodies"
                    args = ["", "", x1, y1, "", x2, y2, java_str(self.limits), angle, GDJointConnector.number(self.lower), GDJointConnector.number(self.upper), java_str(self.motor), GDJointConnector.number(self.speed), GDJointConnector.number(self.torque), "no", ""]
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CreateWeldJoints",):
                    type_ = "Physics2::AddWeldJoint"
                    args = ["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""]
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CreateDistanceJoints",):
                    type_ = "Physics2::AddDistanceJoint"
                    args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number(self.distance), GDJointConnector.number(self.frequency), GDJointConnector.number(self.damping), "no", ""]
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CreateRopeJoints",):
                    type_ = "Physics2::AddRopeJoint"
                    args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number(self.distance), "no", ""]
                    raise JAVA_SWITCH_BREAK
            else:
                    return 0
        except JavaSwitchBreak:
            pass
        action: GDInstruction = GDInstruction(data.scene, data.game, [None] * (0), type_, False, args)
        return data.state.physics().connect(type_, first, second, action)
    

    # throws Exception
    def connect(self, data: GDInstruction, operation: str, marker: GDGameLayer, bodies: ArrayList[GDGameLayer]) -> None:
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.joint != 0 or java_predicate(marker, "isDestroyed"):
            return
        common: bool = java_equals(operation, "CreateWeldJoints") or java_equals(operation, "CreateRevoluteJoints")
        first: GDGameLayer = marker
        for candidate in bodies:
            if candidate is first or candidate is marker or java_predicate(candidate, "isDestroyed"):
                continue
            if not ((GDJointConnector.contains(candidate.gdObject, marker.gdObject) if common else GDJointConnector.contains(marker.gdObject, candidate.gdObject))):
                continue
            if first is marker:
                first = candidate
                GDInstruction.link(first, marker)
            else:
                self.joint = self.create(data, operation, marker, first, candidate, common)
                if self.joint != 0:
                    GDInstruction.link(candidate, marker)
                    data.variables.set(marker.gdObject, GDJointConnector.ID, self.joint)
                break
    

    # throws Exception
    def update(self, data: GDInstruction, operation: str) -> bool:
        from org.allbinary.game.canvas.GDPhysicsJoints import GDPhysicsJoints
        from org.allbinary.game.canvas.GDPhysicsJoints import GDPhysicsJoints
        switch_value = operation
        try:
            if switch_value in ("SetBreakingForce",):
                    self.breakingForce = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetEnableMotor", "SetMotorEnabled"):
                    self.motor = GDPhysicsJoints.enabled(data.p(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetMotorStrength",):
                    self.torque = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetMotorSpeed",):
                    self.speed = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetEnableAngleLimits",):
                    self.limits = GDPhysicsJoints.enabled(data.p(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetClockwiseAngleLimit",):
                    self.upper = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetCounterClockwiseAngleLimit",):
                    self.lower = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetFrequency",):
                    self.frequency = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetDampingRatio",):
                    self.damping = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetMaxDistance",):
                    self.distance = data.n(2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("BreakJointIfNeeded",):
                    if self.joint > 0 and data.state.physics().reactionForce(self.joint) >= self.breakingForce:
                        data.state.physics().remove(self.joint)
                        self.joint = -1
                    raise JAVA_SWITCH_BREAK
            else:
                    return False
        except JavaSwitchBreak:
            pass
        return True
    

    # throws Exception
    @staticmethod
    def execute(data: GDInstruction, type_: str, picked: list[GDGameLayer], index: int) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        operation: str = java_substring(type_, type_.rfind("::") + 2)
        if operation.startswith("Create"):
            bodies: ArrayList[GDGameLayer] = ArrayList()
            data.collect(data.p(1), bodies)
            data.collect(data.p(3), data.selection)
            for marker in data.selection:
                data.state.jointConnector(marker).connect(data, operation, marker, bodies)
            return True
        data.collect(data.p(0), data.selection)
        if index >= 0:
            return index < data.selection.size() and data.state.jointConnector(data.selection.get(index)).update(data, operation)
        for marker in picked:
            if marker is not None and data.selection.contains(marker):
                return data.state.jointConnector(marker).update(data, operation)
        for marker in data.selection:
            if not (data.state.jointConnector(marker).update(data, operation)):
                return False
        return True
# from java.util.ArrayList import ArrayList
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.util.BasicArrayList import BasicArrayList


