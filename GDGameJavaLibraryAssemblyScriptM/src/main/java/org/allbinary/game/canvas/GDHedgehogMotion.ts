// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.IdentityHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Fixed-step ground and air motion on a Tiled polygon profile. 
@global export class GDHedgehogMotion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDHedgehogMotion";
    }
    bodies: IdentityHashMap | null = null;

    jfields_GDHedgehogMotion(): void {
    this.bodies = new IdentityHashMap().jinit_IdentityHashMap_0();
    }

    jinit_GDHedgehogMotion_0(): GDHedgehogMotion {
        super.jinit_JObject_0();
        this.jfields_GDHedgehogMotion();
        return this;
    }
    

    body(layer: GDGameLayer | null): Body | null {
        if (JThrowable.pending !== null) return null;
        if (!this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            this.bodies!.put(layer, new Body().jinit_Body_1(layer)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.bodies!.get(layer);
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.bodies!.clear(); if (JThrowable.pending !== null) return;
    }
    

    control(layer: GDGameLayer | null, control: string | null): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (JString.equals1("Left", control)) { if (JThrowable.pending !== null) return;
            body!.left = true;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1("Right", control)) { if (JThrowable.pending !== null) return;
            body!.right = true;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1("Jump", control)) { if (JThrowable.pending !== null) return;
            body!.jump = true;
        } } } if (JThrowable.pending !== null) return;
    }
    

    static approach(value: f64, target: f64, change: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (value < target ? JMath.min(target, value + change) : JMath.max(target, value - change));
    }
    

    step(layer: GDGameLayer | null, state: GDInstructionState | null, profile: Profile | null, milliseconds: i64, name: string | null, controls: bool, gravity: f64, jump: f64, maxSpeed: f64, fallLimit: f64, acceleration: f64, airAcceleration: f64, friction: f64, braking: f64, jumpReducer: f64, originToFoot: f64, sensor: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        let anyType: GDObject | null = layer!.gdObject;
        let foot: f64 = (<f64>(anyType!.height));
        if (controls) {
            { const jo = body; const jl = jo!.left; const jt = state!.held("Left"); if (JThrowable.pending !== null) return; jo!.left = jl | jt; }; if (JThrowable.pending !== null) return;
            { const jo = body; const jl = jo!.right; const jt = state!.held("Right"); if (JThrowable.pending !== null) return; jo!.right = jl | jt; }; if (JThrowable.pending !== null) return;
            { const jo = body; const jl = jo!.jump; const jt = state!.held("Space"); if (JThrowable.pending !== null) return; jo!.jump = jl | jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (JMath.round(body!.x) != layer!.getXP() || JMath.round(body!.y) != layer!.getYP()) { if (JThrowable.pending !== null) return;
            { const jo = body; const jt = layer!.getXP(); if (JThrowable.pending !== null) return; jo!.x = jt; }; if (JThrowable.pending !== null) return;
            { const jo = body; const jt = layer!.getYP(); if (JThrowable.pending !== null) return; jo!.y = jt; }; if (JThrowable.pending !== null) return;
            body!.grounded = false;
        } if (JThrowable.pending !== null) return;
        if (!body!.placed) {
            body!.y -= foot - originToFoot;
            body!.placed = true;
        }
        let direction: i32 = ((body!.right ? 1 : 0)) - ((body!.left ? 1 : 0));
        if (!body!.jump && body!.previousJump && body!.vy < -jump * jumpReducer) {
            body!.vy = -jump * jumpReducer;
        }
        let steps: i32 = JMath.max(1, JMath.toInt(JMath.ceil((<f64>((<f64>(JMath.min(100, milliseconds))))) / 8.0))); if (JThrowable.pending !== null) return;
        let dt: f64 = (<f64>((<f64>(JMath.min(100, milliseconds))))) * 0.001 / (<f64>(steps)); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < steps; i++) {
            let bottom: f64 = body!.y + foot;
            let rate: f64 = (body!.grounded ? ((direction == 0 ? friction : ((body!.vx * direction < 0 ? braking : acceleration)))) : airAcceleration);
            if (direction != 0 || body!.grounded) {
                { const jo = body; const jt = GDHedgehogMotion.approach(body!.vx, (<f64>(direction)) * maxSpeed, rate * dt); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (body!.grounded && body!.jump && !body!.previousJump) {
                body!.vy = -jump;
                body!.grounded = false;
            }
            let dx: f64 = body!.vx * dt;
            body!.x += dx;
            { const jo = body; const jt = JMath.min(fallLimit, body!.vy + gravity * dt); if (JThrowable.pending !== null) return; jo!.vy = jt; }; if (JThrowable.pending !== null) return;
            let dy: f64 = body!.vy * dt;
            let snap: f64 = (body!.grounded ? JMath.max(3, JMath.abs(dx) + 1.0) : 1); if (JThrowable.pending !== null) return;
            let surface: f64 = profile!.support(body!.x + sensor, bottom, snap, JMath.max(snap, dy)); if (JThrowable.pending !== null) return;
            if (body!.vy >= 0 && JDouble.isFinite(surface)) { if (JThrowable.pending !== null) return;
                body!.y = surface - foot;
                body!.vy = 0;
                body!.grounded = true;
            } else { if (JThrowable.pending !== null) return;
                body!.grounded = false;
                body!.y += dy;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        anyType!.setX_1_int((<i32>(JMath.round(body!.x)))); if (JThrowable.pending !== null) return;
        anyType!.setY_1_int((<i32>(JMath.round(body!.y)))); if (JThrowable.pending !== null) return;
        layer!.updatePosition(); if (JThrowable.pending !== null) return;
        let prefix: string | null = jstr(jstr("__behavior.") + jstr(name)) + jstr(".");
        state!.variables!.set(anyType, jstr(prefix) + jstr("GroundSpeed"), body!.vx); if (JThrowable.pending !== null) return;
        state!.variables!.set(anyType, jstr(prefix) + jstr("SpeedX"), body!.vx); if (JThrowable.pending !== null) return;
        state!.variables!.set(anyType, jstr(prefix) + jstr("SpeedY"), body!.vy); if (JThrowable.pending !== null) return;
        state!.variables!.set(anyType, jstr(prefix) + jstr("IsOnFloor"), body!.grounded); if (JThrowable.pending !== null) return;
        state!.variables!.set(anyType, jstr(prefix) + jstr("IsJumping"), jbox(!body!.grounded && body!.vy < 0)); if (JThrowable.pending !== null) return;
        state!.variables!.set(anyType, jstr(prefix) + jstr("IsLeftKeyPressed"), body!.left); if (JThrowable.pending !== null) return;
        state!.variables!.set(anyType, jstr(prefix) + jstr("IsRightKeyPressed"), body!.right); if (JThrowable.pending !== null) return;
        body!.previousJump = body!.jump;
        body!.left = false;
        body!.right = false;
        body!.jump = false;
    }
}

export class Body extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Body";
    }
    x: f64 = 0.0;
    y: f64 = 0.0;
    vx: f64 = 0.0;
    vy: f64 = 0.0;
    grounded: bool = false;
    placed: bool = false;
    left: bool = false;
    right: bool = false;
    jump: bool = false;
    previousJump: bool = false;

    jfields_Body(): void {
        
        
        this.vx = 0.0;
        this.vy = 0.0;
        this.grounded = false;
        this.placed = false;
        this.left = false;
        this.right = false;
        this.jump = false;
        this.previousJump = false;
    }
        

        jinit_Body_1(layer: GDGameLayer | null): Body {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Body();
            { const jt = (<f64>(layer!.getXP())); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<f64>(layer!.getYP())); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
}

export class Profile extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Profile";
    }
    edges: JArrayList | null = null;

    jfields_Profile(): void {
        this.edges = new JArrayList().jinit_JArrayList_0();
    }
        

        jinit_Profile_1(encoded: string | null): Profile {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Profile();
            let index: i32 = 0;
            while ((index < JString.length0(encoded)) && JThrowable.pending === null) {
                let edge: StaticArray<i32> | null = new StaticArray<i32>(4);
                for (let i: i32 = 0; i < edge!.length; i++) {
                    let end: i32 = JString.indexOf2(encoded, (<u16>0x2C), index); if (JThrowable.pending !== null) return this;
                    JArrays.put(edge, i, JInteger.parseInt1(JString.substring2(encoded, index, end))); if (JThrowable.pending !== null) return this;
                    index = end + 1;
                } if (JThrowable.pending !== null) return this;
                this.edges!.add1(edge); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            return this;
        }
        

        support(x: f64, bottom: f64, above: f64, below: f64): f64 {
            if (JThrowable.pending !== null) return 0.0;
            let nearest_: f64 = JDouble.POSITIVE_INFINITY;
            for (let i: i32 = 0; (i < this.edges!.size()) && JThrowable.pending === null; i++) {
                let edge: StaticArray<i32> | null = this.edges!.get(i); if (JThrowable.pending !== null) return 0.0;
                if (x < (<f64>(JArrays.get(edge, 0))) || x >= (<f64>(JArrays.get(edge, 2)))) { if (JThrowable.pending !== null) return 0.0;
                    continue;
                } if (JThrowable.pending !== null) return 0.0;
                let y: f64 = (<f64>(JArrays.get(edge, 1))) + (x - (<f64>(JArrays.get(edge, 0)))) * (<f64>((JArrays.get(edge, 3) - JArrays.get(edge, 1)))) / (<f64>((JArrays.get(edge, 2) - JArrays.get(edge, 0)))); if (JThrowable.pending !== null) return 0.0;
                if (bottom - above <= y && y <= bottom + below) {
                    { const jt = JMath.min(nearest_, y); if (JThrowable.pending !== null) return 0.0; nearest_ = jt; }; if (JThrowable.pending !== null) return 0.0;
                } if (JThrowable.pending !== null) return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
            return nearest_;
        }
}

