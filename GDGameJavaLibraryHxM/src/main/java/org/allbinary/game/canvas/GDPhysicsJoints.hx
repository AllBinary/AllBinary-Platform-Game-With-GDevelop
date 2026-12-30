// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.joints.DistanceJointDef;
import org.jbox2d.dynamics.joints.FrictionJointDef;
import org.jbox2d.dynamics.joints.JointDef;
import org.jbox2d.dynamics.joints.PrismaticJointDef;
import org.jbox2d.dynamics.joints.PulleyJointDef;
import org.jbox2d.dynamics.joints.RevoluteJointDef;
import org.jbox2d.dynamics.joints.RopeJointDef;
import org.jbox2d.dynamics.joints.WeldJointDef;
import org.jbox2d.dynamics.joints.WheelJointDef;

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints {
    public function new() {
    }

    public static function enabled(value : String) : Bool {
        return ("yes".toLowerCase() == value.toLowerCase()) || ("1" == value) || (value.toLowerCase() == "true");
    }

    private static function angle(degrees : Float) : Float {
        return ((degrees) * Math.PI / 180);
    }

    private static function axis(owner : Body, degrees : Float) : Vec2 {
        final angle : Float = ((degrees) * Math.PI / 180)- jre.lang.JavaNumber.toFloat(owner.getAngle());
        return Vec2.of(Math.cos(angle), Math.sin(angle));
    }

    // throws Exception
    private static function position(action : GDInstruction, index : Int, scale : Float) : Vec2 {
        return Vec2.of(jre.lang.JavaNumber.toFloat(action.n(index)) / scale, jre.lang.JavaNumber.toFloat(action.n(index + 1)) / scale);
    }

    // throws Exception
    public static function create(type : String, a : Body, b : Body, data : GDInstruction, scale : Float) : JointDef {
        final first : Vec2 = GDPhysicsJoints.position(data, 2, scale);
        final second : Vec2 = GDPhysicsJoints.position(data, 5, scale);
        final localA : Vec2 = a.getLocalPoint(first);
        final localB : Vec2 = b.getLocalPoint(second);
        var result : JointDef = null;
        if (("Physics2::AddDistanceJoint" == type)) {
            final distance : DistanceJointDef = new DistanceJointDef();
            distance.initialize(a, b, first, second);
            if (data.n(7) > 0) {
                distance.length = jre.lang.JavaMath.d2i(jre.lang.JavaNumber.toFloat(data.n(7)) / scale);
            }
            distance.frequencyHz = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(8)));
            distance.dampingRatio = (jre.lang.JavaString.length(data.p(9)) == 0 ? 1 : jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(9))));
            result = distance;
        } else if (("Physics2::AddRevoluteJointBetweenTwoBodies" == type)) {
            final pivot : RevoluteJointDef = new RevoluteJointDef();
            pivot.localAnchorA.set(localA);
            pivot.localAnchorB.set(localB);
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7));
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9));
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10));
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11));
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12));
            pivot.maxMotorTorque = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(13)));
            result = pivot;
        } else if (("Physics2::AddPrismaticJoint" == type)) {
            final slider : PrismaticJointDef = new PrismaticJointDef();
            slider.localAnchorA.set(localA);
            slider.localAnchorB.set(localB);
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9));
            slider.lowerTranslation = jre.lang.JavaNumber.toFloat(data.n(10)) / scale;
            slider.upperTranslation = jre.lang.JavaNumber.toFloat(data.n(11)) / scale;
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12));
            slider.motorSpeed = jre.lang.JavaNumber.toFloat(data.n(13)) / scale;
            slider.maxMotorForce = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(14)));
            result = slider;
        } else if (("Physics2::AddPulleyJoint" == type)) {
            final pulley : PulleyJointDef = new PulleyJointDef();
            final ratio : Float = jre.lang.JavaNumber.toFloat(data.n(13));
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > 0.0 ? ratio : 1));
            if (data.n(11) > 0) {
                pulley.lengthA = jre.lang.JavaNumber.toFloat(data.n(11)) / scale;
            }
            if (data.n(12) > 0) {
                pulley.lengthB = jre.lang.JavaNumber.toFloat(data.n(12)) / scale;
            }
            result = pulley;
        } else if (("Physics2::AddWheelJoint" == type)) {
            final wheel : WheelJointDef = new WheelJointDef();
            wheel.localAnchorA.set(localA);
            wheel.localAnchorB.set(localB);
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            wheel.frequencyHz = (data.n(8) > 0 ? jre.lang.JavaNumber.toFloat(data.n(8)) : 1);
            wheel.dampingRatio = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(9)));
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10));
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11));
            wheel.maxMotorTorque = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(12)));
            result = wheel;
        } else if (("Physics2::AddWeldJoint" == type)) {
            final weld : WeldJointDef = new WeldJointDef();
            weld.localAnchorA.set(localA);
            weld.localAnchorB.set(localB);
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7));
            weld.frequencyHz = (data.n(8) > 0 ? jre.lang.JavaNumber.toFloat(data.n(8)) : 1);
            weld.dampingRatio = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(9)));
            result = weld;
        } else if (("Physics2::AddRopeJoint" == type)) {
            final rope : RopeJointDef = new RopeJointDef();
            rope.localAnchorA.set(localA);
            rope.localAnchorB.set(localB);
            rope.maxLength = (data.n(7) > 0 ? jre.lang.JavaNumber.toFloat(data.n(7)) / scale : jre.lang.JavaString.length(second.sub(first)));
            result = rope;
        } else if (("Physics2::AddFrictionJoint" == type)) {
            final friction : FrictionJointDef = new FrictionJointDef();
            friction.localAnchorA.set(localA);
            friction.localAnchorB.set(localB);
            friction.maxForce = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(7)));
            friction.maxTorque = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(8)));
            result = friction;
        } else {
            throw new IllegalArgumentException(type);
        }
        result.bodyA = a;
        result.bodyB = b;
        result.collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2));
        return result;
    }

}

