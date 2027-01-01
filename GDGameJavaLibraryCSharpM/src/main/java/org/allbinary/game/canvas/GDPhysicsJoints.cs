// Generated Code Do Not Modify

using System;
using System.Linq;
using Vec2 = org.jbox2d.common.Vec2;
using Body = org.jbox2d.dynamics.Body;
using DistanceJointDef = org.jbox2d.dynamics.joints.DistanceJointDef;
using FrictionJointDef = org.jbox2d.dynamics.joints.FrictionJointDef;
using JointDef = org.jbox2d.dynamics.joints.JointDef;
using PrismaticJointDef = org.jbox2d.dynamics.joints.PrismaticJointDef;
using PulleyJointDef = org.jbox2d.dynamics.joints.PulleyJointDef;
using RevoluteJointDef = org.jbox2d.dynamics.joints.RevoluteJointDef;
using RopeJointDef = org.jbox2d.dynamics.joints.RopeJointDef;
using WeldJointDef = org.jbox2d.dynamics.joints.WeldJointDef;
using WheelJointDef = org.jbox2d.dynamics.joints.WheelJointDef;

namespace org.allbinary.game.canvas;

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
public class GDPhysicsJoints
{
    private GDPhysicsJoints()
    {
    }

    public static bool enabled(string value)
    {
        return string.Equals("yes", value, StringComparison.OrdinalIgnoreCase) || "1".Equals(value) || JavaOps.parseBoolean(value);
    }

    private static float angle(double degrees)
    {
        return ((float) ((degrees) * 0.017453292519943295));
    }

    private static Vec2 axis(Body owner, double degrees)
    {
        double angle = ((degrees) * 0.017453292519943295) - owner.getAngle();
        return Vec2.of(((float) Math.Cos(angle)), ((float) Math.Sin(angle)));
    }

    // throws Exception
    private static Vec2 position(GDInstruction action, int index, float scale)
    {
        return Vec2.of(((float) action.n(index)) / scale, ((float) action.n(index + 1)) / scale);
    }

    // throws Exception
    public static JointDef create(string type, Body a, Body b, GDInstruction data, float scale)
    {
        Vec2 first = GDPhysicsJoints.position(data, 2, scale);
        Vec2 second = GDPhysicsJoints.position(data, 5, scale);
        Vec2 localA = a.getLocalPoint(first);
        Vec2 localB = b.getLocalPoint(second);
        JointDef result = null;
        if ("Physics2::AddDistanceJoint".Equals(type)) {
            DistanceJointDef distance = new DistanceJointDef();
            distance.initialize(a, b, first, second);
            if (data.n(7) > 0) {
                distance.Length = ((int) (((float) data.n(7)) / scale));
            }
            distance.frequencyHz = ((float) Math.Max(0, data.n(8)));
            distance.dampingRatio = (data.p(9).length() == 0 ? 1 : ((float) Math.Max(0, data.n(9))));
            result = distance;
        } else if ("Physics2::AddRevoluteJointBetweenTwoBodies".Equals(type)) {
            RevoluteJointDef pivot = new RevoluteJointDef();
            pivot.localAnchorA.set(localA);
            pivot.localAnchorB.set(localB);
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7));
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9));
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10));
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11));
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12));
            pivot.maxMotorTorque = ((float) Math.Max(0, data.n(13)));
            result = pivot;
        } else if ("Physics2::AddPrismaticJoint".Equals(type)) {
            PrismaticJointDef slider = new PrismaticJointDef();
            slider.localAnchorA.set(localA);
            slider.localAnchorB.set(localB);
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9));
            slider.lowerTranslation = ((float) data.n(10)) / scale;
            slider.upperTranslation = ((float) data.n(11)) / scale;
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12));
            slider.motorSpeed = ((float) data.n(13)) / scale;
            slider.maxMotorForce = ((float) Math.Max(0, data.n(14)));
            result = slider;
        } else if ("Physics2::AddPulleyJoint".Equals(type)) {
            PulleyJointDef pulley = new PulleyJointDef();
            float ratio = ((float) data.n(13));
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > 0f ? ratio : 1));
            if (data.n(11) > 0) {
                pulley.lengthA = ((float) data.n(11)) / scale;
            }
            if (data.n(12) > 0) {
                pulley.lengthB = ((float) data.n(12)) / scale;
            }
            result = pulley;
        } else if ("Physics2::AddWheelJoint".Equals(type)) {
            WheelJointDef wheel = new WheelJointDef();
            wheel.localAnchorA.set(localA);
            wheel.localAnchorB.set(localB);
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            wheel.frequencyHz = (data.n(8) > 0 ? ((float) data.n(8)) : 1);
            wheel.dampingRatio = ((float) Math.Max(0, data.n(9)));
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10));
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11));
            wheel.maxMotorTorque = ((float) Math.Max(0, data.n(12)));
            result = wheel;
        } else if ("Physics2::AddWeldJoint".Equals(type)) {
            WeldJointDef weld = new WeldJointDef();
            weld.localAnchorA.set(localA);
            weld.localAnchorB.set(localB);
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7));
            weld.frequencyHz = (data.n(8) > 0 ? ((float) data.n(8)) : 1);
            weld.dampingRatio = ((float) Math.Max(0, data.n(9)));
            result = weld;
        } else if ("Physics2::AddRopeJoint".Equals(type)) {
            RopeJointDef rope = new RopeJointDef();
            rope.localAnchorA.set(localA);
            rope.localAnchorB.set(localB);
            rope.maxLength = (data.n(7) > 0 ? ((float) data.n(7)) / scale : second.sub(first).length());
            result = rope;
        } else if ("Physics2::AddFrictionJoint".Equals(type)) {
            FrictionJointDef friction = new FrictionJointDef();
            friction.localAnchorA.set(localA);
            friction.localAnchorB.set(localB);
            friction.maxForce = ((float) Math.Max(0, data.n(7)));
            friction.maxTorque = ((float) Math.Max(0, data.n(8)));
            result = friction;
        } else {
            throw new ArgumentException(type);
        }
        result.bodyA = a;
        result.bodyB = b;
        result.collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2));
        return result;
    }

}

