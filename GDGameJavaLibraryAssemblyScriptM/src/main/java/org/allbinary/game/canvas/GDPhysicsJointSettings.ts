// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.HashMap
// import org.jbox2d.common.Vec2
// import org.jbox2d.dynamics.joints.Joint
// import org.jbox2d.dynamics.joints.DistanceJoint
// import org.jbox2d.dynamics.joints.FrictionJoint
// import org.jbox2d.dynamics.joints.GearJoint
// import org.jbox2d.dynamics.joints.MouseJoint
// import org.jbox2d.dynamics.joints.PrismaticJoint
// import org.jbox2d.dynamics.joints.PulleyJoint
// import org.jbox2d.dynamics.joints.RevoluteJoint
// import org.jbox2d.dynamics.joints.RopeJoint
// import org.jbox2d.dynamics.joints.WeldJoint
// import org.jbox2d.dynamics.joints.WheelJoint

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
@global export class GDPhysicsJointSettings extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPhysicsJointSettings";
    }

    jinit_GDPhysicsJointSettings_0(): GDPhysicsJointSettings {
        super.jinit_JObject_0();
        return this;
    }
    

    static axisAngle(axis: Vec2 | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.toDegrees(JMath.atan2(axis!.y, axis!.x));
    }
    

    static id(joints: JHashMap | null, joint: Joint | null): i32 {
        if (JThrowable.pending !== null) return 0;
        const jiterable_1 = joints!.keySet(); if (JThrowable.pending !== null) return 0;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let key: JInteger | null = changetype<JInteger | null>(jiterator_1.next());
            if (joint == joints!.get(key)) { if (JThrowable.pending !== null) return 0;
                return key;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    static read(joints: JHashMap | null, joint: Joint | null, property: string | null, scale: f32, inverseDt: f32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof DistanceJoint)) {
            let current: DistanceJoint | null = changetype<DistanceJoint | null>(joint);
            switch (property) {
                case "DistanceJointDampingRatio":
                    return current!.getDampingRatio();
                case "DistanceJointFrequency":
                    return current!.getFrequency();
                case "DistanceJointLength":
                    return current!.getLength() * scale;
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof RevoluteJoint)) {
            let current: RevoluteJoint | null = changetype<RevoluteJoint | null>(joint);
            switch (property) {
                case "RevoluteJointReferenceAngle":
                    return JMath.toDegrees(current!.getReferenceAngle());
                case "RevoluteJointAngle":
                    return JMath.toDegrees(current!.getJointAngle());
                case "RevoluteJointSpeed":
                    return JMath.toDegrees(current!.getJointSpeed());
                case "RevoluteJointMinAngle":
                    return JMath.toDegrees(current!.getLowerLimit());
                case "RevoluteJointMaxAngle":
                    return JMath.toDegrees(current!.getUpperLimit());
                case "RevoluteJointMaxMotorTorque":
                    return current!.getMaxMotorTorque();
                case "RevoluteJointMotorTorque":
                    return current!.getMotorTorque(inverseDt);
                case "RevoluteJointMotorSpeed":
                    return JMath.toDegrees(current!.getMotorSpeed());
                case "RevoluteJointMotorEnabled":
                    return (<f64>((current!.isMotorEnabled() ? 1 : 0)));
                case "RevoluteJointLimitsEnabled":
                    return (<f64>((current!.isLimitEnabled() ? 1 : 0)));
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof PrismaticJoint)) {
            let current: PrismaticJoint | null = changetype<PrismaticJoint | null>(joint);
            switch (property) {
                case "PrismaticJointAxisAngle":
                    return GDPhysicsJointSettings.axisAngle(current!.getLocalAxisA());
                case "PrismaticJointSpeed":
                    return current!.getJointSpeed() * scale;
                case "PrismaticJointTranslation":
                    return current!.getJointTranslation() * scale;
                case "PrismaticJointReferenceAngle":
                    return JMath.toDegrees(current!.getReferenceAngle());
                case "PrismaticJointMinTranslation":
                    return current!.getLowerLimit() * scale;
                case "PrismaticJointMaxTranslation":
                    return current!.getUpperLimit() * scale;
                case "PrismaticJointMotorForce":
                    return current!.getMotorForce(inverseDt);
                case "PrismaticJointMotorSpeed":
                    return current!.getMotorSpeed() * scale;
                case "PrismaticJointMaxMotorForce":
                    return current!.getMaxMotorForce();
                case "PrismaticJointMotorEnabled":
                    return (<f64>((current!.isMotorEnabled() ? 1 : 0)));
                case "PrismaticJointLimitsEnabled":
                    return (<f64>((current!.isLimitEnabled() ? 1 : 0)));
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof PulleyJoint)) {
            let current: PulleyJoint | null = changetype<PulleyJoint | null>(joint);
            switch (property) {
                case "PulleyJointFirstLength":
                    return current!.getLengthA() * scale;
                case "PulleyJointSecondLength":
                    return current!.getLengthB() * scale;
                case "PulleyJointFirstGroundAnchorX":
                    return jnp(current!.getGroundAnchorA()).x * scale;
                case "PulleyJointFirstGroundAnchorY":
                    return jnp(current!.getGroundAnchorA()).y * scale;
                case "PulleyJointSecondGroundAnchorX":
                    return jnp(current!.getGroundAnchorB()).x * scale;
                case "PulleyJointSecondGroundAnchorY":
                    return jnp(current!.getGroundAnchorB()).y * scale;
                case "PulleyJointRatio":
                    return current!.getRatio();
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof GearJoint)) {
            let current: GearJoint | null = changetype<GearJoint | null>(joint);
            switch (property) {
                case "GearJointRatio":
                    return current!.getRatio();
                case "GearJointFirstJoint":
                    return GDPhysicsJointSettings.id(joints, current!.getJoint1());
                case "GearJointSecondJoint":
                    return GDPhysicsJointSettings.id(joints, current!.getJoint2());
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof MouseJoint)) {
            let current: MouseJoint | null = changetype<MouseJoint | null>(joint);
            switch (property) {
                case "MouseJointTargetX":
                    return jnp(current!.getTarget()).x * scale;
                case "MouseJointTargetY":
                    return jnp(current!.getTarget()).y * scale;
                case "MouseJointMaxForce":
                    return current!.getMaxForce();
                case "MouseJointFrequency":
                    return current!.getFrequency();
                case "MouseJointDampingRatio":
                    return current!.getDampingRatio();
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof WheelJoint)) {
            let current: WheelJoint | null = changetype<WheelJoint | null>(joint);
            switch (property) {
                case "WheelJointAxisAngle":
                    return GDPhysicsJointSettings.axisAngle(current!.getLocalAxisA());
                case "WheelJointTranslation":
                    return current!.getJointTranslation() * scale;
                case "WheelJointSpeed":
                    return JMath.toDegrees(current!.getJointSpeed());
                case "WheelJointMaxMotorTorque":
                    return current!.getMaxMotorTorque();
                case "WheelJointMotorTorque":
                    return current!.getMotorTorque(inverseDt);
                case "WheelJointMotorSpeed":
                    return JMath.toDegrees(current!.getMotorSpeed());
                case "WheelJointFrequency":
                    return current!.getSpringFrequencyHz();
                case "WheelJointDampingRatio":
                    return current!.getSpringDampingRatio();
                case "WheelJointMotorEnabled":
                    return (<f64>((current!.isMotorEnabled() ? 1 : 0)));
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof FrictionJoint)) {
            let current: FrictionJoint | null = changetype<FrictionJoint | null>(joint);
            switch (property) {
                case "FrictionJointMaxForce":
                    return current!.getMaxForce();
                case "FrictionJointMaxTorque":
                    return current!.getMaxTorque();
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof RopeJoint)) {
            let current: RopeJoint | null = changetype<RopeJoint | null>(joint);
            switch (property) {
                case "RopeJointMaxLength":
                    return current!.getMaxLength() * scale;
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof WeldJoint)) {
            let current: WeldJoint | null = changetype<WeldJoint | null>(joint);
            switch (property) {
                case "WeldJointReferenceAngle":
                    return JMath.toDegrees(current!.getReferenceAngle());
                case "WeldJointFrequency":
                    return current!.getFrequency();
                case "WeldJointDampingRatio":
                    return current!.getDampingRatio();
                default:
                    return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    static update(joint: Joint | null, property: string | null, value: f64, scale: f32): void {
        if (JThrowable.pending !== null) return;
        if (!JDouble.isFinite(value)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let v: f32 = (<f32>(value));
        if ((joint instanceof DistanceJoint)) {
            let target: DistanceJoint | null = changetype<DistanceJoint | null>(joint);
            if (JString.equals1(property, "DistanceJointLength") && v > (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setLength(v / scale); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "DistanceJointFrequency") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setFrequency(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "DistanceJointDampingRatio") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setDampingRatio(v); if (JThrowable.pending !== null) return;
            } } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof RevoluteJoint)) {
            let target: RevoluteJoint | null = changetype<RevoluteJoint | null>(joint);
            if (JString.equals1(property, "RevoluteJointMaxMotorTorque") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setMaxMotorTorque(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "RevoluteJointMotorSpeed")) { if (JThrowable.pending !== null) return;
                target!.setMotorSpeed((<f32>(JMath.toRadians(value)))); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof PrismaticJoint)) {
            let target: PrismaticJoint | null = changetype<PrismaticJoint | null>(joint);
            if (JString.equals1(property, "PrismaticJointMaxMotorForce") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setMaxMotorForce(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "PrismaticJointMotorSpeed")) { if (JThrowable.pending !== null) return;
                target!.setMotorSpeed(v / scale); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof MouseJoint)) {
            let target: MouseJoint | null = changetype<MouseJoint | null>(joint);
            if (JString.equals1(property, "MouseJointFrequency") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setFrequency(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "MouseJointDampingRatio") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setDampingRatio(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "MouseJointMaxForce") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setMaxForce(v); if (JThrowable.pending !== null) return;
            } } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof WheelJoint)) {
            let target: WheelJoint | null = changetype<WheelJoint | null>(joint);
            if (JString.equals1(property, "WheelJointFrequency") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setSpringFrequencyHz(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "WheelJointDampingRatio") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setSpringDampingRatio(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "WheelJointMaxMotorTorque") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setMaxMotorTorque(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "WheelJointMotorSpeed")) { if (JThrowable.pending !== null) return;
                target!.setMotorSpeed((<f32>(JMath.toRadians(value)))); if (JThrowable.pending !== null) return;
            } } } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof WeldJoint)) {
            let target: WeldJoint | null = changetype<WeldJoint | null>(joint);
            if (JString.equals1(property, "WeldJointFrequency") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setFrequency(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "WeldJointDampingRatio") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setDampingRatio(v); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof FrictionJoint)) {
            let target: FrictionJoint | null = changetype<FrictionJoint | null>(joint);
            if (JString.equals1(property, "FrictionJointMaxTorque") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setMaxTorque(v); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "FrictionJointMaxForce") && v >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                target!.setMaxForce(v); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } else if ((joint instanceof GearJoint) && JString.equals1(property, "GearJointRatio")) { if (JThrowable.pending !== null) return;
            (changetype<GearJoint | null>(joint))!.setRatio(v); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if ((joint instanceof RopeJoint) && JString.equals1(property, "RopeJointMaxLength") && v > (<f32>0.0)) { if (JThrowable.pending !== null) return;
            (changetype<RopeJoint | null>(joint))!.setMaxLength(v / scale); if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
    }
}

