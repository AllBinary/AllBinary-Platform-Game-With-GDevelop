// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsJoints.dart';

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector {
    static const String ID = "JointID";
    static const double WELD_FREQUENCY = 30.0;
    static const double WELD_DAMPING = 1.0;
    int joint = 0;
    double distance = 0.0;
    double frequency = 0.0;
    double damping = 0.0;
    double breakingForce = 0.0;
    bool motor = false;
    double speed = 0.0;
    double torque = 0.0;
    bool limits = false;
    double lower = 0.0;
    double upper = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDJointConnector() {
    this.joint = 0;
    this.distance = 0.0;
    this.frequency = 0.0;
    this.damping = 0.0;
    this.breakingForce = 0.0;
    this.motor = false;
    this.speed = 0.0;
    this.torque = 0.0;
    this.limits = false;
    this.lower = 0.0;
    this.upper = 0.0;
    }

    GDJointConnector() {
        this.initFieldsGDJointConnector();
    }
    

    void configure(double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper) {
        this.distance = distance;
        this.frequency = frequency;
        this.damping = damping;
        this.breakingForce = breakingForce;
        this.motor = motor;
        this.speed = speed;
        this.torque = torque;
        this.limits = limits;
        this.lower = lower;
        this.upper = upper;
    }
    

    static bool contains(dynamic area, dynamic point) {
        final double angle = JMath.toRadians((area.Angle_Method()).toDouble());
        final double cos = JMath.cos(angle);
        final double sin = JMath.sin(angle);
        final double dx = (jint(point.CenterX() - (area.CenterX() as int))).toDouble();
        final double dy = (jint(point.CenterY() - (area.CenterY() as int))).toDouble();
        return (dx * cos + dy * sin).abs() <= (area.width).toDouble() * 0.5 && (dy * cos - dx * sin).abs() <= (area.height).toDouble() * 0.5;
    }
    

    static dynamic number(double value) {
        return jdstr(value);
    }
    

    int create(GDInstruction data, dynamic operation, dynamic marker, GDGameLayer first, GDGameLayer second, bool commonAnchor) {
        final GDObject a = (commonAnchor ? marker.gdObject : first.gdObject);
        final GDObject b = (commonAnchor ? marker.gdObject : second.gdObject);
        final String x1 = jstr(a.CenterX());
        final String y1 = jstr(a.CenterY());
        final String x2 = jstr(b.CenterX());
        final String y2 = jstr(b.CenterY());
        final String angle = jstr(second.gdObject.Angle_Method() - (first.gdObject.Angle_Method() as int));
        late List<String?> args;
        late String type;
        switch (operation) {
            case "CreateRevoluteJoints":
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                args = <String?>["", "", x1, y1, "", x2, y2, jstr(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), jstr(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", ""];
                break;
            case "CreateWeldJoints":
                type = "Physics2::AddWeldJoint";
                args = <String?>["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""];
                break;
            case "CreateDistanceJoints":
                type = "Physics2::AddDistanceJoint";
                args = <String?>["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", ""];
                break;
            case "CreateRopeJoints":
                type = "Physics2::AddRopeJoint";
                args = <String?>["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", ""];
                break;
            default:
                return 0;
        }
        final GDInstruction action = GDInstruction(data.scene, data.game, List<BasicArrayList?>.filled(0, null), type, false, args);
        return data.state.physics().connect(type, first, second, action);
    }
    

    void connect(GDInstruction data, dynamic operation, dynamic marker, ArrayList bodies) {
        if (this.joint != 0 || marker.isDestroyed()) {
            return;
        }
        final bool common = (operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints");
        GDGameLayer first = marker;
        for (GDGameLayer candidate in jiterate<GDGameLayer>(bodies)) {
            if (identical(candidate, first) || identical(candidate, marker) || candidate.isDestroyed()) {
                continue;
            }
            if (!((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) {
                continue;
            }
            if (identical(first, marker)) {
                first = candidate;
                GDInstruction.link(first, marker);
            } else {
                this.joint = this.create(data, operation, marker, first, candidate, common);
                if (this.joint != 0) {
                    GDInstruction.link(candidate, marker);
                    data.variables.set(marker.gdObject, GDJointConnector.ID, this.joint);
                }
                break;
            }
        }
    }
    

    bool update(dynamic data, String operation) {
        switch (operation) {
            case "SetBreakingForce":
                this.breakingForce = data.n(2);
                break;
            case "SetEnableMotor":
            case "SetMotorEnabled":
                this.motor = GDPhysicsJoints.enabled(data.p(2));
                break;
            case "SetMotorStrength":
                this.torque = data.n(2);
                break;
            case "SetMotorSpeed":
                this.speed = data.n(2);
                break;
            case "SetEnableAngleLimits":
                this.limits = GDPhysicsJoints.enabled(data.p(2));
                break;
            case "SetClockwiseAngleLimit":
                this.upper = data.n(2);
                break;
            case "SetCounterClockwiseAngleLimit":
                this.lower = data.n(2);
                break;
            case "SetFrequency":
                this.frequency = data.n(2);
                break;
            case "SetDampingRatio":
                this.damping = data.n(2);
                break;
            case "SetMaxDistance":
                this.distance = data.n(2);
                break;
            case "BreakJointIfNeeded":
                if (this.joint > 0 && data.state.physics().reactionForce(this.joint) >= this.breakingForce) {
                    data.state.physics().remove(this.joint);
                    this.joint = -1;
                }
                break;
            default:
                return false;
        }
        return true;
    }
    

    static bool execute(GDInstruction data, String type, dynamic picked, int index) {
        final String operation = type.substring(jint(JString.lastIndexOf(type, "::") + 2));
        if (operation.startsWith("Create")) {
            final ArrayList bodies = ArrayList();
            data.collect(data.p(1), bodies);
            data.collect(data.p(3), data.selection);
            for (GDGameLayer marker in jiterate<GDGameLayer>(data.selection)) {
                data.state.jointConnector(marker).connect(data, operation, marker, bodies);
            }
            return true;
        }
        data.collect(data.p(0), data.selection);
        if (index >= 0) {
            return index < data.selection.size() && data.state.jointConnector(data.selection.get(index)).update(data, operation);
        }
        for (GDGameLayer marker in jiterate<GDGameLayer>(picked)) {
            if (marker != null && data.selection.contains(marker)) {
                return data.state.jointConnector(marker).update(data, operation);
            }
        }
        for (GDGameLayer marker in jiterate<GDGameLayer>(data.selection)) {
            if (!data.state.jointConnector(marker).update(data, operation)) {
                return false;
            }
        }
        return true;
    }
}

