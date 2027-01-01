// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/jbox2d/common/Vec2.dart';
import 'package:allbinary/org/jbox2d/dynamics/Body.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/DistanceJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/FrictionJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/JointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/PrismaticJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/PulleyJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/RevoluteJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/RopeJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/WeldJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/WheelJointDef.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints {
    

    GDPhysicsJoints() {
    }
    

    static bool enabled(String value) {
        return ("yes".toLowerCase() == value.toLowerCase()) || ("1" == value) || Boolean.parseBoolean(value);
    }
    

    static double angle(double degrees) {
        return jfloat(JMath.toRadians(degrees));
    }
    

    static Vec2 axis(Body owner, double degrees) {
        final double angle = JMath.toRadians(degrees) - owner.getAngle();
        return Vec2.of(jfloat(JMath.cos(angle)), jfloat(JMath.sin(angle)));
    }
    

    static Vec2 position(GDInstruction action, int index, double scale) {
        return Vec2.of(jfloat(jfloat(action.n(index)) / scale), jfloat(jfloat(action.n(jint(index + 1))) / scale));
    }
    

    static JointDef create(String type, Body a, Body b, GDInstruction data, double scale) {
        final Vec2 first = GDPhysicsJoints.position(data, 2, scale);
        final Vec2 second = GDPhysicsJoints.position(data, 5, scale);
        final Vec2 localA = a.getLocalPoint(first);
        final Vec2 localB = b.getLocalPoint(second);
        late JointDef result;
        if (("Physics2::AddDistanceJoint" == type)) {
            final DistanceJointDef distance = DistanceJointDef();
            distance.initialize(a, b, first, second);
            if (data.n(7) > 0.0) {
                distance.length = jfloat(jfloat(data.n(7)) / scale);
            }
            distance.frequencyHz = jfloat(JMath.maxDouble(0.0, data.n(8)));
            distance.dampingRatio = (data.p(9).length == 0 ? 1.0 : jfloat(JMath.maxDouble(0.0, data.n(9))));
            result = distance;
        } else if (("Physics2::AddRevoluteJointBetweenTwoBodies" == type)) {
            final RevoluteJointDef pivot = RevoluteJointDef();
            pivot.localAnchorA.set(localA);
            pivot.localAnchorB.set(localB);
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7));
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9));
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10));
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11));
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12));
            pivot.maxMotorTorque = jfloat(JMath.maxDouble(0.0, data.n(13)));
            result = pivot;
        } else if (("Physics2::AddPrismaticJoint" == type)) {
            final PrismaticJointDef slider = PrismaticJointDef();
            slider.localAnchorA.set(localA);
            slider.localAnchorB.set(localB);
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8));
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9));
            slider.lowerTranslation = jfloat(jfloat(data.n(10)) / scale);
            slider.upperTranslation = jfloat(jfloat(data.n(11)) / scale);
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12));
            slider.motorSpeed = jfloat(jfloat(data.n(13)) / scale);
            slider.maxMotorForce = jfloat(JMath.maxDouble(0.0, data.n(14)));
            result = slider;
        } else if (("Physics2::AddPulleyJoint" == type)) {
            final PulleyJointDef pulley = PulleyJointDef();
            final double ratio = jfloat(data.n(13));
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > 0.0 ? ratio : 1.0));
            if (data.n(11) > 0.0) {
                pulley.lengthA = jfloat(jfloat(data.n(11)) / scale);
            }
            if (data.n(12) > 0.0) {
                pulley.lengthB = jfloat(jfloat(data.n(12)) / scale);
            }
            result = pulley;
        } else if (("Physics2::AddWheelJoint" == type)) {
            final WheelJointDef wheel = WheelJointDef();
            wheel.localAnchorA.set(localA);
            wheel.localAnchorB.set(localB);
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            wheel.frequencyHz = (data.n(8) > 0.0 ? jfloat(data.n(8)) : 1.0);
            wheel.dampingRatio = jfloat(JMath.maxDouble(0.0, data.n(9)));
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10));
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11));
            wheel.maxMotorTorque = jfloat(JMath.maxDouble(0.0, data.n(12)));
            result = wheel;
        } else if (("Physics2::AddWeldJoint" == type)) {
            final WeldJointDef weld = WeldJointDef();
            weld.localAnchorA.set(localA);
            weld.localAnchorB.set(localB);
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7));
            weld.frequencyHz = (data.n(8) > 0.0 ? jfloat(data.n(8)) : 1.0);
            weld.dampingRatio = jfloat(JMath.maxDouble(0.0, data.n(9)));
            result = weld;
        } else if (("Physics2::AddRopeJoint" == type)) {
            final RopeJointDef rope = RopeJointDef();
            rope.localAnchorA.set(localA);
            rope.localAnchorB.set(localB);
            rope.maxLength = (data.n(7) > 0.0 ? jfloat(jfloat(data.n(7)) / scale) : second.sub(first).length());
            result = rope;
        } else if (("Physics2::AddFrictionJoint" == type)) {
            final FrictionJointDef friction = FrictionJointDef();
            friction.localAnchorA.set(localA);
            friction.localAnchorB.set(localB);
            friction.maxForce = jfloat(JMath.maxDouble(0.0, data.n(7)));
            friction.maxTorque = jfloat(JMath.maxDouble(0.0, data.n(8)));
            result = friction;
        } else {
            throw JException('IllegalArgumentException', type);
        }
        result.bodyA = a;
        result.bodyB = b;
        result.collideConnected = GDPhysicsJoints.enabled(data.p(jint(data.parameterCount() - 2)));
        return result;
    }
}

