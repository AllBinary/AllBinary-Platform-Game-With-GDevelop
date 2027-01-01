// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints : JObjectBase
{
    

    GDPhysicsJoints@ jinit_GDPhysicsJoints()
    {
        return this;
    }
}

namespace GDPhysicsJoints
{
    

    bool enabled(string value)
    {
        return String::equalsIgnoreCase("yes", value) || ("1" == value) || Boolean::parseBoolean(value);
    }
    

    float angle(double degrees)
    {
        return float(Math::toRadians(degrees));
    }
    

    Vec2@ axis(Body@ owner, double degrees)
    {
        double angle = Math::toRadians(degrees) - double(owner.getAngle());
        auto jo1 = float(Math::cos(angle)); return Vec2::of(jo1, float(Math::sin(angle)));
    }
    

    Vec2@ position(GDInstruction@ action, int index, float scale)
    {
        auto jo2 = (scale == 0 ? jdiv(scale, float(action.n(index))) : float(action.n(index)) / scale); return Vec2::of(jo2, (scale == 0 ? jdiv(scale, float(action.n(index + 1))) : float(action.n(index + 1)) / scale));
    }
    

    JointDef@ create(string type, Body@ a, Body@ b, GDInstruction@ data, float scale)
    {
        Vec2@ first = GDPhysicsJoints::position(data, 2, scale);
        Vec2@ second = GDPhysicsJoints::position(data, 5, scale);
        Vec2@ localA = a.getLocalPoint(first);
        Vec2@ localB = b.getLocalPoint(second);
        JointDef@ result;
        if (("Physics2::AddDistanceJoint" == type)) {
            DistanceJointDef@ distance = DistanceJointDef().jinit_DistanceJointDef();
            distance.initialize(a, b, first, second);
            if (0.0 < data.n(7)) {
                distance.length = int(jdoubleToInt((scale == 0 ? jdiv(scale, float(data.n(7))) : float(data.n(7)) / scale)));
            }
            distance.frequencyHz = float(Math::max(0, data.n(8)));
            distance.dampingRatio = (int(data.p(9).length()) == 0 ? 1 : float(Math::max(0, data.n(9))));
            @result = distance;
        } else if (("Physics2::AddRevoluteJointBetweenTwoBodies" == type)) {
            RevoluteJointDef@ pivot = RevoluteJointDef().jinit_RevoluteJointDef();
            pivot.localAnchorA.set(localA);
            pivot.localAnchorB.set(localB);
            pivot.enableLimit = GDPhysicsJoints::enabled(data.p(7));
            pivot.referenceAngle = GDPhysicsJoints::angle(data.n(8));
            pivot.lowerAngle = GDPhysicsJoints::angle(data.n(9));
            pivot.upperAngle = GDPhysicsJoints::angle(data.n(10));
            pivot.enableMotor = GDPhysicsJoints::enabled(data.p(11));
            pivot.motorSpeed = GDPhysicsJoints::angle(data.n(12));
            pivot.maxMotorTorque = float(Math::max(0, data.n(13)));
            @result = pivot;
        } else if (("Physics2::AddPrismaticJoint" == type)) {
            PrismaticJointDef@ slider = PrismaticJointDef().jinit_PrismaticJointDef();
            slider.localAnchorA.set(localA);
            slider.localAnchorB.set(localB);
            slider.localAxisA.set(GDPhysicsJoints::axis(a, data.n(7)));
            slider.referenceAngle = GDPhysicsJoints::angle(data.n(8));
            slider.enableLimit = GDPhysicsJoints::enabled(data.p(9));
            slider.lowerTranslation = (scale == 0 ? jdiv(scale, float(data.n(10))) : float(data.n(10)) / scale);
            slider.upperTranslation = (scale == 0 ? jdiv(scale, float(data.n(11))) : float(data.n(11)) / scale);
            slider.enableMotor = GDPhysicsJoints::enabled(data.p(12));
            slider.motorSpeed = (scale == 0 ? jdiv(scale, float(data.n(13))) : float(data.n(13)) / scale);
            slider.maxMotorForce = float(Math::max(0, data.n(14)));
            @result = slider;
        } else if (("Physics2::AddPulleyJoint" == type)) {
            PulleyJointDef@ pulley = PulleyJointDef().jinit_PulleyJointDef();
            float ratio = float(data.n(13));
            auto jo3 = GDPhysicsJoints::position(data, 7, scale); pulley.initialize(a, b, jo3, GDPhysicsJoints::position(data, 9, scale), first, second, (0.0f < ratio ? ratio : 1));
            if (0.0 < data.n(11)) {
                pulley.lengthA = (scale == 0 ? jdiv(scale, float(data.n(11))) : float(data.n(11)) / scale);
            }
            if (0.0 < data.n(12)) {
                pulley.lengthB = (scale == 0 ? jdiv(scale, float(data.n(12))) : float(data.n(12)) / scale);
            }
            @result = pulley;
        } else if (("Physics2::AddWheelJoint" == type)) {
            WheelJointDef@ wheel = WheelJointDef().jinit_WheelJointDef();
            wheel.localAnchorA.set(localA);
            wheel.localAnchorB.set(localB);
            wheel.localAxisA.set(GDPhysicsJoints::axis(a, data.n(7)));
            wheel.frequencyHz = (0.0 < data.n(8) ? float(data.n(8)) : 1);
            wheel.dampingRatio = float(Math::max(0, data.n(9)));
            wheel.enableMotor = GDPhysicsJoints::enabled(data.p(10));
            wheel.motorSpeed = GDPhysicsJoints::angle(data.n(11));
            wheel.maxMotorTorque = float(Math::max(0, data.n(12)));
            @result = wheel;
        } else if (("Physics2::AddWeldJoint" == type)) {
            WeldJointDef@ weld = WeldJointDef().jinit_WeldJointDef();
            weld.localAnchorA.set(localA);
            weld.localAnchorB.set(localB);
            weld.referenceAngle = GDPhysicsJoints::angle(data.n(7));
            weld.frequencyHz = (0.0 < data.n(8) ? float(data.n(8)) : 1);
            weld.dampingRatio = float(Math::max(0, data.n(9)));
            @result = weld;
        } else if (("Physics2::AddRopeJoint" == type)) {
            RopeJointDef@ rope = RopeJointDef().jinit_RopeJointDef();
            rope.localAnchorA.set(localA);
            rope.localAnchorB.set(localB);
            rope.maxLength = (0.0 < data.n(7) ? (scale == 0 ? jdiv(scale, float(data.n(7))) : float(data.n(7)) / scale) : second.sub(first).length());
            @result = rope;
        } else if (("Physics2::AddFrictionJoint" == type)) {
            FrictionJointDef@ friction = FrictionJointDef().jinit_FrictionJointDef();
            friction.localAnchorA.set(localA);
            friction.localAnchorB.set(localB);
            friction.maxForce = float(Math::max(0, data.n(7)));
            friction.maxTorque = float(Math::max(0, data.n(8)));
            @result = friction;
        } else {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException(type));
        }
        @result.bodyA = a;
        @result.bodyB = b;
        result.collideConnected = GDPhysicsJoints::enabled(data.p(data.parameterCount() - 2));
        return result;
    }
}

