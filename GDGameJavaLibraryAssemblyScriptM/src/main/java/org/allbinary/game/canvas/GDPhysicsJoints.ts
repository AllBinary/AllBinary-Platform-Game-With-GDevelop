// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.jbox2d.common.Vec2
// import org.jbox2d.dynamics.Body
// import org.jbox2d.dynamics.joints.DistanceJointDef
// import org.jbox2d.dynamics.joints.FrictionJointDef
// import org.jbox2d.dynamics.joints.JointDef
// import org.jbox2d.dynamics.joints.PrismaticJointDef
// import org.jbox2d.dynamics.joints.PulleyJointDef
// import org.jbox2d.dynamics.joints.RevoluteJointDef
// import org.jbox2d.dynamics.joints.RopeJointDef
// import org.jbox2d.dynamics.joints.WeldJointDef
// import org.jbox2d.dynamics.joints.WheelJointDef

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
@global export class GDPhysicsJoints extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPhysicsJoints";
    }
    

    jinit_GDPhysicsJoints_0(): GDPhysicsJoints {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        return this;
    }
    

    static enabled(value: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return JString.equalsIgnoreCase1("yes", value) || JString.equals1("1", value) || JBoolean.parseBoolean(value);
    }
    

    static angle(degrees: f64): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f32>(JMath.toRadians(degrees)));
    }
    

    static axis(owner: Body | null, degrees: f64): Vec2 | null {
        if (JThrowable.pending !== null) return null;
        let angle: f64 = JMath.toRadians(degrees) - (<f64>(owner!.getAngle())); if (JThrowable.pending !== null) return null;
        return Vec2.of((<f32>(JMath.cos(angle))), (<f32>(JMath.sin(angle))));
    }
    

    static position(action: GDInstruction | null, index: i32, scale: f32): Vec2 | null {
        if (JThrowable.pending !== null) return null;
        return Vec2.of((<f32>(action!.n(index))) / scale, (<f32>(action!.n(index + 1))) / scale);
    }
    

    static create(type: string | null, a: Body | null, b: Body | null, data: GDInstruction | null, scale: f32): JointDef | null {
        if (JThrowable.pending !== null) return null;
        let first: Vec2 | null = GDPhysicsJoints.position(data, 2, scale); if (JThrowable.pending !== null) return null;
        let second: Vec2 | null = GDPhysicsJoints.position(data, 5, scale); if (JThrowable.pending !== null) return null;
        let localA: Vec2 | null = a!.getLocalPoint(first); if (JThrowable.pending !== null) return null;
        let localB: Vec2 | null = b!.getLocalPoint(second); if (JThrowable.pending !== null) return null;
        let result: JointDef | null = null;
        if (JString.equals1("Physics2::AddDistanceJoint", type)) { if (JThrowable.pending !== null) return null;
            let distance: DistanceJointDef | null = new DistanceJointDef().jinit_DistanceJointDef_0(); if (JThrowable.pending !== null) return null;
            distance!.initialize(a, b, first, second); if (JThrowable.pending !== null) return null;
            if (data!.n(7) > 0.0) { if (JThrowable.pending !== null) return null;
                { const jo = distance; const jt = JMath.toInt((<f32>(data!.n(7))) / scale); if (JThrowable.pending !== null) return null; jo!.length = jt; }; if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { const jo = distance; const jt = (<f32>(JMath.max(0, data!.n(8)))); if (JThrowable.pending !== null) return null; jo!.frequencyHz = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = distance; const jt = (JString.length0(jsnp(data!.p(9))) == 0 ? 1 : (<f32>(JMath.max(0, data!.n(9))))); if (JThrowable.pending !== null) return null; jo!.dampingRatio = jt; }; if (JThrowable.pending !== null) return null;
            result = distance;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddRevoluteJointBetweenTwoBodies", type)) { if (JThrowable.pending !== null) return null;
            let pivot: RevoluteJointDef | null = new RevoluteJointDef().jinit_RevoluteJointDef_0(); if (JThrowable.pending !== null) return null;
            pivot!.localAnchorA!.set(localA); if (JThrowable.pending !== null) return null;
            pivot!.localAnchorB!.set(localB); if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = GDPhysicsJoints.enabled(data!.p(7)); if (JThrowable.pending !== null) return null; jo!.enableLimit = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = GDPhysicsJoints.angle(data!.n(8)); if (JThrowable.pending !== null) return null; jo!.referenceAngle = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = GDPhysicsJoints.angle(data!.n(9)); if (JThrowable.pending !== null) return null; jo!.lowerAngle = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = GDPhysicsJoints.angle(data!.n(10)); if (JThrowable.pending !== null) return null; jo!.upperAngle = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = GDPhysicsJoints.enabled(data!.p(11)); if (JThrowable.pending !== null) return null; jo!.enableMotor = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = GDPhysicsJoints.angle(data!.n(12)); if (JThrowable.pending !== null) return null; jo!.motorSpeed = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = pivot; const jt = (<f32>(JMath.max(0, data!.n(13)))); if (JThrowable.pending !== null) return null; jo!.maxMotorTorque = jt; }; if (JThrowable.pending !== null) return null;
            result = pivot;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddPrismaticJoint", type)) { if (JThrowable.pending !== null) return null;
            let slider: PrismaticJointDef | null = new PrismaticJointDef().jinit_PrismaticJointDef_0(); if (JThrowable.pending !== null) return null;
            slider!.localAnchorA!.set(localA); if (JThrowable.pending !== null) return null;
            slider!.localAnchorB!.set(localB); if (JThrowable.pending !== null) return null;
            slider!.localAxisA!.set(GDPhysicsJoints.axis(a, data!.n(7))); if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = GDPhysicsJoints.angle(data!.n(8)); if (JThrowable.pending !== null) return null; jo!.referenceAngle = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = GDPhysicsJoints.enabled(data!.p(9)); if (JThrowable.pending !== null) return null; jo!.enableLimit = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = (<f32>(data!.n(10))) / scale; if (JThrowable.pending !== null) return null; jo!.lowerTranslation = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = (<f32>(data!.n(11))) / scale; if (JThrowable.pending !== null) return null; jo!.upperTranslation = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = GDPhysicsJoints.enabled(data!.p(12)); if (JThrowable.pending !== null) return null; jo!.enableMotor = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = (<f32>(data!.n(13))) / scale; if (JThrowable.pending !== null) return null; jo!.motorSpeed = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = slider; const jt = (<f32>(JMath.max(0, data!.n(14)))); if (JThrowable.pending !== null) return null; jo!.maxMotorForce = jt; }; if (JThrowable.pending !== null) return null;
            result = slider;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddPulleyJoint", type)) { if (JThrowable.pending !== null) return null;
            let pulley: PulleyJointDef | null = new PulleyJointDef().jinit_PulleyJointDef_0(); if (JThrowable.pending !== null) return null;
            let ratio: f32 = (<f32>(data!.n(13))); if (JThrowable.pending !== null) return null;
            pulley!.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > (<f32>0.0) ? ratio : 1)); if (JThrowable.pending !== null) return null;
            if (data!.n(11) > 0.0) { if (JThrowable.pending !== null) return null;
                { const jo = pulley; const jt = (<f32>(data!.n(11))) / scale; if (JThrowable.pending !== null) return null; jo!.lengthA = jt; }; if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            if (data!.n(12) > 0.0) { if (JThrowable.pending !== null) return null;
                { const jo = pulley; const jt = (<f32>(data!.n(12))) / scale; if (JThrowable.pending !== null) return null; jo!.lengthB = jt; }; if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            result = pulley;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddWheelJoint", type)) { if (JThrowable.pending !== null) return null;
            let wheel: WheelJointDef | null = new WheelJointDef().jinit_WheelJointDef_0(); if (JThrowable.pending !== null) return null;
            wheel!.localAnchorA!.set(localA); if (JThrowable.pending !== null) return null;
            wheel!.localAnchorB!.set(localB); if (JThrowable.pending !== null) return null;
            wheel!.localAxisA!.set(GDPhysicsJoints.axis(a, data!.n(7))); if (JThrowable.pending !== null) return null;
            { const jo = wheel; const jt = (data!.n(8) > 0.0 ? (<f32>(data!.n(8))) : 1); if (JThrowable.pending !== null) return null; jo!.frequencyHz = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = wheel; const jt = (<f32>(JMath.max(0, data!.n(9)))); if (JThrowable.pending !== null) return null; jo!.dampingRatio = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = wheel; const jt = GDPhysicsJoints.enabled(data!.p(10)); if (JThrowable.pending !== null) return null; jo!.enableMotor = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = wheel; const jt = GDPhysicsJoints.angle(data!.n(11)); if (JThrowable.pending !== null) return null; jo!.motorSpeed = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = wheel; const jt = (<f32>(JMath.max(0, data!.n(12)))); if (JThrowable.pending !== null) return null; jo!.maxMotorTorque = jt; }; if (JThrowable.pending !== null) return null;
            result = wheel;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddWeldJoint", type)) { if (JThrowable.pending !== null) return null;
            let weld: WeldJointDef | null = new WeldJointDef().jinit_WeldJointDef_0(); if (JThrowable.pending !== null) return null;
            weld!.localAnchorA!.set(localA); if (JThrowable.pending !== null) return null;
            weld!.localAnchorB!.set(localB); if (JThrowable.pending !== null) return null;
            { const jo = weld; const jt = GDPhysicsJoints.angle(data!.n(7)); if (JThrowable.pending !== null) return null; jo!.referenceAngle = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = weld; const jt = (data!.n(8) > 0.0 ? (<f32>(data!.n(8))) : 1); if (JThrowable.pending !== null) return null; jo!.frequencyHz = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = weld; const jt = (<f32>(JMath.max(0, data!.n(9)))); if (JThrowable.pending !== null) return null; jo!.dampingRatio = jt; }; if (JThrowable.pending !== null) return null;
            result = weld;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddRopeJoint", type)) { if (JThrowable.pending !== null) return null;
            let rope: RopeJointDef | null = new RopeJointDef().jinit_RopeJointDef_0(); if (JThrowable.pending !== null) return null;
            rope!.localAnchorA!.set(localA); if (JThrowable.pending !== null) return null;
            rope!.localAnchorB!.set(localB); if (JThrowable.pending !== null) return null;
            { const jo = rope; const jt = (data!.n(7) > 0.0 ? (<f32>(data!.n(7))) / scale : jnp<Vec2 | null>(second!.sub(first)).length()); if (JThrowable.pending !== null) return null; jo!.maxLength = jt; }; if (JThrowable.pending !== null) return null;
            result = rope;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1("Physics2::AddFrictionJoint", type)) { if (JThrowable.pending !== null) return null;
            let friction: FrictionJointDef | null = new FrictionJointDef().jinit_FrictionJointDef_0(); if (JThrowable.pending !== null) return null;
            friction!.localAnchorA!.set(localA); if (JThrowable.pending !== null) return null;
            friction!.localAnchorB!.set(localB); if (JThrowable.pending !== null) return null;
            { const jo = friction; const jt = (<f32>(JMath.max(0, data!.n(7)))); if (JThrowable.pending !== null) return null; jo!.maxForce = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = friction; const jt = (<f32>(JMath.max(0, data!.n(8)))); if (JThrowable.pending !== null) return null; jo!.maxTorque = jt; }; if (JThrowable.pending !== null) return null;
            result = friction;
        } else { if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(type)); return null; }
        } } } } } } } } if (JThrowable.pending !== null) return null;
        result!.bodyA = a;
        result!.bodyB = b;
        { const jo = result; const jt = GDPhysicsJoints.enabled(data!.p(data!.parameterCount() - 2)); if (JThrowable.pending !== null) return null; jo!.collideConnected = jt; }; if (JThrowable.pending !== null) return null;
        return result;
    }
}

