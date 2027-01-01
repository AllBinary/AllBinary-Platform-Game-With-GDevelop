// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPhysicsJoints;

import jall;
static import org_jbox2d_common_Vec2;
static import org_jbox2d_dynamics_Body;
static import org_jbox2d_dynamics_joints_DistanceJointDef;
static import org_jbox2d_dynamics_joints_FrictionJointDef;
static import org_jbox2d_dynamics_joints_JointDef;
static import org_jbox2d_dynamics_joints_PrismaticJointDef;
static import org_jbox2d_dynamics_joints_PulleyJointDef;
static import org_jbox2d_dynamics_joints_RevoluteJointDef;
static import org_jbox2d_dynamics_joints_RopeJointDef;
static import org_jbox2d_dynamics_joints_WeldJointDef;
static import org_jbox2d_dynamics_joints_WheelJointDef;
static import org_allbinary_game_canvas_GDInstruction;

//Build a constraint from the two independent world-space anchors supplied by Physics2.
final class GDPhysicsJoints : JObjectBase
{
    alias Vec2 = org_jbox2d_common_Vec2.Vec2;
    alias Body = org_jbox2d_dynamics_Body.Body;
    alias DistanceJointDef = org_jbox2d_dynamics_joints_DistanceJointDef.DistanceJointDef;
    alias FrictionJointDef = org_jbox2d_dynamics_joints_FrictionJointDef.FrictionJointDef;
    alias JointDef = org_jbox2d_dynamics_joints_JointDef.JointDef;
    alias PrismaticJointDef = org_jbox2d_dynamics_joints_PrismaticJointDef.PrismaticJointDef;
    alias PulleyJointDef = org_jbox2d_dynamics_joints_PulleyJointDef.PulleyJointDef;
    alias RevoluteJointDef = org_jbox2d_dynamics_joints_RevoluteJointDef.RevoluteJointDef;
    alias RopeJointDef = org_jbox2d_dynamics_joints_RopeJointDef.RopeJointDef;
    alias WeldJointDef = org_jbox2d_dynamics_joints_WeldJointDef.WeldJointDef;
    alias WheelJointDef = org_jbox2d_dynamics_joints_WheelJointDef.WheelJointDef;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    

    this()
    {
    }
    

    static bool enabled(string value)
    {
        return jstring_equalsIgnoreCase("yes", value) || jstring_equals("1", value) || Boolean.parseBoolean(value);
    }
    

    static float angle(double degrees)
    {
        return cast(float) (Math.toRadians(degrees));
    }
    

    static Vec2 axis(Body owner, double degrees)
    {
        double angle = Math.toRadians(degrees) - cast(double) (owner.getAngle());
        return Vec2.of(cast(float) (Math.cos(angle)), cast(float) (Math.sin(angle)));
    }
    

    static Vec2 position(GDInstruction action, int index, float scale)
    {
        return Vec2.of(cast(float) (action.n(index)) / scale, cast(float) (action.n(index + 1)) / scale);
    }
    

    static JointDef create(string type, Body a, Body b, GDInstruction data, float scale)
    {
        Vec2 first = GDPhysicsJoints.position(data, 2, scale);
        Vec2 second = GDPhysicsJoints.position(data, 5, scale);
        Vec2 localA = a.getLocalPoint(first);
        Vec2 localB = b.getLocalPoint(second);
        JointDef result;
        if (jstring_equals("Physics2::AddDistanceJoint", type)) {
            DistanceJointDef distance = new DistanceJointDef();
            distance.initialize(a, b, first, second);
            if (data.n(7) > 0.0) {
                distance.length_jfield = jdoubleToInt(cast(float) (data.n(7)) / scale);
            }
            distance.frequencyHz = cast(float) (Math.max(0, data.n(8)));
            distance.dampingRatio = (jlength(data.p(9)) == 0 ? 1 : cast(float) (Math.max(0, data.n(9))));
            result = distance;
        } else if (jstring_equals("Physics2::AddRevoluteJointBetweenTwoBodies", type)) {
            RevoluteJointDef pivot = new RevoluteJointDef();
            pivot.localAnchorA.set(localA);
            pivot.localAnchorB.set(localB);
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7));
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9));
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10));
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11));
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12));
            pivot.maxMotorTorque = cast(float) (Math.max(0, data.n(13)));
            result = pivot;
        } else if (jstring_equals("Physics2::AddPrismaticJoint", type)) {
            PrismaticJointDef slider = new PrismaticJointDef();
            slider.localAnchorA.set(localA);
            slider.localAnchorB.set(localB);
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9));
            slider.lowerTranslation = cast(float) (data.n(10)) / scale;
            slider.upperTranslation = cast(float) (data.n(11)) / scale;
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12));
            slider.motorSpeed = cast(float) (data.n(13)) / scale;
            slider.maxMotorForce = cast(float) (Math.max(0, data.n(14)));
            result = slider;
        } else if (jstring_equals("Physics2::AddPulleyJoint", type)) {
            PulleyJointDef pulley = new PulleyJointDef();
            float ratio = cast(float) (data.n(13));
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > 0.0f ? ratio : 1));
            if (data.n(11) > 0.0) {
                pulley.lengthA = cast(float) (data.n(11)) / scale;
            }
            if (data.n(12) > 0.0) {
                pulley.lengthB = cast(float) (data.n(12)) / scale;
            }
            result = pulley;
        } else if (jstring_equals("Physics2::AddWheelJoint", type)) {
            WheelJointDef wheel = new WheelJointDef();
            wheel.localAnchorA.set(localA);
            wheel.localAnchorB.set(localB);
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            wheel.frequencyHz = (data.n(8) > 0.0 ? cast(float) (data.n(8)) : 1);
            wheel.dampingRatio = cast(float) (Math.max(0, data.n(9)));
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10));
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11));
            wheel.maxMotorTorque = cast(float) (Math.max(0, data.n(12)));
            result = wheel;
        } else if (jstring_equals("Physics2::AddWeldJoint", type)) {
            WeldJointDef weld = new WeldJointDef();
            weld.localAnchorA.set(localA);
            weld.localAnchorB.set(localB);
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7));
            weld.frequencyHz = (data.n(8) > 0.0 ? cast(float) (data.n(8)) : 1);
            weld.dampingRatio = cast(float) (Math.max(0, data.n(9)));
            result = weld;
        } else if (jstring_equals("Physics2::AddRopeJoint", type)) {
            RopeJointDef rope = new RopeJointDef();
            rope.localAnchorA.set(localA);
            rope.localAnchorB.set(localB);
            rope.maxLength = (data.n(7) > 0.0 ? cast(float) (data.n(7)) / scale : second.sub(first).length());
            result = rope;
        } else if (jstring_equals("Physics2::AddFrictionJoint", type)) {
            FrictionJointDef friction = new FrictionJointDef();
            friction.localAnchorA.set(localA);
            friction.localAnchorB.set(localB);
            friction.maxForce = cast(float) (Math.max(0, data.n(7)));
            friction.maxTorque = cast(float) (Math.max(0, data.n(8)));
            result = friction;
        } else {
            throw jthrowable(new JIllegalArgumentException(type));
        }
        result.bodyA = a;
        result.bodyB = b;
        result.collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2));
        return result;
    }
}

