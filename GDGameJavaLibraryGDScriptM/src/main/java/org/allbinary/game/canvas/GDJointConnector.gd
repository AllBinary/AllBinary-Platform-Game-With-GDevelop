# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDJointConnector
extends JObject

const jinterfaces_GDJointConnector = " "
const jclassname_GDJointConnector = "org.allbinary.game.canvas.GDJointConnector"
var joint_pGDJointConnector = 0
var distance_pGDJointConnector = 0.0
var frequency_pGDJointConnector = 0.0
var damping_pGDJointConnector = 0.0
var breakingForce_pGDJointConnector = 0.0
var motor_pGDJointConnector = false
var speed_pGDJointConnector = 0.0
var torque_pGDJointConnector = 0.0
var limits_pGDJointConnector = false
var lower_pGDJointConnector = 0.0
var upper_pGDJointConnector = 0.0
static var ID = "JointID"
static func jget_ID():
    return ID
static func jset_ID(value):
    ID = value
    return value
static var WELD_FREQUENCY = 30.0
static func jget_WELD_FREQUENCY():
    return WELD_FREQUENCY
static func jset_WELD_FREQUENCY(value):
    WELD_FREQUENCY = value
    return value
static var WELD_DAMPING = 1.0
static func jget_WELD_DAMPING():
    return WELD_DAMPING
static func jset_WELD_DAMPING(value):
    WELD_DAMPING = value
    return value

func jfields_GDJointConnector():
    return self

func jinit_GDJointConnector_0():
    super.jinit_JObject_0()
    self.jfields_GDJointConnector()
    return self

func configure_10(distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper):
    self.distance_pGDJointConnector = distance
    self.frequency_pGDJointConnector = frequency
    self.damping_pGDJointConnector = damping
    self.breakingForce_pGDJointConnector = breakingForce
    self.motor_pGDJointConnector = motor
    self.speed_pGDJointConnector = speed
    self.torque_pGDJointConnector = torque
    self.limits_pGDJointConnector = limits
    self.lower_pGDJointConnector = lower
    self.upper_pGDJointConnector = upper

static func contains_2(area, point):
    var jcN121679 = area.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var angle = Math.toRadians_1(float(jcN121679))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cos = Math.cos_1(angle)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var sin = Math.sin_1(angle)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN121845 = point.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dx = float((((int(jcN121845 - area.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN121912 = point.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = float((((int(jcN121912 - area.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((Math.abs_1(((dx * cos) + (dy * sin))) <= (float(area.width) * 0.5)) and (Math.abs_1(((dy * cos) - (dx * sin))) <= (float(area.height) * 0.5)))

static func number_1(value):
    return Double.toString_1(value)

func create_6(data, operation, marker, first, second, commonAnchor):
    var a = (marker.gdObject if commonAnchor else first.gdObject)
    var b = (marker.gdObject if commonAnchor else second.gdObject)
    var jcN122514 = a.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var x1 = Integer.toString_1(jcN122514)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN122583 = a.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var y1 = Integer.toString_1(jcN122583)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN122652 = b.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var x2 = Integer.toString_1(jcN122652)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN122721 = b.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var y2 = Integer.toString_1(jcN122721)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jrN122801 = second.gdObject
    var jcN122794 = jrN122801.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN122818 = first.gdObject.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var angle = Integer.toString_1((((int(jcN122794 - jcN122818) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var args = null
    var type = null
    var jsw0 = operation
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "CreateRevoluteJoints":
            jfall0 = true
            type = "Physics2::AddRevoluteJointBetweenTwoBodies"
            var jcN123057 = Boolean.toString_1(self.limits_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN123095 = GDJointConnector.number_1(self.lower_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN123125 = GDJointConnector.number_1(self.upper_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN123155 = Boolean.toString_1(self.motor_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN123185 = GDJointConnector.number_1(self.speed_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            args = ["", "", x1, y1, "", x2, y2, jcN123057, angle, jcN123095, jcN123125, jcN123155, jcN123185, GDJointConnector.number_1(self.torque_pGDJointConnector), "no", ""]
            if jexc_pending[0] and JThrowable.pending != null: return 0
            break
        if jfall0 or jsw0 == "CreateWeldJoints":
            jfall0 = true
            type = "Physics2::AddWeldJoint"
            var jcN123387 = GDJointConnector.number_1(GDJointConnector.WELD_FREQUENCY)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            args = ["", "", x1, y1, "", x2, y2, angle, jcN123387, GDJointConnector.number_1(GDJointConnector.WELD_DAMPING), "no", ""]
            if jexc_pending[0] and JThrowable.pending != null: return 0
            break
        if jfall0 or jsw0 == "CreateDistanceJoints":
            jfall0 = true
            type = "Physics2::AddDistanceJoint"
            var jcN123595 = GDJointConnector.number_1(self.distance_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN123625 = GDJointConnector.number_1(self.frequency_pGDJointConnector)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            args = ["", "", x1, y1, "", x2, y2, jcN123595, jcN123625, GDJointConnector.number_1(self.damping_pGDJointConnector), "no", ""]
            if jexc_pending[0] and JThrowable.pending != null: return 0
            break
        if jfall0 or jsw0 == "CreateRopeJoints":
            jfall0 = true
            type = "Physics2::AddRopeJoint"
            args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number_1(self.distance_pGDJointConnector), "no", ""]
            if jexc_pending[0] and JThrowable.pending != null: return 0
            break
        if jfall0 or not (jsw0 in ["CreateRevoluteJoints", "CreateWeldJoints", "CreateDistanceJoints", "CreateRopeJoints"]):
            jfall0 = true
            return 0
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var action = GDInstruction.new().jinit_GDInstruction_6(data.scene, data.game, J.jnewarray(0, null), type, false, args)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN124026 = data.state.physics_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN124026.connect_4(type, first, second, action)

func connect_4(data, operation, marker, bodies):
    if (((self.joint_pGDJointConnector != 0) or marker.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN124344 = J.s_equals_1(operation, "CreateWeldJoints")
    if jexc_pending[0] and JThrowable.pending != null: return
    var common = (jcN124344 or J.s_equals_1(operation, "CreateRevoluteJoints"))
    if jexc_pending[0] and JThrowable.pending != null: return
    var first = marker
    for candidate in J.jiterable(bodies):
        if (((J.jsame(candidate, first) or J.jsame(candidate, marker)) or candidate.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not ((GDJointConnector.contains_2(candidate.gdObject, marker.gdObject) if common else GDJointConnector.contains_2(marker.gdObject, candidate.gdObject))))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.jsame(first, marker):
            first = candidate
            GDInstruction.link_2(first, marker)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            var jcN124712 = create_6(data, operation, marker, first, candidate, common)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.joint_pGDJointConnector = jcN124712
            if jexc_pending[0] and JThrowable.pending != null: return
            if (self.joint_pGDJointConnector != 0):
                GDInstruction.link_2(candidate, marker)
                if jexc_pending[0] and JThrowable.pending != null: return
                data.variables.set_3(marker.gdObject, GDJointConnector.ID, self.joint_pGDJointConnector)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func update_2(data, operation):
    var jsw1 = operation
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == "SetBreakingForce":
            jfall1 = true
            var jcN125229 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.breakingForce_pGDJointConnector = jcN125229
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetEnableMotor":
            jfall1 = true
        if jfall1 or jsw1 == "SetMotorEnabled":
            jfall1 = true
            var jcN125321 = data.p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN125304 = GDPhysicsJoints.enabled_1(jcN125321)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.motor_pGDJointConnector = jcN125304
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetMotorStrength":
            jfall1 = true
            var jcN125385 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.torque_pGDJointConnector = jcN125385
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetMotorSpeed":
            jfall1 = true
            var jcN125447 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.speed_pGDJointConnector = jcN125447
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetEnableAngleLimits":
            jfall1 = true
            var jcN125526 = data.p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN125509 = GDPhysicsJoints.enabled_1(jcN125526)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.limits_pGDJointConnector = jcN125509
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetClockwiseAngleLimit":
            jfall1 = true
            var jcN125590 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.upper_pGDJointConnector = jcN125590
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetCounterClockwiseAngleLimit":
            jfall1 = true
            var jcN125652 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.lower_pGDJointConnector = jcN125652
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetFrequency":
            jfall1 = true
            var jcN125714 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.frequency_pGDJointConnector = jcN125714
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetDampingRatio":
            jfall1 = true
            var jcN125776 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.damping_pGDJointConnector = jcN125776
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "SetMaxDistance":
            jfall1 = true
            var jcN125838 = data.n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.distance_pGDJointConnector = jcN125838
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or jsw1 == "BreakJointIfNeeded":
            jfall1 = true
            if (((self.joint_pGDJointConnector > 0) and (data.state.physics_0().reactionForce_1(self.joint_pGDJointConnector) >= self.breakingForce_pGDJointConnector))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN125987 = data.state.physics_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                jcN125987.remove_1(self.joint_pGDJointConnector)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.joint_pGDJointConnector = J.jint(-1)
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall1 or not (jsw1 in ["SetBreakingForce", "SetEnableMotor", "SetMotorEnabled", "SetMotorStrength", "SetMotorSpeed", "SetEnableAngleLimits", "SetClockwiseAngleLimit", "SetCounterClockwiseAngleLimit", "SetFrequency", "SetDampingRatio", "SetMaxDistance", "BreakJointIfNeeded"]):
            jfall1 = true
            return false
        break
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func execute_4(data, type, picked, index):
    var jcN126222 = J.s_lastIndexOf_1(type, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var operation = J.s_substring_1(type, (((int(jcN126222 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(operation, "Create"):
        var bodies = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN126378 = data.p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        data.collect_2(jcN126378, bodies)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN126432 = data.p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        data.collect_2(jcN126432, data.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        for marker in J.jiterable(data.selection):
            var jcN126492 = data.state.jointConnector_1(marker)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN126492.connect_4(data, operation, marker, bodies)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN126644 = data.p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN126644, data.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (index >= 0):
        var jcN126730 = data.selection.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return ((index < jcN126730) and data.state.jointConnector_1(data.selection.get_1(index)).update_2(data, operation))
    if jexc_pending[0] and JThrowable.pending != null: return false
    for marker in J.jiterable(picked):
        if (((marker != null) and data.selection.contains_1(marker))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN126931 = data.state.jointConnector_1(marker)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN126931.update_2(data, operation)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for marker in J.jiterable(data.selection):
        var jcN127053 = data.state.jointConnector_1(marker)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((not jcN127053.update_2(data, operation))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

