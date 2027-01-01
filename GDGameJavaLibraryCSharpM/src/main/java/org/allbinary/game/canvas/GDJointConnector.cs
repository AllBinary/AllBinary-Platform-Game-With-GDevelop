// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
public class GDJointConnector
{
    private const string ID = "JointID";
    private const double WELD_FREQUENCY = 30.0;
    private const double WELD_DAMPING = 1.0;
    private int joint = 0;
    private double distance = 0.0;
    private double frequency = 0.0;
    private double damping = 0.0;
    private double breakingForce = 0.0;
    private bool motor = false;
    private double speed = 0.0;
    private double torque = 0.0;
    private bool limits = false;
    private double lower = 0.0;
    private double upper = 0.0;
    public virtual void configure(double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper)
    {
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

    public static bool contains(GDObject area, GDObject point)
    {
        double angle = ((area.Angle()) * 0.017453292519943295);
        double cos = Math.Cos(angle);
        double sin = Math.Sin(angle);
        double dx = point.CenterX() - area.CenterX();
        double dy = point.CenterY() - area.CenterY();
        return JavaOps.abs(dx * cos + dy * sin) <= area.width * 0.5 && JavaOps.abs(dy * cos - dx * sin) <= area.height * 0.5;
    }

    private static string number(double value)
    {
        return JavaText.valueOf(value);
    }

    // throws Exception
    private int create(GDInstruction data, string operation, GDGameLayer marker, GDGameLayer first, GDGameLayer second, bool commonAnchor)
    {
        GDObject a = (commonAnchor ? marker.gdObject : first.gdObject);
        GDObject b = (commonAnchor ? marker.gdObject : second.gdObject);
        string x1 = (a.CenterX()).ToString();
        string y1 = (a.CenterY()).ToString();
        string x2 = (b.CenterX()).ToString();
        string y2 = (b.CenterY()).ToString();
        string angle = (second.gdObject.Angle() - first.gdObject.Angle()).ToString();
        string[] args = null;
        string type = null;
        switch (operation) {
            case "CreateRevoluteJoints":
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                args = new string[] { "", "", x1, y1, "", x2, y2, JavaText.valueOf(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), JavaText.valueOf(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", "" };
                break;
            case "CreateWeldJoints":
                type = "Physics2::AddWeldJoint";
                args = new string[] { "", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", "" };
                break;
            case "CreateDistanceJoints":
                type = "Physics2::AddDistanceJoint";
                args = new string[] { "", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", "" };
                break;
            case "CreateRopeJoints":
                type = "Physics2::AddRopeJoint";
                args = new string[] { "", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", "" };
                break;
            default:
                return 0;
        }
        GDInstruction action = new GDInstruction(data.scene, data.game, new BasicArrayList[0], type, false, args);
        return data.state.physics().connect(type, first, second, action);
    }

    // throws Exception
    private void connect(GDInstruction data, string operation, GDGameLayer marker, ArrayList<GDGameLayer> bodies)
    {
        if (this.joint != 0 || marker.isDestroyed()) {
            return;
        }
        bool common = operation.Equals("CreateWeldJoints") || operation.Equals("CreateRevoluteJoints");
        GDGameLayer first = marker;
        foreach (GDGameLayer candidate in bodies) {
            if (candidate == first || candidate == marker || candidate.isDestroyed()) {
                continue;
            }
            if (!((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) {
                continue;
            }
            if (first == marker) {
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

    // throws Exception
    private bool update(GDInstruction data, string operation)
    {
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

    // throws Exception
    public static bool execute(GDInstruction data, string type, GDGameLayer[] picked, int index)
    {
        string operation = type.Substring(type.lastIndexOf("::") + 2);
        if (operation.startsWith("Create")) {
            ArrayList<GDGameLayer> bodies = new ArrayList<GDGameLayer>();
            data.collect(data.p(1), bodies);
            data.collect(data.p(3), data.selection);
            foreach (GDGameLayer marker_swtLocal0 in data.selection) {
                data.state.jointConnector(marker_swtLocal0).connect(data, operation, marker_swtLocal0, bodies);
            }
            return true;
        }
        data.collect(data.p(0), data.selection);
        if (index >= 0) {
            return index < data.selection.size() && data.state.jointConnector(data.selection.get(index)).update(data, operation);
        }
        foreach (GDGameLayer marker_swtLocal1 in picked) {
            if (marker_swtLocal1 != null && data.selection.contains(marker_swtLocal1)) {
                return data.state.jointConnector(marker_swtLocal1).update(data, operation);
            }
        }
        foreach (GDGameLayer marker_swtLocal2 in data.selection) {
            if (!data.state.jointConnector(marker_swtLocal2).update(data, operation)) {
                return false;
            }
        }
        return true;
    }

}

