// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.IdentityHashMap
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDMutableGrid
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.game.layer.GDMarchingField
// import org.allbinary.util.BasicArrayList

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
@global export class GDPlatformMotion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPlatformMotion";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDPlatformMotion.jclinitDone) return;
        const jsaved = JThrowable.take(); GDPlatformMotion.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDPlatformMotion.jclinitDone = true;
        GDPlatformMotion.jclinit_WHOLE_OBJECT(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_WHOLE_OBJECT: StaticArray<i32> | null = null;
    static get WHOLE_OBJECT(): StaticArray<i32> | null {
        GDPlatformMotion.jclinit();
        return GDPlatformMotion.jv_WHOLE_OBJECT;
    }
    static set WHOLE_OBJECT(value: StaticArray<i32> | null) {
        GDPlatformMotion.jclinit();
        GDPlatformMotion.jv_WHOLE_OBJECT = value;
    }
    static jclinit_WHOLE_OBJECT(): void {
        GDPlatformMotion.jv_WHOLE_OBJECT = new StaticArray<i32>(0);
    }
    bodies: JWeakHashMap | null = null;
    bounds: IdentityHashMap | null = null;
    surfaces: JArrayList | null = null;
    ladders: JArrayList | null = null;

    jfields_GDPlatformMotion(): void {
    this.bodies = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.bounds = new IdentityHashMap().jinit_IdentityHashMap_0();
    this.surfaces = new JArrayList().jinit_JArrayList_0();
    this.ladders = new JArrayList().jinit_JArrayList_0();
    }

    jinit_GDPlatformMotion_0(): GDPlatformMotion {
        super.jinit_JObject_0();
        this.jfields_GDPlatformMotion();
        return this;
    }
    

    body(layer: GDGameLayer | null): Body | null {
        if (JThrowable.pending !== null) return null;
        if (!this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            this.bodies!.put(layer, new Body().jinit_Body_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.bodies!.get(layer);
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.surfaces!.clear(); if (JThrowable.pending !== null) return;
        this.ladders!.clear(); if (JThrowable.pending !== null) return;
        this.bodies!.clear(); if (JThrowable.pending !== null) return;
        this.bounds!.clear(); if (JThrowable.pending !== null) return;
    }
    

    beginFrame(): void {
        if (JThrowable.pending !== null) return;
        this.surfaces!.clear(); if (JThrowable.pending !== null) return;
        this.ladders!.clear(); if (JThrowable.pending !== null) return;
    }
    

    addLadders_1(platforms: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.ladders!.add1(platforms); if (JThrowable.pending !== null) return;
    }
    

    addLadders_2(platforms: BasicArrayList | null, rectangles: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        this.addLadders_1(platforms); if (JThrowable.pending !== null) return;
        this.bounds!.put(platforms, rectangles); if (JThrowable.pending !== null) return;
    }
    

    addJumpThroughTiles(platforms: BasicArrayList | null, rectangles: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        this.addSurfaces_2(platforms, rectangles); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < platforms!.size()) && JThrowable.pending === null; i++) {
            this.jumpThrough(changetype<GDGameLayer | null>(platforms!.get(i)), true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    onLadder(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.body(layer)).climbing;
    }
    

    nearLadder(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let mid: i32 = layer!.getXP() + layer!.gdObject!.width / 2; if (JThrowable.pending !== null) return false;
        const jiterable_1 = this.ladders;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let list: BasicArrayList | null = changetype<BasicArrayList | null>(jiterator_1.next());
            for (let i: i32 = 0; (i < list!.size()) && JThrowable.pending === null; i++) {
                let ladder: GDGameLayer | null = changetype<GDGameLayer | null>(list!.get(i)); if (JThrowable.pending !== null) return false;
                if (ladder!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (this.bounds!.containsKey(list)) { if (JThrowable.pending !== null) return false;
                    let rectangles: StaticArray<i32> | null = this.bounds!.get(list); if (JThrowable.pending !== null) return false;
                    for (let r: i32 = 0; r < rectangles!.length; r += 4) {
                        let left: i32 = ladder!.getXP() + JArrays.get(rectangles, r); if (JThrowable.pending !== null) return false;
                        let top: i32 = ladder!.getYP() + JArrays.get(rectangles, r + 1); if (JThrowable.pending !== null) return false;
                        if (mid >= left && mid < left + (JArrays.get(rectangles, r + 2)) && layer!.getY2() > top && layer!.getYP() < top + (JArrays.get(rectangles, r + 3))) { if (JThrowable.pending !== null) return false;
                            return true;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (mid >= ladder!.getXP() && mid < ladder!.getX2() && layer!.getY2() > ladder!.getYP() && layer!.getYP() < ladder!.getY2()) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    addSurfaces_1(platforms: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.surfaces!.add1(platforms); if (JThrowable.pending !== null) return;
    }
    

    contains(target: GDGameLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_2 = this.bounds!.keySet(); if (JThrowable.pending !== null) return false;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let list: BasicArrayList | null = changetype<BasicArrayList | null>(jiterator_2.next());
            if (!list!.contains(target)) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let rectangles: StaticArray<i32> | null = this.bounds!.get(list); if (JThrowable.pending !== null) return false;
            for (let r: i32 = 0; r < rectangles!.length; r += 4) {
                let left: i32 = target!.getXP() + JArrays.get(rectangles, r); if (JThrowable.pending !== null) return false;
                let top: i32 = target!.getYP() + JArrays.get(rectangles, r + 1); if (JThrowable.pending !== null) return false;
                if (x >= left && x < left + (JArrays.get(rectangles, r + 2)) && y >= top && y < top + (JArrays.get(rectangles, r + 3))) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return x >= target!.getXP() && x < target!.getX2() && y >= target!.getYP() && y < target!.getY2();
    }
    

    addSurfaces_2(platforms: BasicArrayList | null, rectangles: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        this.addSurfaces_1(platforms); if (JThrowable.pending !== null) return;
        this.bounds!.put(platforms, rectangles); if (JThrowable.pending !== null) return;
    }
    

    falling(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.body(layer)).vy > 0;
    }
    

    grounded(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.body(layer)).grounded;
    }
    

    markFootOrigin(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).footOrigin = true; }; if (JThrowable.pending !== null) return;
    }
    

    canJump(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return false;
        return !body!.paused && (body!.canJump || body!.remainingMillis > 0);
    }
    

    allowJump(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).canJump = true; }; if (JThrowable.pending !== null) return;
    }
    

    jumpSpeed_1(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return jnp(this.body(layer)).jumpSpeed;
    }
    

    configureEvaluator(characters: BasicArrayList | null, gravity: f64, maxFall: f64, maxSpeed: f64, sustain: f64, height: f64): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; (index < characters!.size()) && JThrowable.pending === null; index++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(characters!.get(index)); if (JThrowable.pending !== null) return;
            let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
            if (body!.evaluator) {
                continue;
            }
            body!.evaluator = true;
            body!.gravity = gravity;
            body!.maxFall = maxFall;
            body!.maxSpeed = maxSpeed;
            this.setJumpSustain(layer, sustain); if (JThrowable.pending !== null) return;
            this.jumpHeight(layer, height); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    gravity_1(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return jnp(this.body(layer)).gravity;
    }
    

    maxFall_1(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return jnp(this.body(layer)).maxFall;
    }
    

    sustain_1(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return jnp(this.body(layer)).sustainDuration;
    }
    

    gravity_2(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        { const jo = body; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.gravity = jt; }; if (JThrowable.pending !== null) return;
        body!.customGravity = true;
    }
    

    maxFall_2(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        { const jo = body; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.maxFall = jt; }; if (JThrowable.pending !== null) return;
        body!.customMaxFall = true;
    }
    

    sustain_2(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        { const jo = body; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.sustainDuration = jt; }; if (JThrowable.pending !== null) return;
        body!.customSustain = true;
    }
    

    jumpHeight(layer: GDGameLayer | null, height: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        this.jumpSpeed_2(layer, GDPlatformerTrajectory.speedForHeight(height, body!.sustainDuration, body!.gravity, body!.maxFall)); if (JThrowable.pending !== null) return;
    }
    

    drawJump(layer: GDGameLayer | null, painter: GDPrimitiveDrawing | null): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        let frequency: i32 = 30;
        let samples: i32 = 3 * frequency;
        let x: StaticArray<i32> | null = new StaticArray<i32>(samples);
        let held: StaticArray<i32> | null = new StaticArray<i32>(samples);
        let released: StaticArray<i32> | null = new StaticArray<i32>(samples);
        let speed: f64 = this.maximumSpeed(layer); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < samples; index++) {
            let time: f64 = (<f64>(index)) / (<f64>(frequency)); if (JThrowable.pending !== null) return;
            JArrays.put(x, index, (<i32>(JMath.round(speed * time)))); if (JThrowable.pending !== null) return;
            JArrays.put(held, index, (<i32>(JMath.round(GDPlatformerTrajectory.jumpY(time, body!.sustainDuration, body!.jumpSpeed, body!.gravity, body!.maxFall))))); if (JThrowable.pending !== null) return;
            JArrays.put(released, index, (<i32>(JMath.round(GDPlatformerTrajectory.jumpY(time, 0, body!.jumpSpeed, body!.gravity, body!.maxFall))))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        painter!.drawBand(x, held, released); if (JThrowable.pending !== null) return;
    }
    

    evaluateJump(layer: GDGameLayer | null, property: string | null, value: f64, sustain: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return 0.0;
        let speed: f64 = body!.jumpSpeed;
        if (JString.equals1(property, "JumpY")) { if (JThrowable.pending !== null) return 0.0;
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body!.gravity, body!.maxFall);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1(property, "JumpPeakTime") || JString.equals1(property, "JumpPeakY")) { if (JThrowable.pending !== null) return 0.0;
            let peak: f64 = GDPlatformerTrajectory.peakTime(sustain, speed, body!.gravity, body!.maxFall); if (JThrowable.pending !== null) return 0.0;
            return (JString.equals1(property, "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body!.gravity, body!.maxFall));
        } if (JThrowable.pending !== null) return 0.0;
        return GDPlatformerTrajectory.crossingTime(value, JString.equals1(property, "JumpDownTime"), sustain, speed, body!.gravity, body!.maxFall);
    }
    

    jumpSpeed_2(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        { const jo = body; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.jumpSpeed = jt; }; if (JThrowable.pending !== null) return;
        body!.customJumpSpeed = true;
    }
    

    coyoteTime(layer: GDGameLayer | null, seconds: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (body!.initialStep) {
            body!.canJump = false;
        }
        { const jo = body; const jt = JMath.max((<i64>0), JMath.round(seconds * 1000.0)); if (JThrowable.pending !== null) return; jo!.graceMillis = jt; }; if (JThrowable.pending !== null) return;
    }
    

    canCoyoteJump(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.body(layer)).remainingMillis > 0;
    }
    

    jumping(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return !this.onLadder(layer) && jnp(this.body(layer)).vy < 0;
    }
    

    hasBodies(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.bodies!.isEmpty();
    }
    

    usesLayerBounds(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.bodies!.containsKey(layer) && jnp(this.body(layer)).maxSpeed > 0;
    }
    

    horizontalSpeed(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return jnp(this.body(layer)).vx;
    }
    

    moving(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return false;
        return body!.vx != 0 || body!.vy != 0 || body!.move != 0;
    }
    

    movingEvenALittle(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return false;
        return body!.vx != 0 || body!.vy != 0;
    }
    

    setMaximumSpeed(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jnp(jo).speedLimit = jt; }; if (JThrowable.pending !== null) return;
    }
    

    maximumSpeed(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return 0.0;
        return (body!.speedLimit >= 0 ? body!.speedLimit : body!.maxSpeed);
    }
    

    ignoreControls(layer: GDGameLayer | null, ignore: bool): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).ignoreControls = ignore; }; if (JThrowable.pending !== null) return;
    }
    

    jumpThrough(layer: GDGameLayer | null, jumpThrough: bool): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).jumpThrough = jumpThrough; }; if (JThrowable.pending !== null) return;
    }
    

    active(layer: GDGameLayer | null, active: bool): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).paused = !active; }; if (JThrowable.pending !== null) return;
    }
    

    configureDive(layer: GDGameLayer | null, speed: f64, gravity: f64, limit: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        body!.diveSpeed = speed;
        body!.diveGravity = gravity;
        body!.diveLimit = limit;
    }
    

    configureDash(layer: GDGameLayer | null, initial: f64, acceleration: f64, maximum: f64, gravity: f64, minimumTime: f64, maximumTime: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        body!.dashInitial = initial;
        body!.dashAcceleration = acceleration;
        body!.dashMax = maximum;
        body!.dashGravity = gravity;
        body!.minDuration = minimumTime;
        body!.maxDuration = maximumTime;
    }
    

    dash(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).dashHeld = true; }; if (JThrowable.pending !== null) return;
    }
    

    dive(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (!body!.paused && !body!.grounded && !body!.diving && body!.vy != 0) {
            body!.requestDive = true;
        }
    }
    

    setJumpSustain(layer: GDGameLayer | null, seconds: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (!body!.customSustain) {
            { const jo = body; const jt = JMath.max(0, seconds); if (JThrowable.pending !== null) return; jo!.sustainDuration = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    mapControls(layer: GDGameLayer | null, up: string | null, left: string | null, down: string | null, right: string | null, jump: string | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.body(layer); if (JThrowable.pending !== null) return; jnp(jo).controls = StaticArray.fromArray<string | null>([up, left, down, right, jump]); }; if (JThrowable.pending !== null) return;
    }
    

    remappedControls(layer: GDGameLayer | null, state: GDInstructionState | null, defaults: bool): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (body!.controls!.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (body!.ignoreControls || body!.paused) {
            return;
        }
        if (state!.held(JArrays.get(body!.controls, 0))) { if (JThrowable.pending !== null) return;
            this.control(layer, "Up"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (state!.held(JArrays.get(body!.controls, 1))) { if (JThrowable.pending !== null) return;
            this.control(layer, "Left"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (state!.held(JArrays.get(body!.controls, 2))) { if (JThrowable.pending !== null) return;
            this.control(layer, "Down"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (state!.held(JArrays.get(body!.controls, 3))) { if (JThrowable.pending !== null) return;
            this.control(layer, "Right"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jo = body; const jt = state!.held(JArrays.get(body!.controls, 4)); if (JThrowable.pending !== null) return; jo!.jumpHeld = jt; }; if (JThrowable.pending !== null) return;
        if (state!.justPressed(JArrays.get(body!.controls, 4))) { if (JThrowable.pending !== null) return;
            this.control(layer, "Jump"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    defaultControls(layer: GDGameLayer | null, state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (body!.ignoreControls || body!.paused) {
            return;
        }
        if (!this.ladders!.isEmpty()) { if (JThrowable.pending !== null) return;
            if (state!.held("Up")) { if (JThrowable.pending !== null) return;
                this.control(layer, "Up"); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (state!.held("Down")) { if (JThrowable.pending !== null) return;
                this.control(layer, "Down"); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (state!.held("Left")) { if (JThrowable.pending !== null) return;
            this.control(layer, "Left"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (state!.held("Right")) { if (JThrowable.pending !== null) return;
            this.control(layer, "Right"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jo = body; const jt = state!.held("Space") || state!.held("Up") || state!.held("LShift"); if (JThrowable.pending !== null) return; jo!.jumpHeld = jt; }; if (JThrowable.pending !== null) return;
        if (state!.justPressed("Space") || state!.justPressed("Up") || state!.justPressed("LShift")) { if (JThrowable.pending !== null) return;
            this.control(layer, "Jump"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    touchControls(layer: GDGameLayer | null, state: GDInstructionState | null, mapper: string | null, sticks: BasicArrayList | null, buttons: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (body!.paused || !state!.enabled(layer, mapper)) { if (JThrowable.pending !== null) return;
            body!.touchJumpHeld = false;
            return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < sticks!.size()) && JThrowable.pending === null; i++) {
            let stick: GDGameLayer | null = changetype<GDGameLayer | null>(sticks!.get(i)); if (JThrowable.pending !== null) return;
            if (state!.joystick(stick, false) <= 0.2) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let direction: f64 = state!.joystick(stick, true); if (JThrowable.pending !== null) return;
            let angle: f64 = JMath.abs(direction); if (JThrowable.pending !== null) return;
            if (angle < 67.5) {
                this.control(layer, "Right"); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (angle > 112.5) {
                this.control(layer, "Left"); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (!this.ladders!.isEmpty() && angle > 22.5 && angle < 157.5) { if (JThrowable.pending !== null) return;
                this.control(layer, (direction < 0.0 ? "Up" : "Down")); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            break;
        } if (JThrowable.pending !== null) return;
        let pressed: bool = state!.pressingAny(buttons); if (JThrowable.pending !== null) return;
        if (pressed && !body!.touchJumpHeld) {
            this.control(layer, "Jump"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        body!.touchJumpHeld = pressed;
        body!.jumpHeld |= pressed;
    }
    

    control(layer: GDGameLayer | null, command: string | null): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Jump", command)) { if (JThrowable.pending !== null) return;
            body!.jump = true;
            body!.jumpHeld = true;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Ladder", command)) { if (JThrowable.pending !== null) return;
            body!.grabLadder = true;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Up", command)) { if (JThrowable.pending !== null) return;
            body!.climb = -1;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Down", command)) { if (JThrowable.pending !== null) return;
            body!.climb = 1;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Right", command)) { if (JThrowable.pending !== null) return;
            body!.move++;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Left", command)) { if (JThrowable.pending !== null) return;
            body!.move--;
        } if (JThrowable.pending !== null) return;
    }
    

    step(layer: GDGameLayer | null, elapsed: i64, gravity: f64, maxFall: f64, jump: f64, maxSpeed: f64, acceleration: f64, deceleration: f64): void {
        if (JThrowable.pending !== null) return;
        if (elapsed <= (<i64>0) || layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (!body!.customJumpSpeed) {
            body!.jumpSpeed = jump;
        }
        if (!body!.customGravity) {
            body!.gravity = gravity;
        }
        if (!body!.customMaxFall) {
            body!.maxFall = maxFall;
        }
        if (body!.paused) {
            return;
        }
        body!.maxSpeed = maxSpeed;
        let limit: f64 = this.maximumSpeed(layer); if (JThrowable.pending !== null) return;
        let seconds: f64 = JMath.min(elapsed, (<i64>100)) / 1000.0; if (JThrowable.pending !== null) return;
        if (body!.remainingMillis > 0) {
            { const jo = body; const jt = JMath.max((<i64>0), body!.remainingMillis - elapsed); if (JThrowable.pending !== null) return; jo!.remainingMillis = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let ladder: bool = (!this.ladders!.isEmpty() && (body!.climbing || body!.grabLadder || body!.climb != 0)) && this.nearLadder(layer); if (JThrowable.pending !== null) return;
        body!.climbing = ladder && (!body!.jump || body!.climb != 0);
        body!.grabLadder = false;
        if (body!.climbing) {
            body!.jump = false;
            body!.canJump = true;
            body!.sustainLeft = 0;
        }
        let takingOff: bool = (body!.canJump || body!.remainingMillis > 0) && body!.jump;
        if (takingOff) {
            body!.remainingMillis = 0;
            body!.vy = -body!.jumpSpeed;
            if (body!.evaluator) {
                body!.flightTime = 0;
                body!.flightSpeed = body!.jumpSpeed;
                body!.flightSustain = body!.sustainDuration;
            }
            body!.sustainLeft = body!.sustainDuration;
            body!.canJump = false;
        }
        body!.jump = false;
        if (!body!.dashing && body!.move != 0) {
            body!.facing = (body!.move < 0 ? -1 : 1);
        }
        if (body!.dashHeld && body!.dashReady && body!.maxDuration > 0) {
            body!.dashReady = false;
            body!.dashing = true;
            body!.dashTime = 0;
            body!.vx = body!.facing * body!.dashInitial;
            body!.vy = 0;
            body!.remainderY = 0;
        }
        if (body!.dashing && (body!.requestDive || body!.dashTime >= body!.maxDuration || (!body!.dashHeld && body!.dashTime >= body!.minDuration))) {
            body!.dashing = false;
        }
        if (!body!.dashHeld && body!.grounded && !body!.dashing) {
            body!.dashReady = true;
        }
        body!.dashHeld = false;
        if (body!.dashing) {
            body!.dashTime += seconds;
            { const jo = body; const jt = body!.facing * JMath.min(body!.dashMax, JMath.abs(body!.vx) + body!.dashAcceleration * seconds); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
        } else if (body!.move != 0) {
            { const jo = body; const jt = JMath.max(-limit, JMath.min(limit, body!.vx + JMath.signum(body!.move) * acceleration * seconds)); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
        } else {
            { const jo = body; const jt = JMath.signum(body!.vx) * JMath.max(0, JMath.abs(body!.vx) - deceleration * seconds); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        body!.move = 0;
        if (body!.requestDive && body!.diveLimit > 0) {
            body!.diving = true;
            body!.remainingMillis = 0;
            body!.canJump = false;
            body!.vy = body!.diveSpeed;
            body!.remainderY = 0;
        }
        body!.requestDive = false;
        if (!body!.jumpHeld && body!.evaluator) {
            { const jo = body; const jt = JMath.min(body!.flightTime, body!.flightSustain); if (JThrowable.pending !== null) return; jo!.flightSustain = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!body!.jumpHeld || body!.vy >= 0 || body!.dashing || body!.diving) {
            body!.sustainLeft = 0;
        }
        body!.jumpHeld = false;
        let sustained: f64 = JMath.min(seconds, body!.sustainLeft); if (JThrowable.pending !== null) return;
        body!.sustainLeft -= sustained;
        body!.remainderX += body!.vx * seconds;
        if (body!.evaluator && body!.flightSpeed > 0 && !body!.diving && !body!.dashing && !body!.climbing) {
            let before: f64 = GDPlatformerTrajectory.jumpY(body!.flightTime, body!.flightSustain, body!.flightSpeed, body!.gravity, body!.maxFall); if (JThrowable.pending !== null) return;
            body!.flightTime += seconds;
            let after: f64 = GDPlatformerTrajectory.jumpY(body!.flightTime, body!.flightSustain, body!.flightSpeed, body!.gravity, body!.maxFall); if (JThrowable.pending !== null) return;
            { const jo = body; const jt = (after - before) / seconds; if (JThrowable.pending !== null) return; jo!.vy = jt; }; if (JThrowable.pending !== null) return;
            body!.remainderY += after - before;
        } else {
            body!.flightSpeed = 0;
            { const jo = body; const jt = (body!.diving ? JMath.min(body!.diveLimit, body!.vy + body!.diveGravity * seconds) : JMath.min(body!.maxFall, body!.vy + ((body!.dashing ? body!.dashGravity : body!.gravity)) * (seconds - sustained))); if (JThrowable.pending !== null) return; jo!.vy = jt; }; if (JThrowable.pending !== null) return;
            if (body!.climbing) {
                body!.vy = (<f64>(body!.climb)) * limit;
            }
            body!.remainderY += body!.vy * seconds;
        } if (JThrowable.pending !== null) return;
        body!.climb = 0;
        let dx: i32 = (<i32>(body!.remainderX));
        let dy: i32 = (<i32>(body!.remainderY));
        body!.remainderX -= dx;
        body!.remainderY -= dy;
        let x: i32 = layer!.getXP() + dx; if (JThrowable.pending !== null) return;
        let y: i32 = layer!.getYP() + dy; if (JThrowable.pending !== null) return;
        let height: i32 = layer!.getY2() - layer!.getYP(); if (JThrowable.pending !== null) return;
        let wasGrounded: bool = body!.grounded;
        body!.grounded = false;
        const jiterable_3 = this.surfaces;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let platforms: BasicArrayList | null = changetype<BasicArrayList | null>(jiterator_3.next());
            let fixed: StaticArray<i32> | null = this.bounds!.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT); if (JThrowable.pending !== null) return;
            for (let i: i32 = 0; (i < platforms!.size()) && JThrowable.pending === null; i++) {
                let platform: GDGameLayer | null = changetype<GDGameLayer | null>(platforms!.get(i)); if (JThrowable.pending !== null) return;
                if (platform == layer || platform!.isDestroyed()) { if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                let field: bool = platform!.field != GDMarchingField.EMPTY;
                let grid: bool = platform!.grid != GDMutableGrid.EMPTY;
                let rectangles: StaticArray<i32> | null = (field ? platform!.field!.hitboxes() : (grid ? platform!.grid!.bounds : fixed)); if (JThrowable.pending !== null) return;
                let whole: bool = rectangles!.length == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                for (let r: i32 = 0; (r < JMath.max(4, rectangles!.length)) && JThrowable.pending === null; r += 4) {
                    let left: i32 = ((field ? 0 : platform!.getXP())) + ((whole ? 0 : JArrays.get(rectangles, r))); if (JThrowable.pending !== null) return;
                    let right: i32 = (whole ? platform!.getX2() : left + JArrays.get(rectangles, r + 2)); if (JThrowable.pending !== null) return;
                    if (x >= right || layer!.getX2() + dx <= left) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    let top: i32 = ((field ? 0 : platform!.getYP())) + ((whole ? 0 : JArrays.get(rectangles, r + 1))); if (JThrowable.pending !== null) return;
                    let bottom: i32 = (whole ? platform!.getY2() : top + JArrays.get(rectangles, r + 3)); if (JThrowable.pending !== null) return;
                    let footAtTop: bool = body!.initialStep && body!.footOrigin && layer!.getYP() == top; if (JThrowable.pending !== null) return;
                    let startsOnFloor: bool = (body!.initialStep || grid) && !jnp(this.body(platform)).jumpThrough && (footAtTop || layer!.getYP() + height / 2 <= top) && layer!.getY2() > top; if (JThrowable.pending !== null) return;
                    if (body!.vy >= 0 && (layer!.getY2() <= top || startsOnFloor) && y + height >= top) { if (JThrowable.pending !== null) return;
                        y = top - height;
                        body!.flightSpeed = 0;
                        body!.grounded = true;
                        body!.diving = false;
                        body!.canJump = true;
                        body!.vy = 0;
                        body!.remainderY = 0;
                    } else { if (JThrowable.pending !== null) return; if (!jnp(this.body(platform)).jumpThrough && body!.vy < 0 && layer!.getYP() >= bottom && y <= bottom) { if (JThrowable.pending !== null) return;
                        y = bottom;
                        body!.flightSpeed = 0;
                        body!.vy = 0;
                        body!.remainderY = 0;
                    } } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (body!.grounded) {
            body!.remainingMillis = 0;
        } else if (wasGrounded && !takingOff && body!.graceMillis >= 0) {
            body!.canJump = false;
            body!.remainingMillis = body!.graceMillis;
        }
        body!.initialStep = false;
        layer!.setPosition(x, y, layer!.getZP()); if (JThrowable.pending !== null) return;
        layer!.updateGDObject(elapsed); if (JThrowable.pending !== null) return;
    }
}

@global export class Body extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Body";
    }
    controls: StaticArray<string | null> | null = null;
    vx: f64 = 0.0;
    vy: f64 = 0.0;
    remainderX: f64 = 0.0;
    remainderY: f64 = 0.0;
    grounded: bool = false;
    footOrigin: bool = false;
    graceMillis: i64 = 0;
    remainingMillis: i64 = 0;
    initialStep: bool = false;
    paused: bool = false;
    canJump: bool = false;
    jump: bool = false;
    jumpHeld: bool = false;
    touchJumpHeld: bool = false;
    jumpSpeed: f64 = 0.0;
    customJumpSpeed: bool = false;
    evaluator: bool = false;
    customSustain: bool = false;
    gravity: f64 = 0.0;
    maxFall: f64 = 0.0;
    customGravity: bool = false;
    customMaxFall: bool = false;
    flightTime: f64 = 0.0;
    flightSpeed: f64 = 0.0;
    flightSustain: f64 = 0.0;
    sustainLeft: f64 = 0.0;
    sustainDuration: f64 = 0.0;
    diving: bool = false;
    requestDive: bool = false;
    dashHeld: bool = false;
    dashing: bool = false;
    dashReady: bool = false;
    facing: i32 = 0;
    dashTime: f64 = 0.0;
    dashInitial: f64 = 0.0;
    dashAcceleration: f64 = 0.0;
    dashMax: f64 = 0.0;
    dashGravity: f64 = 0.0;
    minDuration: f64 = 0.0;
    maxDuration: f64 = 0.0;
    diveSpeed: f64 = 0.0;
    diveGravity: f64 = 0.0;
    diveLimit: f64 = 0.0;
    move: i32 = 0;
    speedLimit: f64 = 0.0;
    maxSpeed: f64 = 0.0;
    ignoreControls: bool = false;
    jumpThrough: bool = false;
    climbing: bool = false;
    grabLadder: bool = false;
    climb: i32 = 0;

    jfields_Body(): void {
        this.controls = new StaticArray<string | null>(0);
        this.vx = 0.0;
        this.vy = 0.0;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.grounded = false;
        this.footOrigin = false;
        this.graceMillis = (<i64>(-1));
        this.remainingMillis = 0;
        this.initialStep = true;
        this.paused = false;
        this.canJump = true;
        this.jump = false;
        this.jumpHeld = false;
        this.touchJumpHeld = false;
        this.jumpSpeed = 0.0;
        this.customJumpSpeed = false;
        this.evaluator = false;
        this.customSustain = false;
        this.gravity = 1000.0;
        this.maxFall = 700.0;
        this.customGravity = false;
        this.customMaxFall = false;
        this.flightTime = 0.0;
        this.flightSpeed = 0.0;
        this.flightSustain = 0.0;
        this.sustainLeft = 0.0;
        this.sustainDuration = 0.0;
        this.diving = false;
        this.requestDive = false;
        this.dashHeld = false;
        this.dashing = false;
        this.dashReady = true;
        this.facing = 1;
        this.dashTime = 0.0;
        this.dashInitial = 0.0;
        this.dashAcceleration = 0.0;
        this.dashMax = 0.0;
        this.dashGravity = 0.0;
        this.minDuration = 0.0;
        this.maxDuration = 0.0;
        this.diveSpeed = 0.0;
        this.diveGravity = 0.0;
        this.diveLimit = 0.0;
        this.move = 0;
        this.speedLimit = (<f64>(-1));
        this.maxSpeed = 0.0;
        this.ignoreControls = false;
        this.jumpThrough = false;
        this.climbing = false;
        this.grabLadder = false;
        this.climb = 0;
    }

    jinit_Body_0(): Body {
        super.jinit_JObject_0();
        this.jfields_Body();
        return this;
    }
}

