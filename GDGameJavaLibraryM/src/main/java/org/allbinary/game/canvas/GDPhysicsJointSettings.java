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
final class GDPhysicsJointSettings {
    private static double axisAngle(final Vec2 axis) {
        return Math.toDegrees(Math.atan2(axis.y,axis.x));
    }

    private static int id(final HashMap<Integer,Joint> joints, final Joint joint) {
        for (final Integer key : joints.keySet()) {
            if (joint==joints.get(key)) { return key; }
        }
        return 0;
    }

    static double read(final HashMap<Integer,Joint> joints, final Joint joint, final String property,
            final float scale, final float inverseDt) {
        if (joint instanceof DistanceJoint) {
            final DistanceJoint current = (DistanceJoint)joint;
            switch (property) {
                case "DistanceJointDampingRatio": return current.getDampingRatio();
                case "DistanceJointFrequency": return current.getFrequency();
                case "DistanceJointLength": return current.getLength()*scale;
                default: return 0;
            }
        }
        if (joint instanceof RevoluteJoint) {
            final RevoluteJoint current = (RevoluteJoint)joint;
            switch (property) {
                case "RevoluteJointReferenceAngle": return Math.toDegrees(current.getReferenceAngle());
                case "RevoluteJointAngle": return Math.toDegrees(current.getJointAngle());
                case "RevoluteJointSpeed": return Math.toDegrees(current.getJointSpeed());
                case "RevoluteJointMinAngle": return Math.toDegrees(current.getLowerLimit());
                case "RevoluteJointMaxAngle": return Math.toDegrees(current.getUpperLimit());
                case "RevoluteJointMaxMotorTorque": return current.getMaxMotorTorque();
                case "RevoluteJointMotorTorque": return current.getMotorTorque(inverseDt);
                case "RevoluteJointMotorSpeed": return Math.toDegrees(current.getMotorSpeed());
                case "RevoluteJointMotorEnabled": return current.isMotorEnabled()?1:0;
                case "RevoluteJointLimitsEnabled": return current.isLimitEnabled()?1:0;
                default: return 0;
            }
        }
        if (joint instanceof PrismaticJoint) {
            final PrismaticJoint current = (PrismaticJoint)joint;
            switch (property) {
                case "PrismaticJointAxisAngle": return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
                case "PrismaticJointSpeed": return current.getJointSpeed()*scale;
                case "PrismaticJointTranslation": return current.getJointTranslation()*scale;
                case "PrismaticJointReferenceAngle": return Math.toDegrees(current.getReferenceAngle());
                case "PrismaticJointMinTranslation": return current.getLowerLimit()*scale;
                case "PrismaticJointMaxTranslation": return current.getUpperLimit()*scale;
                case "PrismaticJointMotorForce": return current.getMotorForce(inverseDt);
                case "PrismaticJointMotorSpeed": return current.getMotorSpeed()*scale;
                case "PrismaticJointMaxMotorForce": return current.getMaxMotorForce();
                case "PrismaticJointMotorEnabled": return current.isMotorEnabled()?1:0;
                case "PrismaticJointLimitsEnabled": return current.isLimitEnabled()?1:0;
                default: return 0;
            }
        }
        if (joint instanceof PulleyJoint) {
            final PulleyJoint current = (PulleyJoint)joint;
            switch (property) {
                case "PulleyJointFirstLength": return current.getLengthA()*scale;
                case "PulleyJointSecondLength": return current.getLengthB()*scale;
                case "PulleyJointFirstGroundAnchorX": return current.getGroundAnchorA().x*scale;
                case "PulleyJointFirstGroundAnchorY": return current.getGroundAnchorA().y*scale;
                case "PulleyJointSecondGroundAnchorX": return current.getGroundAnchorB().x*scale;
                case "PulleyJointSecondGroundAnchorY": return current.getGroundAnchorB().y*scale;
                case "PulleyJointRatio": return current.getRatio();
                default: return 0;
            }
        }
        if (joint instanceof GearJoint) {
            final GearJoint current = (GearJoint)joint;
            switch (property) {
                case "GearJointRatio": return current.getRatio();
                case "GearJointFirstJoint": return GDPhysicsJointSettings.id(joints,current.getJoint1());
                case "GearJointSecondJoint": return GDPhysicsJointSettings.id(joints,current.getJoint2());
                default: return 0;
            }
        }
        if (joint instanceof MouseJoint) {
            final MouseJoint current = (MouseJoint)joint;
            switch (property) {
                case "MouseJointTargetX": return current.getTarget().x*scale;
                case "MouseJointTargetY": return current.getTarget().y*scale;
                case "MouseJointMaxForce": return current.getMaxForce();
                case "MouseJointFrequency": return current.getFrequency();
                case "MouseJointDampingRatio": return current.getDampingRatio();
                default: return 0;
            }
        }
        if (joint instanceof WheelJoint) {
            final WheelJoint current = (WheelJoint)joint;
            switch (property) {
                case "WheelJointAxisAngle": return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
                case "WheelJointTranslation": return current.getJointTranslation()*scale;
                case "WheelJointSpeed": return Math.toDegrees(current.getJointSpeed());
                case "WheelJointMaxMotorTorque": return current.getMaxMotorTorque();
                case "WheelJointMotorTorque": return current.getMotorTorque(inverseDt);
                case "WheelJointMotorSpeed": return Math.toDegrees(current.getMotorSpeed());
                case "WheelJointFrequency": return current.getSpringFrequencyHz();
                case "WheelJointDampingRatio": return current.getSpringDampingRatio();
                case "WheelJointMotorEnabled": return current.isMotorEnabled()?1:0;
                default: return 0;
            }
        }
        if (joint instanceof FrictionJoint) {
            final FrictionJoint current = (FrictionJoint)joint;
            switch (property) {
                case "FrictionJointMaxForce": return current.getMaxForce();
                case "FrictionJointMaxTorque": return current.getMaxTorque();
                default: return 0;
            }
        }
        if (joint instanceof RopeJoint) {
            final RopeJoint current = (RopeJoint)joint;
            switch (property) {
                case "RopeJointMaxLength": return current.getMaxLength()*scale;
                default: return 0;
            }
        }
        if (joint instanceof WeldJoint) {
            final WeldJoint current = (WeldJoint)joint;
            switch (property) {
                case "WeldJointReferenceAngle": return Math.toDegrees(current.getReferenceAngle());
                case "WeldJointFrequency": return current.getFrequency();
                case "WeldJointDampingRatio": return current.getDampingRatio();
                default: return 0;
            }
        }
        return 0;
    }

    static void update(final Joint joint, final String property, final double value, final float scale) {
        if (!Double.isFinite(value)) { return; }
        final float v = (float)value;
        if (joint instanceof DistanceJoint) {
            final DistanceJoint target = (DistanceJoint)joint;
            if (property.equals("DistanceJointLength") && v>0) { target.setLength(v/scale); }
            else if (property.equals("DistanceJointFrequency") && v>=0) { target.setFrequency(v); }
            else if (property.equals("DistanceJointDampingRatio") && v>=0) { target.setDampingRatio(v); }
        } else if (joint instanceof RevoluteJoint) {
            final RevoluteJoint target = (RevoluteJoint)joint;
            if (property.equals("RevoluteJointMaxMotorTorque") && v>=0) { target.setMaxMotorTorque(v); }
            else if (property.equals("RevoluteJointMotorSpeed")) { target.setMotorSpeed((float)Math.toRadians(value)); }
        } else if (joint instanceof PrismaticJoint) {
            final PrismaticJoint target = (PrismaticJoint)joint;
            if (property.equals("PrismaticJointMaxMotorForce") && v>=0) { target.setMaxMotorForce(v); }
            else if (property.equals("PrismaticJointMotorSpeed")) { target.setMotorSpeed(v/scale); }
        } else if (joint instanceof MouseJoint) {
            final MouseJoint target = (MouseJoint)joint;
            if (property.equals("MouseJointFrequency") && v>=0) { target.setFrequency(v); }
            else if (property.equals("MouseJointDampingRatio") && v>=0) { target.setDampingRatio(v); }
            else if (property.equals("MouseJointMaxForce") && v>=0) { target.setMaxForce(v); }
        } else if (joint instanceof WheelJoint) {
            final WheelJoint target = (WheelJoint)joint;
            if (property.equals("WheelJointFrequency") && v>=0) { target.setSpringFrequencyHz(v); }
            else if (property.equals("WheelJointDampingRatio") && v>=0) { target.setSpringDampingRatio(v); }
            else if (property.equals("WheelJointMaxMotorTorque") && v>=0) { target.setMaxMotorTorque(v); }
            else if (property.equals("WheelJointMotorSpeed")) { target.setMotorSpeed((float)Math.toRadians(value)); }
        } else if (joint instanceof WeldJoint) {
            final WeldJoint target = (WeldJoint)joint;
            if (property.equals("WeldJointFrequency") && v>=0) { target.setFrequency(v); }
            else if (property.equals("WeldJointDampingRatio") && v>=0) { target.setDampingRatio(v); }
        } else if (joint instanceof FrictionJoint) {
            final FrictionJoint target = (FrictionJoint)joint;
            if (property.equals("FrictionJointMaxTorque") && v>=0) { target.setMaxTorque(v); }
            else if (property.equals("FrictionJointMaxForce") && v>=0) { target.setMaxForce(v); }
        } else if (joint instanceof GearJoint && property.equals("GearJointRatio")) {
            ((GearJoint)joint).setRatio(v);
        } else if (joint instanceof RopeJoint && property.equals("RopeJointMaxLength") && v>0) {
            ((RopeJoint)joint).setMaxLength(v/scale);
        }
    }
}
