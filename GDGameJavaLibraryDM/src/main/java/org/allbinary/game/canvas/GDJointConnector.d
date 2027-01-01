// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDJointConnector;

import jall;
static import java_util_ArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDPhysicsJoints;

//Converts the JointConnector extension's marker sprites into Physics2 constraints.
final class GDJointConnector : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDPhysicsJoints = org_allbinary_game_canvas_GDPhysicsJoints.GDPhysicsJoints;
    private int joint; alias joint_jfield = joint;
    private double distance = 0; alias distance_jfield = distance;
    private double frequency = 0; alias frequency_jfield = frequency;
    private double damping = 0; alias damping_jfield = damping;
    private double breakingForce = 0; alias breakingForce_jfield = breakingForce;
    private bool motor; alias motor_jfield = motor;
    private double speed = 0; alias speed_jfield = speed;
    private double torque = 0; alias torque_jfield = torque;
    private bool limits; alias limits_jfield = limits;
    private double lower = 0; alias lower_jfield = lower;
    private double upper = 0; alias upper_jfield = upper;
    enum string ID = "JointID";
    enum double WELD_FREQUENCY = 30.0;
    enum double WELD_DAMPING = 1.0;
    

    void configure(double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper)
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
    

    static bool contains(GDObject area, GDObject point)
    {
        double angle = Math.toRadians(area.Angle());
        double cos = Math.cos(angle);
        double sin = Math.sin(angle);
        double dx = cast(double) (point.CenterX() - area.CenterX());
        double dy = cast(double) (point.CenterY() - area.CenterY());
        return Math.abs(dx * cos + dy * sin) <= cast(double) (area.width_jfield) * 0.5 && Math.abs(dy * cos - dx * sin) <= cast(double) (area.height_jfield) * 0.5;
    }
    

    static string number(double value)
    {
        return Double.toString(value);
    }
    

    private int create(GDInstruction data, string operation, GDGameLayer marker, GDGameLayer first, GDGameLayer second, bool commonAnchor)
    {
        GDObject a = (commonAnchor ? marker.gdObject : first.gdObject);
        GDObject b = (commonAnchor ? marker.gdObject : second.gdObject);
        string x1 = Integer.toString(a.CenterX());
        string y1 = Integer.toString(a.CenterY());
        string x2 = Integer.toString(b.CenterX());
        string y2 = Integer.toString(b.CenterY());
        string angle = Integer.toString(second.gdObject.Angle() - first.gdObject.Angle());
        string[] args;
        string type;
        switch (operation) {
        case "CreateRevoluteJoints": {
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                args = jtyped(cast(string[])["", "", x1, y1, "", x2, y2, Boolean.toString(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), Boolean.toString(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", ""]);
                break;
        }
        case "CreateWeldJoints": {
                type = "Physics2::AddWeldJoint";
                args = jtyped(cast(string[])["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""]);
                break;
        }
        case "CreateDistanceJoints": {
                type = "Physics2::AddDistanceJoint";
                args = jtyped(cast(string[])["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", ""]);
                break;
        }
        case "CreateRopeJoints": {
                type = "Physics2::AddRopeJoint";
                args = jtyped(cast(string[])["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", ""]);
                break;
        }
        default: {
                return 0;
        }
        }
        GDInstruction action = new GDInstruction(data.scene, data.game, jnewArray!(BasicArrayList[])(0), type, false, args);
        return data.state.physics().connect(type, first, second, action);
    }
    

    private void connect(GDInstruction data, string operation, GDGameLayer marker, ArrayList bodies)
    {
        if (this.joint != 0 || marker.isDestroyed()) {
            return;
        }
        bool common = jstring_equals(operation, "CreateWeldJoints") || jstring_equals(operation, "CreateRevoluteJoints");
        GDGameLayer first = marker;
        foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(bodies)) {
            if (candidate is first || candidate is marker || candidate.isDestroyed()) {
                continue;
            }
            if (!((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) {
                continue;
            }
            if (first is marker) {
                first = candidate;
                GDInstruction.link(first, marker);
            } else {
                this.joint = this.create(data, operation, marker, first, candidate, common);
                if (this.joint != 0) {
                    GDInstruction.link(candidate, marker);
                    data.variables.set(marker.gdObject, GDJointConnector.ID, Integer.valueOf(this.joint));
                }
                break;
            }
        }
    }
    

    private bool update(GDInstruction data, string operation)
    {
        switch (operation) {
        case "SetBreakingForce": {
                this.breakingForce = data.n(2);
                break;
        }
        case "SetEnableMotor":
        case "SetMotorEnabled": {
                this.motor = GDPhysicsJoints.enabled(data.p(2));
                break;
        }
        case "SetMotorStrength": {
                this.torque = data.n(2);
                break;
        }
        case "SetMotorSpeed": {
                this.speed = data.n(2);
                break;
        }
        case "SetEnableAngleLimits": {
                this.limits = GDPhysicsJoints.enabled(data.p(2));
                break;
        }
        case "SetClockwiseAngleLimit": {
                this.upper = data.n(2);
                break;
        }
        case "SetCounterClockwiseAngleLimit": {
                this.lower = data.n(2);
                break;
        }
        case "SetFrequency": {
                this.frequency = data.n(2);
                break;
        }
        case "SetDampingRatio": {
                this.damping = data.n(2);
                break;
        }
        case "SetMaxDistance": {
                this.distance = data.n(2);
                break;
        }
        case "BreakJointIfNeeded": {
                if (this.joint > 0 && data.state.physics().reactionForce(this.joint) >= this.breakingForce) {
                    data.state.physics().remove(this.joint);
                    this.joint = -1;
                }
                break;
        }
        default: {
                return false;
        }
        }
        return true;
    }
    

    static bool execute(GDInstruction data, string type, GDGameLayer[] picked, int index)
    {
        string operation = jstring_substring(type, jstring_lastIndexOf(type, "::") + 2);
        if (jstring_startsWith(operation, "Create")) {
            ArrayList bodies = new ArrayList();
            data.collect(data.p(1), bodies);
            data.collect(data.p(3), data.selection);
            foreach (GDGameLayer marker; jiterableOf!(GDGameLayer)(data.selection)) {
                data.state.jointConnector(marker).connect(data, operation, marker, bodies);
            }
            return true;
        }
        data.collect(data.p(0), data.selection);
        if (index >= 0) {
            return index < data.selection.size() && data.state.jointConnector(jcast!(GDGameLayer)(data.selection.get(index))).update(data, operation);
        }
        foreach (GDGameLayer marker; picked) {
            if (marker !is null && data.selection.contains(marker)) {
                return data.state.jointConnector(marker).update(data, operation);
            }
        }
        foreach (GDGameLayer marker; jiterableOf!(GDGameLayer)(data.selection)) {
            if (!data.state.jointConnector(marker).update(data, operation)) {
                return false;
            }
        }
        return true;
    }
}

