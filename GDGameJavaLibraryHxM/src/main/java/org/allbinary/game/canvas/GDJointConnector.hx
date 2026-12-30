// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector {
    private static final ID : String = "JointID";
    private static final WELD_FREQUENCY : Float = 30.0;
    private static final WELD_DAMPING : Float = 1.0;
    private var joint : Int = 0;
    private var distance : Float = 0.0;
    private var frequency : Float = 0.0;
    private var damping : Float = 0.0;
    private var breakingForce : Float = 0.0;
    private var motor : Bool = false;
    private var speed : Float = 0.0;
    private var torque : Float = 0.0;
    private var limits : Bool = false;
    private var lower : Float = 0.0;
    private var upper : Float = 0.0;
    public function configure(distance : Float, frequency : Float, damping : Float, breakingForce : Float, motor : Bool, speed : Float, torque : Float, limits : Bool, lower : Float, upper : Float) : Void {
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

    public static function contains(area : GDObject, point : GDObject) : Bool {
        final angle : Float = ((area.Angle()) * Math.PI / 180);
        final cos : Float = Math.cos(angle);
        final sin : Float = Math.sin(angle);
        final dx : Float = point.CenterX() - area.CenterX();
        final dy : Float = point.CenterY() - area.CenterY();
        return jre.lang.JavaMath.dabs(dx * cos + dy * sin) <= jre.lang.JavaNumber.toFloat(area.width) *0.5 && jre.lang.JavaMath.dabs(dy * cos - dx * sin) <= jre.lang.JavaNumber.toFloat(area.height) *0.5;
    }

    private static function number(value : Float) : String {
        return Std.string(value);
    }

    // throws Exception
    private function create(data : GDInstruction, operation : String, marker : GDGameLayer, first : GDGameLayer, second : GDGameLayer, commonAnchor : Bool) : Int {
        final a : GDObject = (commonAnchor ? marker.gdObject : first.gdObject);
        final b : GDObject = (commonAnchor ? marker.gdObject : second.gdObject);
        final x1 : String = Std.string(a.CenterX());
        final y1 : String = Std.string(a.CenterY());
        final x2 : String = Std.string(b.CenterX());
        final y2 : String = Std.string(b.CenterY());
        final angle : String = Std.string(cast (second.gdObject.Angle() - first.gdObject.Angle()));
        var args : haxe.ds.Vector<String> = null;
        var type : String = null;
        switch (operation) {
            case switchValue if (switchValue == "CreateRevoluteJoints"):
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                args = haxe.ds.Vector.fromArrayCopy((["", "", x1, y1, "", x2, y2, Std.string(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), Std.string(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", ""] : Array<String>));
                
            case switchValue if (switchValue == "CreateWeldJoints"):
                type = "Physics2::AddWeldJoint";
                args = haxe.ds.Vector.fromArrayCopy((["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""] : Array<String>));
                
            case switchValue if (switchValue == "CreateDistanceJoints"):
                type = "Physics2::AddDistanceJoint";
                args = haxe.ds.Vector.fromArrayCopy((["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", ""] : Array<String>));
                
            case switchValue if (switchValue == "CreateRopeJoints"):
                type = "Physics2::AddRopeJoint";
                args = haxe.ds.Vector.fromArrayCopy((["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", ""] : Array<String>));
                
            default:
                return 0;
        }
        final action : GDInstruction = new GDInstruction(data.scene, data.game, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), type, false, args);
        return data.state.physics().connect(type, first, second, action);
    }

    // throws Exception
    private function connect(data : GDInstruction, operation : String, marker : GDGameLayer, bodies : ArrayList<GDGameLayer>) : Void {
        if (this.joint != 0 || marker.isDestroyed()) {
            return;
        }
        final common : Bool = (operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints");
        var first : GDGameLayer = marker;
        for (jforeachN69402 in jre.lang.JavaIterable.of(bodies)) {
            var candidate : GDGameLayer = jforeachN69402;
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
    private function update(data : GDInstruction, operation : String) : Bool {
        switch (operation) {
            case switchValue if (switchValue == "SetBreakingForce"):
                this.breakingForce = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetEnableMotor" || switchValue == "SetMotorEnabled"):
                this.motor = GDPhysicsJoints.enabled(data.p(2));
                
            case switchValue if (switchValue == "SetMotorStrength"):
                this.torque = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetMotorSpeed"):
                this.speed = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetEnableAngleLimits"):
                this.limits = GDPhysicsJoints.enabled(data.p(2));
                
            case switchValue if (switchValue == "SetClockwiseAngleLimit"):
                this.upper = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetCounterClockwiseAngleLimit"):
                this.lower = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetFrequency"):
                this.frequency = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetDampingRatio"):
                this.damping = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "SetMaxDistance"):
                this.distance = jre.lang.JavaNumber.toFloat(data.n(2));
                
            case switchValue if (switchValue == "BreakJointIfNeeded"):
                if (this.joint > 0 && data.state.physics().reactionForce(this.joint) >= this.breakingForce) {
                    data.state.physics().remove(this.joint);
                    this.joint = -1;
                }
                
            default:
                return false;
        }
        return true;
    }

    // throws Exception
    public static function execute(data : GDInstruction, type : String, picked : haxe.ds.Vector<GDGameLayer>, index : Int) : Bool {
        final operation : String = type.substring(type.lastIndexOf("::") + 2);
        if (StringTools.startsWith(operation, "Create")) {
            final bodies : ArrayList<GDGameLayer> = new ArrayList();
            data.collect(data.p(1), bodies);
            data.collect(data.p(3), data.selection);
            for (jforeachN71438 in jre.lang.JavaIterable.of(data.selection)) {
                var marker : GDGameLayer = jforeachN71438;
                data.state.jointConnector(marker).connect(data, operation, marker, bodies);
            }
            return true;
        }
        data.collect(data.p(0), data.selection);
        if (index >= 0) {
            return index < data.selection.size() && data.state.jointConnector(data.selection.get(index)).update(data, operation);
        }
        for (jforeachN71813 in jre.lang.JavaIterable.of(picked)) {
            var marker : GDGameLayer = jforeachN71813;
            if (marker != null && data.selection.contains(marker)) {
                return data.state.jointConnector(marker).update(data, operation);
            }
        }
        for (jforeachN71995 in jre.lang.JavaIterable.of(data.selection)) {
            var marker : GDGameLayer = jforeachN71995;
            if (!data.state.jointConnector(marker).update(data, operation)) {
                return false;
            }
        }
        return true;
    }

    public function new() {
    }
}

