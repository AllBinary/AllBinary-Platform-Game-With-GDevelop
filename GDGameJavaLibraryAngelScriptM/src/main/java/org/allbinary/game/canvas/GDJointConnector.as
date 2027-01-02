// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector : JObjectBase
{
    int joint_GDJointConnector;
    double distance_GDJointConnector;
    double frequency_GDJointConnector;
    double damping_GDJointConnector;
    double breakingForce_GDJointConnector;
    bool motor_GDJointConnector;
    double speed_GDJointConnector;
    double torque_GDJointConnector;
    bool limits_GDJointConnector;
    double lower_GDJointConnector;
    double upper_GDJointConnector;

    GDJointConnector@ jinit_GDJointConnector()
    {
        return this;
    }
    

    void configure(double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper)
    {
        this.distance_GDJointConnector = distance;
        this.frequency_GDJointConnector = frequency;
        this.damping_GDJointConnector = damping;
        this.breakingForce_GDJointConnector = breakingForce;
        this.motor_GDJointConnector = motor;
        this.speed_GDJointConnector = speed;
        this.torque_GDJointConnector = torque;
        this.limits_GDJointConnector = limits;
        this.lower_GDJointConnector = lower;
        this.upper_GDJointConnector = upper;
    }
    

    int create(GDInstruction@ data, string operation, GDGameLayer@ marker, GDGameLayer@ first, GDGameLayer@ second, bool commonAnchor)
    {
        GDObject@ a = (commonAnchor ? marker.gdObject : first.gdObject);
        GDObject@ b = (commonAnchor ? marker.gdObject : second.gdObject);
        string x1 = Integer::toString(a.CenterX());
        string y1 = Integer::toString(a.CenterY());
        string x2 = Integer::toString(b.CenterX());
        string y2 = Integer::toString(b.CenterY());
        string angle = Integer::toString(second.gdObject.Angle() - first.gdObject.Angle());
        string[]@ args;
        string type = "";
        { string jswitch0 = operation; int jcase0 = -1;
        if (jswitch0 == "CreateRevoluteJoints") { jcase0 = 0; } else if (jswitch0 == "CreateWeldJoints") { jcase0 = 1; } else if (jswitch0 == "CreateDistanceJoints") { jcase0 = 2; } else if (jswitch0 == "CreateRopeJoints") { jcase0 = 3; }
        switch (jcase0) {
        case 0:
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                @args = array<string> = {"", "", x1, y1, "", x2, y2, Boolean::toString(this.limits_GDJointConnector), angle, GDJointConnector::number(this.lower_GDJointConnector), GDJointConnector::number(this.upper_GDJointConnector), Boolean::toString(this.motor_GDJointConnector), GDJointConnector::number(this.speed_GDJointConnector), GDJointConnector::number(this.torque_GDJointConnector), "no", ""};
                break;
        case 1:
                type = "Physics2::AddWeldJoint";
                @args = array<string> = {"", "", x1, y1, "", x2, y2, angle, GDJointConnector::number(GDJointConnector::WELD_FREQUENCY), GDJointConnector::number(GDJointConnector::WELD_DAMPING), "no", ""};
                break;
        case 2:
                type = "Physics2::AddDistanceJoint";
                @args = array<string> = {"", "", x1, y1, "", x2, y2, GDJointConnector::number(this.distance_GDJointConnector), GDJointConnector::number(this.frequency_GDJointConnector), GDJointConnector::number(this.damping_GDJointConnector), "no", ""};
                break;
        case 3:
                type = "Physics2::AddRopeJoint";
                @args = array<string> = {"", "", x1, y1, "", x2, y2, GDJointConnector::number(this.distance_GDJointConnector), "no", ""};
                break;
        default:
                return 0;
        } }
        GDInstruction@ action = GDInstruction().jinit_GDInstruction(data.scene, data.game, array<BasicArrayList@>(0), type, false, args);
        return data.state.physics().connect(type, first, second, action);
    }
    

    void connect(GDInstruction@ data, string operation, GDGameLayer@ marker, ArrayList@ bodies)
    {
        if (this.joint_GDJointConnector != 0 || marker.isDestroyed()) {
            return;
        }
        bool common = (operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints");
        GDGameLayer@ first = marker;
        { Iterator@ jeach0 = bodies.iterator(); while (jeach0.hasNext()) {
            GDGameLayer@ candidate = cast<GDGameLayer>(jeach0.next());
            if (candidate is first || candidate is marker || candidate.isDestroyed()) {
                continue;
            }
            if (!((common ? GDJointConnector::contains(candidate.gdObject, marker.gdObject) : GDJointConnector::contains(marker.gdObject, candidate.gdObject)))) {
                continue;
            }
            if (first is marker) {
                @first = candidate;
                GDInstruction::link(first, marker);
            } else {
                this.joint_GDJointConnector = this.create(data, operation, marker, first, candidate, common);
                if (this.joint_GDJointConnector != 0) {
                    GDInstruction::link(candidate, marker);
                    data.variables.set(marker.gdObject, GDJointConnector::ID, Integer::valueOf(this.joint_GDJointConnector));
                }
                break;
            }
        } }
    }
    

    bool update(GDInstruction@ data, string operation)
    {
        { string jswitch1 = operation; int jcase1 = -1;
        switch (int(jswitch1.length())) {
        case 16: if (jswitch1 == "SetBreakingForce") { jcase1 = 0; } else if (jswitch1 == "SetMotorStrength") { jcase1 = 3; } break;
        case 14: if (jswitch1 == "SetEnableMotor") { jcase1 = 1; } else if (jswitch1 == "SetMaxDistance") { jcase1 = 10; } break;
        case 15: if (jswitch1 == "SetMotorEnabled") { jcase1 = 2; } else if (jswitch1 == "SetDampingRatio") { jcase1 = 9; } break;
        case 13: if (jswitch1 == "SetMotorSpeed") { jcase1 = 4; } break;
        case 20: if (jswitch1 == "SetEnableAngleLimits") { jcase1 = 5; } break;
        case 22: if (jswitch1 == "SetClockwiseAngleLimit") { jcase1 = 6; } break;
        case 29: if (jswitch1 == "SetCounterClockwiseAngleLimit") { jcase1 = 7; } break;
        case 12: if (jswitch1 == "SetFrequency") { jcase1 = 8; } break;
        case 18: if (jswitch1 == "BreakJointIfNeeded") { jcase1 = 11; } break; }
        switch (jcase1) {
        case 0:
                this.breakingForce_GDJointConnector = data.n(2);
                break;
        case 1:
        case 2:
                this.motor_GDJointConnector = GDPhysicsJoints::enabled(data.p(2));
                break;
        case 3:
                this.torque_GDJointConnector = data.n(2);
                break;
        case 4:
                this.speed_GDJointConnector = data.n(2);
                break;
        case 5:
                this.limits_GDJointConnector = GDPhysicsJoints::enabled(data.p(2));
                break;
        case 6:
                this.upper_GDJointConnector = data.n(2);
                break;
        case 7:
                this.lower_GDJointConnector = data.n(2);
                break;
        case 8:
                this.frequency_GDJointConnector = data.n(2);
                break;
        case 9:
                this.damping_GDJointConnector = data.n(2);
                break;
        case 10:
                this.distance_GDJointConnector = data.n(2);
                break;
        case 11:
                if (this.joint_GDJointConnector > 0 && this.breakingForce_GDJointConnector <= data.state.physics().reactionForce(this.joint_GDJointConnector)) {
                    data.state.physics().remove(this.joint_GDJointConnector);
                    this.joint_GDJointConnector = -1;
                }
                break;
        default:
                return false;
        } }
        return true;
    }
}

namespace GDJointConnector
{
    const string ID = "JointID";
    const double WELD_FREQUENCY = 30.0;
    const double WELD_DAMPING = 1.0;
    

    bool contains(GDObject@ area, GDObject@ point)
    {
        double angle = Math::toRadians(area.Angle());
        double cos = Math::cos(angle);
        double sin = Math::sin(angle);
        double dx = double(point.CenterX() - area.CenterX());
        double dy = double(point.CenterY() - area.CenterY());
        return Math::abs(dx * cos + dy * sin) <= double(area.width) * 0.5 && Math::abs(dy * cos - dx * sin) <= double(area.height) * 0.5;
    }
    

    string number(double value)
    {
        return Double::toString(value);
    }
    

    bool execute(GDInstruction@ data, string type, GDGameLayer@[]@ picked, int index)
    {
        string operation = String::substring(type, String::lastIndexOf(type, "::") + 2);
        if (String::startsWith(operation, "Create")) {
            ArrayList@ bodies = ArrayList().jinit_ArrayList();
            data.collect(data.p(1), bodies);
            auto jo1 = data.p(3); data.collect(jo1, data.selection);
            { Iterator@ jeach1 = data.selection.iterator(); while (jeach1.hasNext()) {
                GDGameLayer@ marker = cast<GDGameLayer>(jeach1.next());
                data.state.jointConnector(marker).connect(data, operation, marker, bodies);
            } }
            return true;
        }
        auto jo2 = data.p(0); data.collect(jo2, data.selection);
        if (index >= 0) {
            return index < data.selection.size() && data.state.jointConnector(cast<GDGameLayer>(data.selection.get(index))).update(data, operation);
        }
        { auto@ jeach2 = picked; for (uint jindex2 = 0; jindex2 < jeach2.length(); jindex2++) {
            GDGameLayer@ marker = jeach2[jindex2];
            if (marker !is null && data.selection.contains(marker)) {
                return data.state.jointConnector(marker).update(data, operation);
            }
        } }
        { Iterator@ jeach3 = data.selection.iterator(); while (jeach3.hasNext()) {
            GDGameLayer@ marker = cast<GDGameLayer>(jeach3.next());
            if (!data.state.jointConnector(marker).update(data, operation)) {
                return false;
            }
        } }
        return true;
    }
}

