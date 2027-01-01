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
            if (JString.equals1("DistanceJointDampingRatio", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getDampingRatio()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("DistanceJointFrequency", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getFrequency()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("DistanceJointLength", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getLength() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof RevoluteJoint)) {
            let current: RevoluteJoint | null = changetype<RevoluteJoint | null>(joint);
            if (JString.equals1("RevoluteJointReferenceAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getReferenceAngle());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getJointAngle());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointSpeed", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getJointSpeed());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointMinAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getLowerLimit());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointMaxAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getUpperLimit());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointMaxMotorTorque", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxMotorTorque()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointMotorTorque", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMotorTorque(inverseDt)));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointMotorSpeed", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getMotorSpeed());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointMotorEnabled", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>((current!.isMotorEnabled() ? 1 : 0)));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("RevoluteJointLimitsEnabled", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>((current!.isLimitEnabled() ? 1 : 0)));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof PrismaticJoint)) {
            let current: PrismaticJoint | null = changetype<PrismaticJoint | null>(joint);
            if (JString.equals1("PrismaticJointAxisAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return GDPhysicsJointSettings.axisAngle(current!.getLocalAxisA());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointSpeed", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getJointSpeed() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointTranslation", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getJointTranslation() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointReferenceAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getReferenceAngle());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointMinTranslation", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getLowerLimit() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointMaxTranslation", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getUpperLimit() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointMotorForce", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMotorForce(inverseDt)));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointMotorSpeed", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMotorSpeed() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointMaxMotorForce", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxMotorForce()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointMotorEnabled", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>((current!.isMotorEnabled() ? 1 : 0)));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PrismaticJointLimitsEnabled", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>((current!.isLimitEnabled() ? 1 : 0)));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof PulleyJoint)) {
            let current: PulleyJoint | null = changetype<PulleyJoint | null>(joint);
            if (JString.equals1("PulleyJointFirstLength", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getLengthA() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PulleyJointSecondLength", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getLengthB() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PulleyJointFirstGroundAnchorX", property)) { if (JThrowable.pending !== null) return 0.0;
                return jnp(current!.getGroundAnchorA()).x * scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PulleyJointFirstGroundAnchorY", property)) { if (JThrowable.pending !== null) return 0.0;
                return jnp(current!.getGroundAnchorA()).y * scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PulleyJointSecondGroundAnchorX", property)) { if (JThrowable.pending !== null) return 0.0;
                return jnp(current!.getGroundAnchorB()).x * scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PulleyJointSecondGroundAnchorY", property)) { if (JThrowable.pending !== null) return 0.0;
                return jnp(current!.getGroundAnchorB()).y * scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("PulleyJointRatio", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getRatio()));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof GearJoint)) {
            let current: GearJoint | null = changetype<GearJoint | null>(joint);
            if (JString.equals1("GearJointRatio", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getRatio()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("GearJointFirstJoint", property)) { if (JThrowable.pending !== null) return 0.0;
                return GDPhysicsJointSettings.id(joints, current!.getJoint1());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("GearJointSecondJoint", property)) { if (JThrowable.pending !== null) return 0.0;
                return GDPhysicsJointSettings.id(joints, current!.getJoint2());
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof MouseJoint)) {
            let current: MouseJoint | null = changetype<MouseJoint | null>(joint);
            if (JString.equals1("MouseJointTargetX", property)) { if (JThrowable.pending !== null) return 0.0;
                return jnp(current!.getTarget()).x * scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MouseJointTargetY", property)) { if (JThrowable.pending !== null) return 0.0;
                return jnp(current!.getTarget()).y * scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MouseJointMaxForce", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxForce()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MouseJointFrequency", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getFrequency()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MouseJointDampingRatio", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getDampingRatio()));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof WheelJoint)) {
            let current: WheelJoint | null = changetype<WheelJoint | null>(joint);
            if (JString.equals1("WheelJointAxisAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return GDPhysicsJointSettings.axisAngle(current!.getLocalAxisA());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointTranslation", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getJointTranslation() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointSpeed", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getJointSpeed());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointMaxMotorTorque", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxMotorTorque()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointMotorTorque", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMotorTorque(inverseDt)));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointMotorSpeed", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getMotorSpeed());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointFrequency", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getSpringFrequencyHz()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointDampingRatio", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getSpringDampingRatio()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WheelJointMotorEnabled", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>((current!.isMotorEnabled() ? 1 : 0)));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof FrictionJoint)) {
            let current: FrictionJoint | null = changetype<FrictionJoint | null>(joint);
            if (JString.equals1("FrictionJointMaxForce", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxForce()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("FrictionJointMaxTorque", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxTorque()));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof RopeJoint)) {
            let current: RopeJoint | null = changetype<RopeJoint | null>(joint);
            if (JString.equals1("RopeJointMaxLength", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getMaxLength() * scale));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if ((joint instanceof WeldJoint)) {
            let current: WeldJoint | null = changetype<WeldJoint | null>(joint);
            if (JString.equals1("WeldJointReferenceAngle", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(current!.getReferenceAngle());
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WeldJointFrequency", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getFrequency()));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("WeldJointDampingRatio", property)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(current!.getDampingRatio()));
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    static update(joint: Joint | null, property: string | null, value: f64, scale: f32): void {
        if (JThrowable.pending !== null) return;
        if (JDouble.isNaN(value) || JDouble.isInfinite(value)) { if (JThrowable.pending !== null) return;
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

