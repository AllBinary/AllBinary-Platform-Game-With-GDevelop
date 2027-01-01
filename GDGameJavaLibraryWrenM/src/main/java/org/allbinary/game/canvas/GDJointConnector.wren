// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector is JObject {
  javaClassName { "org.allbinary.game.canvas.GDJointConnector" }

    static ID { "JointID" }
    static WELD_FREQUENCY { 30 }
    static WELD_DAMPING { 1 }
  joint { _joint }
  joint=(value) { _joint = value }
  distance { _distance }
  distance=(value) { _distance = value }
  frequency { _frequency }
  frequency=(value) { _frequency = value }
  damping { _damping }
  damping=(value) { _damping = value }
  breakingForce { _breakingForce }
  breakingForce=(value) { _breakingForce = value }
  motor { _motor }
  motor=(value) { _motor = value }
  speed { _speed }
  speed=(value) { _speed = value }
  torque { _torque }
  torque=(value) { _torque = value }
  limits { _limits }
  limits=(value) { _limits = value }
  lower { _lower }
  lower=(value) { _lower = value }
  upper { _upper }
  upper=(value) { _upper = value }

  initZeroes_GDJointConnector() {
    _joint = 0
    _distance = 0.0
    _frequency = 0.0
    _damping = 0.0
    _breakingForce = 0.0
    _motor = false
    _speed = 0.0
    _torque = 0.0
    _limits = false
    _lower = 0.0
    _upper = 0.0
  }
  initFields_GDJointConnector() {
        
        
        
        
        
        
        
        
        
        
        
  }

  construct new() {
    initZeroes_GDJointConnector()
    super()
    initFields_GDJointConnector()
  }
    

    configure(distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper) {
        _distance = distance
        _frequency = frequency
        _damping = damping
        _breakingForce = breakingForce
        _motor = motor
        _speed = speed
        _torque = torque
        _limits = limits
        _lower = lower
        _upper = upper
    }
    

    static contains(area, point) {
        var angle = ((area.Angle()) * Num.pi / 180)
        var cos = (angle).cos
        var sin = (angle).sin
        var dx = JR.i32(point.CenterX() - area.CenterX())
        var dy = JR.i32(point.CenterY() - area.CenterY())
        return (((((dx * cos) + (dy * sin))).abs <= (area.width * 0.5)) && ((((dy * cos) - (dx * sin))).abs <= (area.height * 0.5)))
    }
    

    static number(value) {
        return JR.float(value)
    }
    

    create(data, operation, marker, first, second, commonAnchor) {
        var a = (commonAnchor ? marker.gdObject : first.gdObject)
        var b = (commonAnchor ? marker.gdObject : second.gdObject)
        var x1 = JR.str(a.CenterX())
        var y1 = JR.str(a.CenterY())
        var x2 = JR.str(b.CenterX())
        var y2 = JR.str(b.CenterY())
        var angle = JR.str(JR.i32(second.gdObject.Angle() - first.gdObject.Angle()))
        var args = null
        var type = null
        var jswitch0 = operation
        if (jswitch0 == "CreateRevoluteJoints") {
                type = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = ["", "", x1, y1, "", x2, y2, JR.str(_limits), angle, GDJointConnector.number(_lower), GDJointConnector.number(_upper), JR.str(_motor), GDJointConnector.number(_speed), GDJointConnector.number(_torque), "no", ""]
                
        } else if (jswitch0 == "CreateWeldJoints") {
                type = "Physics2::AddWeldJoint"
                args = ["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""]
                
        } else if (jswitch0 == "CreateDistanceJoints") {
                type = "Physics2::AddDistanceJoint"
                args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number(_distance), GDJointConnector.number(_frequency), GDJointConnector.number(_damping), "no", ""]
                
        } else if (jswitch0 == "CreateRopeJoints") {
                type = "Physics2::AddRopeJoint"
                args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number(_distance), "no", ""]
                
        } else {
                return 0
        }
        var action = GDInstruction.new(data.scene, data.game, List.filled(0, null), type, false, args)
        return data.state.physics().connect(type, first, second, action)
    }
    

    connect(data, operation, marker, bodies) {
        if (((_joint != 0) || marker.isDestroyed())) {
            return
        }
        var common = (JR.objectEquals(operation, "CreateWeldJoints") || JR.objectEquals(operation, "CreateRevoluteJoints"))
        var first = marker
        for (candidate in JR.iterable(bodies)) {
            if ((((candidate == first) || (candidate == marker)) || candidate.isDestroyed())) {
                continue
            }
            if (!((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) {
                continue
            }
            if ((first == marker)) {
                first = candidate
                GDInstruction.link(first, marker)
            } else {
                _joint = this.create(data, operation, marker, first, candidate, common)
                if ((_joint != 0)) {
                    GDInstruction.link(candidate, marker)
                    data.variables.set(marker.gdObject, GDJointConnector.ID, _joint)
                }
                break
            }
        }
    }
    

    update(data, operation) {
        var jswitch1 = operation
        if (jswitch1 == "SetBreakingForce") {
                _breakingForce = data.n(2)
                
        } else if (jswitch1 == "SetEnableMotor" || jswitch1 == "SetMotorEnabled") {
                _motor = GDPhysicsJoints.enabled(data.p(2))
                
        } else if (jswitch1 == "SetMotorStrength") {
                _torque = data.n(2)
                
        } else if (jswitch1 == "SetMotorSpeed") {
                _speed = data.n(2)
                
        } else if (jswitch1 == "SetEnableAngleLimits") {
                _limits = GDPhysicsJoints.enabled(data.p(2))
                
        } else if (jswitch1 == "SetClockwiseAngleLimit") {
                _upper = data.n(2)
                
        } else if (jswitch1 == "SetCounterClockwiseAngleLimit") {
                _lower = data.n(2)
                
        } else if (jswitch1 == "SetFrequency") {
                _frequency = data.n(2)
                
        } else if (jswitch1 == "SetDampingRatio") {
                _damping = data.n(2)
                
        } else if (jswitch1 == "SetMaxDistance") {
                _distance = data.n(2)
                
        } else if (jswitch1 == "BreakJointIfNeeded") {
                if (((_joint > 0) && (data.state.physics().reactionForce(_joint) >= _breakingForce))) {
                    data.state.physics().remove(_joint)
                    _joint = -1
                }
                
        } else {
                return false
        }
        return true
    }
    

    static execute(data, type, picked, index) {
        var operation = JR.substring(type, JR.i32(JR.lastIndexOf(type, "::") + 2))
        if (operation.startsWith("Create")) {
            var bodies = ArrayList.new()
            data.collect(data.p(1), bodies)
            data.collect(data.p(3), data.selection)
            for (marker in JR.iterable(data.selection)) {
                data.state.jointConnector(marker).connect(data, operation, marker, bodies)
            }
            return true
        }
        data.collect(data.p(0), data.selection)
        if ((index >= 0)) {
            return ((index < data.selection.size()) && data.state.jointConnector(data.selection.get(index)).update(data, operation))
        }
        for (marker in JR.iterable(picked)) {
            if (((marker != null) && data.selection.contains(marker))) {
                return data.state.jointConnector(marker).update(data, operation)
            }
        }
        for (marker in JR.iterable(data.selection)) {
            if (!data.state.jointConnector(marker).update(data, operation)) {
                return false
            }
        }
        return true
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "./GDInstruction" for GDInstruction
import "./GDPhysicsJoints" for GDPhysicsJoints

