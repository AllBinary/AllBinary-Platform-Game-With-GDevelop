/* Generated Code Do Not Modify */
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

/** Build a constraint from the two independent world-space anchors supplied by Physics2. */
@groovy.transform.CompileStatic
final class GDPhysicsJoints {
    private GDPhysicsJoints() {
    }

    @groovy.transform.PackageScope static boolean enabled(final String value) {
        return 'yes'.equalsIgnoreCase(value) || '1'.equals(value) || Boolean.parseBoolean(value);
    }

    private static float angle(final double degrees) {
        return ((float) Math.toRadians(degrees));
    }

    private static Vec2 axis(final Body owner, final double degrees) {
        final double angle = Math.toRadians(degrees) - owner.getAngle();
        return Vec2.of(((float) Math.cos(angle)), ((float) Math.sin(angle)));
    }

    private static Vec2 position(final GDInstruction action, final int index, final float scale) throws Exception {
        return Vec2.of(((float) (((float) action.n(index)) / scale)), ((float) (((float) action.n(index + 1)) / scale)));
    }

    @groovy.transform.PackageScope static JointDef create(final String type, final Body a, final Body b, final GDInstruction data, final float scale) throws Exception {
        final Vec2 first = GDPhysicsJoints.position(data, 2, scale);
        final Vec2 second = GDPhysicsJoints.position(data, 5, scale);
        final Vec2 localA = a.getLocalPoint(first);
        final Vec2 localB = b.getLocalPoint(second);
        final JointDef result;
        if ('Physics2::AddDistanceJoint'.equals(type)) {
            final DistanceJointDef distance = new DistanceJointDef();
            distance.initialize(a, b, first, second);
            if (data.n(7) > 0) {
                distance.length = ((float) (((float) data.n(7)) / scale));
            }
            distance.@frequencyHz = ((float) Math.max(0, data.n(8)));
            distance.@dampingRatio = data.p(9).length() == 0 ? 1 : ((float) Math.max(0, data.n(9)));
            result = distance;
        } else if ('Physics2::AddRevoluteJointBetweenTwoBodies'.equals(type)) {
            final RevoluteJointDef pivot = new RevoluteJointDef();
            pivot.@localAnchorA.set(localA);
            pivot.@localAnchorB.set(localB);
            pivot.@enableLimit = GDPhysicsJoints.enabled(data.p(7));
            pivot.@referenceAngle = GDPhysicsJoints.angle(data.n(8));
            pivot.@lowerAngle = GDPhysicsJoints.angle(data.n(9));
            pivot.@upperAngle = GDPhysicsJoints.angle(data.n(10));
            pivot.@enableMotor = GDPhysicsJoints.enabled(data.p(11));
            pivot.@motorSpeed = GDPhysicsJoints.angle(data.n(12));
            pivot.@maxMotorTorque = ((float) Math.max(0, data.n(13)));
            result = pivot;
        } else if ('Physics2::AddPrismaticJoint'.equals(type)) {
            final PrismaticJointDef slider = new PrismaticJointDef();
            slider.@localAnchorA.set(localA);
            slider.@localAnchorB.set(localB);
            slider.@localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            slider.@referenceAngle = GDPhysicsJoints.angle(data.n(8));
            slider.@enableLimit = GDPhysicsJoints.enabled(data.p(9));
            slider.@lowerTranslation = ((float) (((float) data.n(10)) / scale));
            slider.@upperTranslation = ((float) (((float) data.n(11)) / scale));
            slider.@enableMotor = GDPhysicsJoints.enabled(data.p(12));
            slider.@motorSpeed = ((float) (((float) data.n(13)) / scale));
            slider.@maxMotorForce = ((float) Math.max(0, data.n(14)));
            result = slider;
        } else if ('Physics2::AddPulleyJoint'.equals(type)) {
            final PulleyJointDef pulley = new PulleyJointDef();
            final float ratio = ((float) data.n(13));
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, ratio > 0 ? ratio : 1);
            if (data.n(11) > 0) {
                pulley.@lengthA = ((float) (((float) data.n(11)) / scale));
            }
            if (data.n(12) > 0) {
                pulley.@lengthB = ((float) (((float) data.n(12)) / scale));
            }
            result = pulley;
        } else if ('Physics2::AddWheelJoint'.equals(type)) {
            final WheelJointDef wheel = new WheelJointDef();
            wheel.@localAnchorA.set(localA);
            wheel.@localAnchorB.set(localB);
            wheel.@localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)));
            wheel.@frequencyHz = data.n(8) > 0 ? ((float) data.n(8)) : 1;
            wheel.@dampingRatio = ((float) Math.max(0, data.n(9)));
            wheel.@enableMotor = GDPhysicsJoints.enabled(data.p(10));
            wheel.@motorSpeed = GDPhysicsJoints.angle(data.n(11));
            wheel.@maxMotorTorque = ((float) Math.max(0, data.n(12)));
            result = wheel;
        } else if ('Physics2::AddWeldJoint'.equals(type)) {
            final WeldJointDef weld = new WeldJointDef();
            weld.@localAnchorA.set(localA);
            weld.@localAnchorB.set(localB);
            weld.@referenceAngle = GDPhysicsJoints.angle(data.n(7));
            weld.@frequencyHz = data.n(8) > 0 ? ((float) data.n(8)) : 1;
            weld.@dampingRatio = ((float) Math.max(0, data.n(9)));
            result = weld;
        } else if ('Physics2::AddRopeJoint'.equals(type)) {
            final RopeJointDef rope = new RopeJointDef();
            rope.@localAnchorA.set(localA);
            rope.@localAnchorB.set(localB);
            rope.@maxLength = data.n(7) > 0 ? ((float) (((float) data.n(7)) / scale)) : second.sub(first).length();
            result = rope;
        } else if ('Physics2::AddFrictionJoint'.equals(type)) {
            final FrictionJointDef friction = new FrictionJointDef();
            friction.@localAnchorA.set(localA);
            friction.@localAnchorB.set(localB);
            friction.@maxForce = ((float) Math.max(0, data.n(7)));
            friction.@maxTorque = ((float) Math.max(0, data.n(8)));
            result = friction;
        } else {
            throw new IllegalArgumentException(type);
        }
        result.@bodyA = a;
        result.@bodyB = b;
        result.@collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2));
        return result;
    }

}


