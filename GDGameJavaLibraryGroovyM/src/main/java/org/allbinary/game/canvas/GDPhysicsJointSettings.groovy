/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.HashMap;
import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.joints.Joint;
import org.jbox2d.dynamics.joints.DistanceJoint;
import org.jbox2d.dynamics.joints.FrictionJoint;
import org.jbox2d.dynamics.joints.GearJoint;
import org.jbox2d.dynamics.joints.MouseJoint;
import org.jbox2d.dynamics.joints.PrismaticJoint;
import org.jbox2d.dynamics.joints.PulleyJoint;
import org.jbox2d.dynamics.joints.RevoluteJoint;
import org.jbox2d.dynamics.joints.RopeJoint;
import org.jbox2d.dynamics.joints.WeldJoint;
import org.jbox2d.dynamics.joints.WheelJoint;

/** Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. */
@groovy.transform.CompileStatic
final class GDPhysicsJointSettings {
    private static double axisAngle(final Vec2 axis) {
        return Math.toDegrees(Math.atan2(axis.@y, axis.@x));
    }

    private static int id(final HashMap<Integer, Joint> joints, final Joint joint) {
        for (final Integer key : joints.keySet()) {
            if (joint === joints.get(key)) {
                return key;
            }
        }
        return 0;
    }

    @groovy.transform.PackageScope static double read(final HashMap<Integer, Joint> joints, final Joint joint, final String property, final float scale, final float inverseDt) {
        if (joint instanceof DistanceJoint) {
            final DistanceJoint current = ((DistanceJoint) joint);
            if ('DistanceJointDampingRatio'.equals(property)) {
                return current.getDampingRatio();
            }
            if ('DistanceJointFrequency'.equals(property)) {
                return current.getFrequency();
            }
            if ('DistanceJointLength'.equals(property)) {
                return ((float) (current.getLength() * scale));
            }
            return 0;
        }
        if (joint instanceof RevoluteJoint) {
            final RevoluteJoint current = ((RevoluteJoint) joint);
            if ('RevoluteJointReferenceAngle'.equals(property)) {
                return Math.toDegrees(current.getReferenceAngle());
            }
            if ('RevoluteJointAngle'.equals(property)) {
                return Math.toDegrees(current.getJointAngle());
            }
            if ('RevoluteJointSpeed'.equals(property)) {
                return Math.toDegrees(current.getJointSpeed());
            }
            if ('RevoluteJointMinAngle'.equals(property)) {
                return Math.toDegrees(current.getLowerLimit());
            }
            if ('RevoluteJointMaxAngle'.equals(property)) {
                return Math.toDegrees(current.getUpperLimit());
            }
            if ('RevoluteJointMaxMotorTorque'.equals(property)) {
                return current.getMaxMotorTorque();
            }
            if ('RevoluteJointMotorTorque'.equals(property)) {
                return current.getMotorTorque(inverseDt);
            }
            if ('RevoluteJointMotorSpeed'.equals(property)) {
                return Math.toDegrees(current.getMotorSpeed());
            }
            if ('RevoluteJointMotorEnabled'.equals(property)) {
                return current.isMotorEnabled() ? 1 : 0;
            }
            if ('RevoluteJointLimitsEnabled'.equals(property)) {
                return current.isLimitEnabled() ? 1 : 0;
            }
            return 0;
        }
        if (joint instanceof PrismaticJoint) {
            final PrismaticJoint current = ((PrismaticJoint) joint);
            if ('PrismaticJointAxisAngle'.equals(property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
            }
            if ('PrismaticJointSpeed'.equals(property)) {
                return ((float) (current.getJointSpeed() * scale));
            }
            if ('PrismaticJointTranslation'.equals(property)) {
                return ((float) (current.getJointTranslation() * scale));
            }
            if ('PrismaticJointReferenceAngle'.equals(property)) {
                return Math.toDegrees(current.getReferenceAngle());
            }
            if ('PrismaticJointMinTranslation'.equals(property)) {
                return ((float) (current.getLowerLimit() * scale));
            }
            if ('PrismaticJointMaxTranslation'.equals(property)) {
                return ((float) (current.getUpperLimit() * scale));
            }
            if ('PrismaticJointMotorForce'.equals(property)) {
                return current.getMotorForce(inverseDt);
            }
            if ('PrismaticJointMotorSpeed'.equals(property)) {
                return ((float) (current.getMotorSpeed() * scale));
            }
            if ('PrismaticJointMaxMotorForce'.equals(property)) {
                return current.getMaxMotorForce();
            }
            if ('PrismaticJointMotorEnabled'.equals(property)) {
                return current.isMotorEnabled() ? 1 : 0;
            }
            if ('PrismaticJointLimitsEnabled'.equals(property)) {
                return current.isLimitEnabled() ? 1 : 0;
            }
            return 0;
        }
        if (joint instanceof PulleyJoint) {
            final PulleyJoint current = ((PulleyJoint) joint);
            if ('PulleyJointFirstLength'.equals(property)) {
                return ((float) (current.getLengthA() * scale));
            }
            if ('PulleyJointSecondLength'.equals(property)) {
                return ((float) (current.getLengthB() * scale));
            }
            if ('PulleyJointFirstGroundAnchorX'.equals(property)) {
                return ((float) (current.getGroundAnchorA().@x * scale));
            }
            if ('PulleyJointFirstGroundAnchorY'.equals(property)) {
                return ((float) (current.getGroundAnchorA().@y * scale));
            }
            if ('PulleyJointSecondGroundAnchorX'.equals(property)) {
                return ((float) (current.getGroundAnchorB().@x * scale));
            }
            if ('PulleyJointSecondGroundAnchorY'.equals(property)) {
                return ((float) (current.getGroundAnchorB().@y * scale));
            }
            if ('PulleyJointRatio'.equals(property)) {
                return current.getRatio();
            }
            return 0;
        }
        if (joint instanceof GearJoint) {
            final GearJoint current = ((GearJoint) joint);
            if ('GearJointRatio'.equals(property)) {
                return current.getRatio();
            }
            if ('GearJointFirstJoint'.equals(property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint1());
            }
            if ('GearJointSecondJoint'.equals(property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint2());
            }
            return 0;
        }
        if (joint instanceof MouseJoint) {
            final MouseJoint current = ((MouseJoint) joint);
            if ('MouseJointTargetX'.equals(property)) {
                return ((float) (current.getTarget().@x * scale));
            }
            if ('MouseJointTargetY'.equals(property)) {
                return ((float) (current.getTarget().@y * scale));
            }
            if ('MouseJointMaxForce'.equals(property)) {
                return current.getMaxForce();
            }
            if ('MouseJointFrequency'.equals(property)) {
                return current.getFrequency();
            }
            if ('MouseJointDampingRatio'.equals(property)) {
                return current.getDampingRatio();
            }
            return 0;
        }
        if (joint instanceof WheelJoint) {
            final WheelJoint current = ((WheelJoint) joint);
            if ('WheelJointAxisAngle'.equals(property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
            }
            if ('WheelJointTranslation'.equals(property)) {
                return ((float) (current.getJointTranslation() * scale));
            }
            if ('WheelJointSpeed'.equals(property)) {
                return Math.toDegrees(current.getJointSpeed());
            }
            if ('WheelJointMaxMotorTorque'.equals(property)) {
                return current.getMaxMotorTorque();
            }
            if ('WheelJointMotorTorque'.equals(property)) {
                return current.getMotorTorque(inverseDt);
            }
            if ('WheelJointMotorSpeed'.equals(property)) {
                return Math.toDegrees(current.getMotorSpeed());
            }
            if ('WheelJointFrequency'.equals(property)) {
                return current.getSpringFrequencyHz();
            }
            if ('WheelJointDampingRatio'.equals(property)) {
                return current.getSpringDampingRatio();
            }
            if ('WheelJointMotorEnabled'.equals(property)) {
                return current.isMotorEnabled() ? 1 : 0;
            }
            return 0;
        }
        if (joint instanceof FrictionJoint) {
            final FrictionJoint current = ((FrictionJoint) joint);
            if ('FrictionJointMaxForce'.equals(property)) {
                return current.getMaxForce();
            }
            if ('FrictionJointMaxTorque'.equals(property)) {
                return current.getMaxTorque();
            }
            return 0;
        }
        if (joint instanceof RopeJoint) {
            final RopeJoint current = ((RopeJoint) joint);
            if ('RopeJointMaxLength'.equals(property)) {
                return ((float) (current.getMaxLength() * scale));
            }
            return 0;
        }
        if (joint instanceof WeldJoint) {
            final WeldJoint current = ((WeldJoint) joint);
            if ('WeldJointReferenceAngle'.equals(property)) {
                return Math.toDegrees(current.getReferenceAngle());
            }
            if ('WeldJointFrequency'.equals(property)) {
                return current.getFrequency();
            }
            if ('WeldJointDampingRatio'.equals(property)) {
                return current.getDampingRatio();
            }
            return 0;
        }
        return 0;
    }

    @groovy.transform.PackageScope static void update(final Joint joint, final String property, final double value, final float scale) {
        if (Double.isNaN(value) || Double.isInfinite(value)) {
            return;
        }
        final float v = ((float) value);
        if (joint instanceof DistanceJoint) {
            final DistanceJoint target = ((DistanceJoint) joint);
            if (property.equals('DistanceJointLength') && v > 0) {
                target.setLength(((float) (v / scale)));
            } else if (property.equals('DistanceJointFrequency') && v >= 0) {
                target.setFrequency(v);
            } else if (property.equals('DistanceJointDampingRatio') && v >= 0) {
                target.setDampingRatio(v);
            }
        } else if (joint instanceof RevoluteJoint) {
            final RevoluteJoint target = ((RevoluteJoint) joint);
            if (property.equals('RevoluteJointMaxMotorTorque') && v >= 0) {
                target.setMaxMotorTorque(v);
            } else if (property.equals('RevoluteJointMotorSpeed')) {
                target.setMotorSpeed(((float) Math.toRadians(value)));
            }
        } else if (joint instanceof PrismaticJoint) {
            final PrismaticJoint target = ((PrismaticJoint) joint);
            if (property.equals('PrismaticJointMaxMotorForce') && v >= 0) {
                target.setMaxMotorForce(v);
            } else if (property.equals('PrismaticJointMotorSpeed')) {
                target.setMotorSpeed(((float) (v / scale)));
            }
        } else if (joint instanceof MouseJoint) {
            final MouseJoint target = ((MouseJoint) joint);
            if (property.equals('MouseJointFrequency') && v >= 0) {
                target.setFrequency(v);
            } else if (property.equals('MouseJointDampingRatio') && v >= 0) {
                target.setDampingRatio(v);
            } else if (property.equals('MouseJointMaxForce') && v >= 0) {
                target.setMaxForce(v);
            }
        } else if (joint instanceof WheelJoint) {
            final WheelJoint target = ((WheelJoint) joint);
            if (property.equals('WheelJointFrequency') && v >= 0) {
                target.setSpringFrequencyHz(v);
            } else if (property.equals('WheelJointDampingRatio') && v >= 0) {
                target.setSpringDampingRatio(v);
            } else if (property.equals('WheelJointMaxMotorTorque') && v >= 0) {
                target.setMaxMotorTorque(v);
            } else if (property.equals('WheelJointMotorSpeed')) {
                target.setMotorSpeed(((float) Math.toRadians(value)));
            }
        } else if (joint instanceof WeldJoint) {
            final WeldJoint target = ((WeldJoint) joint);
            if (property.equals('WeldJointFrequency') && v >= 0) {
                target.setFrequency(v);
            } else if (property.equals('WeldJointDampingRatio') && v >= 0) {
                target.setDampingRatio(v);
            }
        } else if (joint instanceof FrictionJoint) {
            final FrictionJoint target = ((FrictionJoint) joint);
            if (property.equals('FrictionJointMaxTorque') && v >= 0) {
                target.setMaxTorque(v);
            } else if (property.equals('FrictionJointMaxForce') && v >= 0) {
                target.setMaxForce(v);
            }
        } else if (joint instanceof GearJoint && property.equals('GearJointRatio')) {
            (((GearJoint) joint)).setRatio(v);
        } else if (joint instanceof RopeJoint && property.equals('RopeJointMaxLength') && v > 0) {
            (((RopeJoint) joint)).setMaxLength(((float) (v / scale)));
        }
    }

}


