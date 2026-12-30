// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
::GDPhysicsJoints <- class(::JObject) {
    static jclassname = "GDPhysicsJoints";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDPhysicsJoints() {
    }
    

    function jinit_GDPhysicsJoints_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPhysicsJoints();
        return this;
    }
    

    function enabled_1(value) {
        return ((::jcall("yes", "equalsIgnoreCase_1", value) || ::jcall("1", "equals_1", value)) || ::Boolean.parseBoolean_1(value));
    }
    

    function angle_1(degrees) {
        return ::jtofloat(::Math.toRadians_1(degrees));
    }
    

    function axis_2(owner, degrees) {
        local angle = (::Math.toRadians_1(degrees) - owner.getAngle_0());
        return ::Vec2().jinit_Vec2_2(::jtofloat(::Math.cos_1(angle)), ::jtofloat(::Math.sin_1(angle)));
    }
    

    function position_3(action, index, scale) {
        return ::Vec2().jinit_Vec2_2(::jtofloat((scale != 0 ? ::jtofloat(action.n_1(index)) / scale : ::jfdiv(::jtofloat(action.n_1(index)), scale))), ::jtofloat((scale != 0 ? ::jtofloat(action.n_1(::jint(index + 1))) / scale : ::jfdiv(::jtofloat(action.n_1(::jint(index + 1))), scale))));
    }
    

    function create_5(type_, a, b, data, scale) {
        local first = ::GDPhysicsJoints.position_3(data, 2, scale);
        local second = ::GDPhysicsJoints.position_3(data, 5, scale);
        local localA = a.getLocalPoint_1(first);
        local localB = b.getLocalPoint_1(second);
        local result = null;
        switch (type_) {
        case "Physics2::AddDistanceJoint":
                local distance = ::DistanceJointDef().jinit_DistanceJointDef_0();
                distance.initialize_4(a, b, first, second);
                if ((data.n_1(7) > 0.0)) {
                    distance.length = ::jd2i(::jtofloat((scale != 0 ? ::jtofloat(data.n_1(7)) / scale : ::jfdiv(::jtofloat(data.n_1(7)), scale))));
                }
                distance.frequencyHz = ::jtofloat(::Math.max_2(0, data.n_1(8)));
                distance.dampingRatio = (::jcall(data.p_1(9), "isEmpty_0") ? 1 : ::jtofloat(::Math.max_2(0, data.n_1(9))));
                result = distance;
                break;
        case "Physics2::AddRevoluteJointBetweenTwoBodies":
                local pivot = ::RevoluteJointDef().jinit_RevoluteJointDef_0();
                pivot.localAnchorA.set_1(localA);
                pivot.localAnchorB.set_1(localB);
                pivot.enableLimit = ::GDPhysicsJoints.enabled_1(data.p_1(7));
                pivot.referenceAngle = ::GDPhysicsJoints.angle_1(data.n_1(8));
                pivot.lowerAngle = ::GDPhysicsJoints.angle_1(data.n_1(9));
                pivot.upperAngle = ::GDPhysicsJoints.angle_1(data.n_1(10));
                pivot.enableMotor = ::GDPhysicsJoints.enabled_1(data.p_1(11));
                pivot.motorSpeed = ::GDPhysicsJoints.angle_1(data.n_1(12));
                pivot.maxMotorTorque = ::jtofloat(::Math.max_2(0, data.n_1(13)));
                result = pivot;
                break;
        case "Physics2::AddPrismaticJoint":
                local slider = ::PrismaticJointDef().jinit_PrismaticJointDef_0();
                slider.localAnchorA.set_1(localA);
                slider.localAnchorB.set_1(localB);
                slider.localAxisA.set_1(::GDPhysicsJoints.axis_2(a, data.n_1(7)));
                slider.referenceAngle = ::GDPhysicsJoints.angle_1(data.n_1(8));
                slider.enableLimit = ::GDPhysicsJoints.enabled_1(data.p_1(9));
                slider.lowerTranslation = ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(10)) / scale : ::jfdiv(::jtofloat(data.n_1(10)), scale)));
                slider.upperTranslation = ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(11)) / scale : ::jfdiv(::jtofloat(data.n_1(11)), scale)));
                slider.enableMotor = ::GDPhysicsJoints.enabled_1(data.p_1(12));
                slider.motorSpeed = ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(13)) / scale : ::jfdiv(::jtofloat(data.n_1(13)), scale)));
                slider.maxMotorForce = ::jtofloat(::Math.max_2(0, data.n_1(14)));
                result = slider;
                break;
        case "Physics2::AddPulleyJoint":
                local pulley = ::PulleyJointDef().jinit_PulleyJointDef_0();
                local ratio = ::jtofloat(data.n_1(13));
                pulley.initialize_7(a, b, ::GDPhysicsJoints.position_3(data, 7, scale), ::GDPhysicsJoints.position_3(data, 9, scale), first, second, ((ratio > 0.0) ? ratio : 1));
                if ((data.n_1(11) > 0.0)) {
                    pulley.lengthA = ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(11)) / scale : ::jfdiv(::jtofloat(data.n_1(11)), scale)));
                }
                if ((data.n_1(12) > 0.0)) {
                    pulley.lengthB = ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(12)) / scale : ::jfdiv(::jtofloat(data.n_1(12)), scale)));
                }
                result = pulley;
                break;
        case "Physics2::AddWheelJoint":
                local wheel = ::WheelJointDef().jinit_WheelJointDef_0();
                wheel.localAnchorA.set_1(localA);
                wheel.localAnchorB.set_1(localB);
                wheel.localAxisA.set_1(::GDPhysicsJoints.axis_2(a, data.n_1(7)));
                wheel.frequencyHz = ((data.n_1(8) > 0.0) ? ::jtofloat(data.n_1(8)) : 1);
                wheel.dampingRatio = ::jtofloat(::Math.max_2(0, data.n_1(9)));
                wheel.enableMotor = ::GDPhysicsJoints.enabled_1(data.p_1(10));
                wheel.motorSpeed = ::GDPhysicsJoints.angle_1(data.n_1(11));
                wheel.maxMotorTorque = ::jtofloat(::Math.max_2(0, data.n_1(12)));
                result = wheel;
                break;
        case "Physics2::AddWeldJoint":
                local weld = ::WeldJointDef().jinit_WeldJointDef_0();
                weld.localAnchorA.set_1(localA);
                weld.localAnchorB.set_1(localB);
                weld.referenceAngle = ::GDPhysicsJoints.angle_1(data.n_1(7));
                weld.frequencyHz = ((data.n_1(8) > 0.0) ? ::jtofloat(data.n_1(8)) : 1);
                weld.dampingRatio = ::jtofloat(::Math.max_2(0, data.n_1(9)));
                result = weld;
                break;
        case "Physics2::AddRopeJoint":
                local rope = ::RopeJointDef().jinit_RopeJointDef_0();
                rope.localAnchorA.set_1(localA);
                rope.localAnchorB.set_1(localB);
                rope.maxLength = ((data.n_1(7) > 0.0) ? ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(7)) / scale : ::jfdiv(::jtofloat(data.n_1(7)), scale))) : ::jcall(second.sub_1(first), "length_0"));
                result = rope;
                break;
        case "Physics2::AddFrictionJoint":
                local friction = ::FrictionJointDef().jinit_FrictionJointDef_0();
                friction.localAnchorA.set_1(localA);
                friction.localAnchorB.set_1(localB);
                friction.maxForce = ::jtofloat(::Math.max_2(0, data.n_1(7)));
                friction.maxTorque = ::jtofloat(::Math.max_2(0, data.n_1(8)));
                result = friction;
                break;
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(type_);
        }
        result.bodyA = a;
        result.bodyB = b;
        result.collideConnected = ::GDPhysicsJoints.enabled_1(data.p_1(::jint(data.parameterCount_0() - 2)));
        return result;
    }
}


