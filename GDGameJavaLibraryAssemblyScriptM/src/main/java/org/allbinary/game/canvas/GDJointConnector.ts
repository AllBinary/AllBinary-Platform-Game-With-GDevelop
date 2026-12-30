// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.util.BasicArrayList

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
@global export class GDJointConnector extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDJointConnector";
    }
    @lazy static readonly ID: string | null = "JointID";
    static readonly WELD_FREQUENCY: f64 = 30.0;
    static readonly WELD_DAMPING: f64 = 1.0;
    joint: i32 = 0;
    distance: f64 = 0.0;
    frequency: f64 = 0.0;
    damping: f64 = 0.0;
    breakingForce: f64 = 0.0;
    motor: bool = false;
    speed: f64 = 0.0;
    torque: f64 = 0.0;
    limits: bool = false;
    lower: f64 = 0.0;
    upper: f64 = 0.0;

    jfields_GDJointConnector(): void {
    this.joint = 0;
    this.distance = 0.0;
    this.frequency = 0.0;
    this.damping = 0.0;
    this.breakingForce = 0.0;
    this.motor = false;
    this.speed = 0.0;
    this.torque = 0.0;
    this.limits = false;
    this.lower = 0.0;
    this.upper = 0.0;
    }

    jinit_GDJointConnector_0(): GDJointConnector {
        super.jinit_JObject_0();
        this.jfields_GDJointConnector();
        return this;
    }
    

    configure(distance: f64, frequency: f64, damping: f64, breakingForce: f64, motor: bool, speed: f64, torque: f64, limits: bool, lower: f64, upper: f64): void {
        if (JThrowable.pending !== null) return;
        this.distance = distance;
        this.frequency = frequency;
        this.damping = damping;
        this.breakingForce = breakingForce;
        this.motor = motor;
        this.speed = speed;
        this.torque = torque;
        this.limits = limits;
        this.lower = lower;
        this.upper = upper;
    }
    

    static contains(area: GDObject | null, point: GDObject | null): bool {
        if (JThrowable.pending !== null) return false;
        let angle: f64 = JMath.toRadians(area!.Angle_0()); if (JThrowable.pending !== null) return false;
        let cos: f64 = JMath.cos(angle); if (JThrowable.pending !== null) return false;
        let sin: f64 = JMath.sin(angle); if (JThrowable.pending !== null) return false;
        let dx: f64 = (<f64>(point!.CenterX() - area!.CenterX())); if (JThrowable.pending !== null) return false;
        let dy: f64 = (<f64>(point!.CenterY() - area!.CenterY())); if (JThrowable.pending !== null) return false;
        return JMath.abs(dx * cos + dy * sin) <= (<f64>(area!.width)) * 0.5 && JMath.abs(dy * cos - dx * sin) <= (<f64>(area!.height)) * 0.5;
    }
    

    static number(value: f64): string | null {
        if (JThrowable.pending !== null) return null;
        return JDouble.toString1(value);
    }
    

    create(data: GDInstruction | null, operation: string | null, marker: GDGameLayer | null, first: GDGameLayer | null, second: GDGameLayer | null, commonAnchor: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        let a: GDObject | null = (commonAnchor ? marker!.gdObject : first!.gdObject);
        let b: GDObject | null = (commonAnchor ? marker!.gdObject : second!.gdObject);
        let x1: string | null = JInteger.toString1(a!.CenterX()); if (JThrowable.pending !== null) return 0;
        let y1: string | null = JInteger.toString1(a!.CenterY()); if (JThrowable.pending !== null) return 0;
        let x2: string | null = JInteger.toString1(b!.CenterX()); if (JThrowable.pending !== null) return 0;
        let y2: string | null = JInteger.toString1(b!.CenterY()); if (JThrowable.pending !== null) return 0;
        let angle: string | null = JInteger.toString1((<i32>(second!.gdObject!.Angle_0())) - first!.gdObject!.Angle_0()); if (JThrowable.pending !== null) return 0;
        let args: StaticArray<string | null> | null = null;
        let type: string | null = null;
        switch (operation) {
            case "CreateRevoluteJoints":
                type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                { const jt = StaticArray.fromArray<string | null>(["", "", x1, y1, "", x2, y2, JBoolean.toString1(this.limits), angle, GDJointConnector.number(this.lower), GDJointConnector.number(this.upper), JBoolean.toString1(this.motor), GDJointConnector.number(this.speed), GDJointConnector.number(this.torque), "no", ""]); if (JThrowable.pending !== null) return 0; args = jt; }; if (JThrowable.pending !== null) return 0;
                break;
            case "CreateWeldJoints":
                type = "Physics2::AddWeldJoint";
                { const jt = StaticArray.fromArray<string | null>(["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""]); if (JThrowable.pending !== null) return 0; args = jt; }; if (JThrowable.pending !== null) return 0;
                break;
            case "CreateDistanceJoints":
                type = "Physics2::AddDistanceJoint";
                { const jt = StaticArray.fromArray<string | null>(["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), GDJointConnector.number(this.frequency), GDJointConnector.number(this.damping), "no", ""]); if (JThrowable.pending !== null) return 0; args = jt; }; if (JThrowable.pending !== null) return 0;
                break;
            case "CreateRopeJoints":
                type = "Physics2::AddRopeJoint";
                { const jt = StaticArray.fromArray<string | null>(["", "", x1, y1, "", x2, y2, GDJointConnector.number(this.distance), "no", ""]); if (JThrowable.pending !== null) return 0; args = jt; }; if (JThrowable.pending !== null) return 0;
                break;
            default:
                return 0;
        } if (JThrowable.pending !== null) return 0;
        let action: GDInstruction | null = new GDInstruction().jinit_GDInstruction_6(data!.scene, data!.game, new StaticArray<BasicArrayList | null>(0), type, false, args); if (JThrowable.pending !== null) return 0;
        return jnp(data!.state!.physics()).connect(type, first, second, action);
    }
    

    connect(data: GDInstruction | null, operation: string | null, marker: GDGameLayer | null, bodies: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        if (this.joint != 0 || marker!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let common: bool = JString.equals1(operation, "CreateWeldJoints") || JString.equals1(operation, "CreateRevoluteJoints"); if (JThrowable.pending !== null) return;
        let first: GDGameLayer | null = marker;
        const jiterable_1 = bodies;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_1.next());
            if (candidate == first || candidate == marker || candidate!.isDestroyed()) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (!((common ? GDJointConnector.contains(candidate!.gdObject, marker!.gdObject) : GDJointConnector.contains(marker!.gdObject, candidate!.gdObject)))) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (first == marker) {
                first = candidate;
                GDInstruction.link(first, marker); if (JThrowable.pending !== null) return;
            } else {
                { const jt = this.create(data, operation, marker, first, candidate, common); if (JThrowable.pending !== null) return; this.joint = jt; }; if (JThrowable.pending !== null) return;
                if (this.joint != 0) {
                    GDInstruction.link(candidate, marker); if (JThrowable.pending !== null) return;
                    data!.variables!.set(marker!.gdObject, GDJointConnector.ID, jbox(this.joint)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    update(data: GDInstruction | null, operation: string | null): bool {
        if (JThrowable.pending !== null) return false;
        switch (operation) {
            case "SetBreakingForce":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.breakingForce = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetEnableMotor":
            case "SetMotorEnabled":
                { const jt = GDPhysicsJoints.enabled(data!.p(2)); if (JThrowable.pending !== null) return false; this.motor = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetMotorStrength":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.torque = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetMotorSpeed":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.speed = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetEnableAngleLimits":
                { const jt = GDPhysicsJoints.enabled(data!.p(2)); if (JThrowable.pending !== null) return false; this.limits = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetClockwiseAngleLimit":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.upper = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetCounterClockwiseAngleLimit":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.lower = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetFrequency":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.frequency = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetDampingRatio":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.damping = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SetMaxDistance":
                { const jt = data!.n(2); if (JThrowable.pending !== null) return false; this.distance = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "BreakJointIfNeeded":
                if (this.joint > 0 && jnp(data!.state!.physics()).reactionForce(this.joint) >= this.breakingForce) { if (JThrowable.pending !== null) return false;
                    jnp(data!.state!.physics()).remove(this.joint); if (JThrowable.pending !== null) return false;
                    this.joint = -1;
                } if (JThrowable.pending !== null) return false;
                break;
            default:
                return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static execute(data: GDInstruction | null, type: string | null, picked: StaticArray<GDGameLayer | null> | null, index: i32): bool {
        if (JThrowable.pending !== null) return false;
        let operation: string | null = JString.substring1(type, JString.lastIndexOf1(type, "::") + 2); if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(operation, "Create")) { if (JThrowable.pending !== null) return false;
            let bodies: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
            data!.collect(data!.p(1), bodies); if (JThrowable.pending !== null) return false;
            data!.collect(data!.p(3), data!.selection); if (JThrowable.pending !== null) return false;
            const jiterable_2 = data!.selection;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let marker: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_2.next());
                jnp(data!.state!.jointConnector(marker)).connect(data, operation, marker, bodies); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        data!.collect(data!.p(0), data!.selection); if (JThrowable.pending !== null) return false;
        if (index >= 0) {
            return index < data!.selection!.size() && jnp(data!.state!.jointConnector(data!.selection!.get(index))).update(data, operation);
        } if (JThrowable.pending !== null) return false;
        const jiterable_3 = picked;
        for (let jindex_3: i32 = 0; jindex_3 < jiterable_3!.length; jindex_3++) {
            let marker: GDGameLayer | null = jiterable_3![jindex_3];
            if (marker != null && data!.selection!.contains(marker)) { if (JThrowable.pending !== null) return false;
                return jnp(data!.state!.jointConnector(marker)).update(data, operation);
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_4 = data!.selection;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let marker: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_4.next());
            if (!jnp(data!.state!.jointConnector(marker)).update(data, operation)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
}

