// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
@global export class GDTopDownMotion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDTopDownMotion";
    }
    motions: JWeakHashMap | null = null;
    bounds: JHashMap | null = null;

    jfields_GDTopDownMotion(): void {
    this.motions = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.bounds = new JHashMap().jinit_JHashMap_0();
    }

    jinit_GDTopDownMotion_0(): GDTopDownMotion {
        super.jinit_JObject_0();
        this.jfields_GDTopDownMotion();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.motions!.clear(); if (JThrowable.pending !== null) return;
        this.bounds!.clear(); if (JThrowable.pending !== null) return;
    }
    

    grid(layer: GDGameLayer | null, cellSize: i32, offsetX: i32, offsetY: i32): void {
        if (JThrowable.pending !== null) return;
        let motion: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return;
        motion!.cellSize = cellSize;
        motion!.offsetX = offsetX;
        motion!.offsetY = offsetY;
    }
    

    usesGrid(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.motions!.containsKey(layer) && jnp(this.motions!.get(layer)).cellSize > 0;
    }
    

    velocity(layer: GDGameLayer | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let motion: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return 0.0;
        return (horizontal ? motion!.vx : motion!.vy);
    }
    

    angle(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return jnp(this.motion(layer)).movementAngle;
    }
    

    static stoppingCell(position: i32, speed: f64, deceleration: f64, cellSize: i32, offset: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let distance: f64 = (deceleration > 0.0 ? speed * JMath.abs(speed) / (2.0 * deceleration) : 0); if (JThrowable.pending !== null) return 0;
        let index: f64 = ((<f64>(position - offset)) + distance) / (<f64>(cellSize)); if (JThrowable.pending !== null) return 0;
        return offset + cellSize * JMath.toInt(((speed < 0.0 ? JMath.floor(index) : JMath.ceil(index))));
    }
    

    static arrivalVelocity(distance: i32, limit: f64, deceleration: f64, dt: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (dt <= 0.0) {
            return 0.0;
        }
        let speed: f64 = (deceleration > 0.0 ? JMath.min(limit, JMath.sqrt(2.0 * deceleration * JMath.abs(distance))) : limit); if (JThrowable.pending !== null) return 0.0;
        return JMath.copySign(JMath.min(speed, JMath.abs(distance) / dt), distance);
    }
    

    animateDirection(layer: GDGameLayer | null, prefix: string | null, directions: i32, offset: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return;
        if (directions < 1 || !this.moving(layer)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let degrees: f64 = JMath.toDegrees(JMath.atan2(body!.vy, body!.vx)) - offset; if (JThrowable.pending !== null) return;
        let heading: i32 = JMath.floorMod((<i32>(JMath.round(degrees * (<f64>(directions)) / 360.0))), directions); if (JThrowable.pending !== null) return;
        let animation: string | null = layer!.gdObject!.getAnimation(jstr(prefix) + jstr(heading)); if (JThrowable.pending !== null) return;
        if (layer!.gdObject!.setAnimation(animation)) { if (JThrowable.pending !== null) return;
            layer!.resetAnimation(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    active(layer: GDGameLayer | null, state: GDInstructionState | null, behavior: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (state!.enabled(layer, behavior)) { if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        let body: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return false;
        body!.controls = 0;
        body!.vx = 0;
        body!.vy = 0;
        body!.remainderX = 0;
        body!.remainderY = 0;
        body!.brakingX = false;
        body!.brakingY = false;
        body!.barriers!.clear(); if (JThrowable.pending !== null) return false;
        return false;
    }
    

    usePixelIsometry(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.motion(layer); if (JThrowable.pending !== null) return; jnp(jo).pixelIsometric = true; }; if (JThrowable.pending !== null) return;
    }
    

    needsBounds(): bool {
        if (JThrowable.pending !== null) return false;
        return this.bounds!.isEmpty();
    }
    

    registerBounds(name: string | null, animation: i32, originX: f64, originY: f64, polygons: StaticArray<StaticArray<f64> | null> | null): void {
        if (JThrowable.pending !== null) return;
        let rectangles: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
        const jiterable_1 = polygons;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let points: StaticArray<f64> | null = jiterable_1![jindex_1];
            if (points!.length < 6) {
                continue;
            }
            let left: f64 = JArrays.get(points, 0); if (JThrowable.pending !== null) return;
            let right: f64 = left;
            let top: f64 = JArrays.get(points, 1); if (JThrowable.pending !== null) return;
            let bottom: f64 = top;
            for (let i: i32 = 2; i < points!.length; i += 2) {
                { const jt = JMath.min(left, JArrays.get(points, i)); if (JThrowable.pending !== null) return; left = jt; }; if (JThrowable.pending !== null) return;
                { const jt = JMath.max(right, JArrays.get(points, i)); if (JThrowable.pending !== null) return; right = jt; }; if (JThrowable.pending !== null) return;
                { const jt = JMath.min(top, JArrays.get(points, i + 1)); if (JThrowable.pending !== null) return; top = jt; }; if (JThrowable.pending !== null) return;
                { const jt = JMath.max(bottom, JArrays.get(points, i + 1)); if (JThrowable.pending !== null) return; bottom = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (right > left && bottom > top) {
                rectangles!.add1(StaticArray.fromArray<i32>([JMath.toInt(JMath.floor(left - originX)), JMath.toInt(JMath.floor(top - originY)), JMath.toInt(JMath.ceil(right - originX)), JMath.toInt(JMath.ceil(bottom - originY))])); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.bounds!.put(jstr(jstr(name) + jstr("/")) + jstr(animation), rectangles!.toArray1(new StaticArray<StaticArray<i32> | null>(0))); if (JThrowable.pending !== null) return;
    }
    

    motion(layer: GDGameLayer | null): Motion | null {
        if (JThrowable.pending !== null) return null;
        if (!this.motions!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            this.motions!.put(layer, new Motion().jinit_Motion_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.motions!.get(layer);
    }
    

    movingAround(layer: GDGameLayer | null, center: f64, tolerance: f64): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.moving(layer)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let body: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return false;
        let delta: f64 = JMath.toDegrees(JMath.atan2(body!.vy, body!.vx)) - center; if (JThrowable.pending !== null) return false;
        return JMath.abs(JMath.IEEEremainder(delta, 360.0)) <= tolerance;
    }
    

    moving(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let body: Motion | null = changetype<Motion | null>(this.motions!.get(layer)); if (JThrowable.pending !== null) return false;
        return body != null && (body!.vx != 0 || body!.vy != 0);
    }
    

    remappedControls(layer: GDGameLayer | null, state: GDInstructionState | null, behavior: string | null, up: string | null, left: string | null, down: string | null, right: string | null): void {
        if (JThrowable.pending !== null) return;
        if (!state!.enabled(layer, behavior)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(up) && state!.held(up)) { if (JThrowable.pending !== null) return;
            this.control(layer, "Up"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(left) && state!.held(left)) { if (JThrowable.pending !== null) return;
            this.control(layer, "Left"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(down) && state!.held(down)) { if (JThrowable.pending !== null) return;
            this.control(layer, "Down"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(right) && state!.held(right)) { if (JThrowable.pending !== null) return;
            this.control(layer, "Right"); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    control(layer: GDGameLayer | null, name: string | null): void {
        if (JThrowable.pending !== null) return;
        let body: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Left", name)) { if (JThrowable.pending !== null) return;
            body!.controls |= 1;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Right", name)) { if (JThrowable.pending !== null) return;
            body!.controls |= 2;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Up", name)) { if (JThrowable.pending !== null) return;
            body!.controls |= 4;
        } if (JThrowable.pending !== null) return;
        if (JString.equalsIgnoreCase1("Down", name)) { if (JThrowable.pending !== null) return;
            body!.controls |= 8;
        } if (JThrowable.pending !== null) return;
    }
    

    useNavigationCollision(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.motion(layer); if (JThrowable.pending !== null) return; jnp(jo).navigationCollision = true; }; if (JThrowable.pending !== null) return;
    }
    

    separate(layer: GDGameLayer | null, obstacle: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let body: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return;
        if (!body!.barriers!.contains(obstacle)) { if (JThrowable.pending !== null) return;
            body!.barriers!.add1(obstacle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.pushOut(layer, obstacle, body); if (JThrowable.pending !== null) return;
    }
    

    pushOut(layer: GDGameLayer | null, obstacle: GDGameLayer | null, body: Motion | null): void {
        if (JThrowable.pending !== null) return;
        let surfaces: StaticArray<i32> | null = obstacle!.tileSurfaces;
        if (surfaces != GDGameLayer.NO_TILE_SURFACES) {
            for (let i: i32 = 0; i < surfaces!.length; i += 4) {
                this.separateRectangle(layer, body, obstacle!.getXP() + JArrays.get(surfaces, i), obstacle!.getYP() + JArrays.get(surfaces, i + 1), obstacle!.getXP() + JArrays.get(surfaces, i + 2), obstacle!.getYP() + JArrays.get(surfaces, i + 3)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let key: string | null = jstr(jstr(obstacle!.gdObject!.name) + jstr("/")) + jstr(obstacle!.gdObject!.animation);
        if (this.bounds!.containsKey(key)) { if (JThrowable.pending !== null) return;
            const jiterable_2 = this.bounds!.get(key); if (JThrowable.pending !== null) return;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let rectangle: StaticArray<i32> | null = changetype<StaticArray<i32> | null>(jiterator_2.next());
                this.separateRectangle(layer, body, obstacle!.getXP() + JArrays.get(rectangle, 0), obstacle!.getYP() + JArrays.get(rectangle, 1), obstacle!.getXP() + JArrays.get(rectangle, 2), obstacle!.getYP() + JArrays.get(rectangle, 3)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.separateRectangle(layer, body, obstacle!.getXP(), obstacle!.getYP(), obstacle!.getXP() + obstacle!.gdObject!.width, obstacle!.getYP() + obstacle!.gdObject!.height); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    separateRectangle(layer: GDGameLayer | null, body: Motion | null, minX: i32, minY: i32, maxX: i32, maxY: i32): void {
        if (JThrowable.pending !== null) return;
        let x: i32 = layer!.getXP(); if (JThrowable.pending !== null) return;
        let y: i32 = layer!.getYP(); if (JThrowable.pending !== null) return;
        let key: string | null = jstr(jstr(layer!.gdObject!.name) + jstr("/")) + jstr(layer!.gdObject!.animation);
        let shapes: StaticArray<StaticArray<i32> | null> | null = this.bounds!.get(key); if (JThrowable.pending !== null) return;
        if (shapes != null) {
            const jiterable_3 = shapes;
            for (let jindex_3: i32 = 0; jindex_3 < jiterable_3!.length; jindex_3++) {
                let shape: StaticArray<i32> | null = jiterable_3![jindex_3];
                this.resolveOverlap(layer, body, layer!.getXP() + JArrays.get(shape, 2) - minX, maxX - layer!.getXP() - JArrays.get(shape, 0), layer!.getYP() + JArrays.get(shape, 3) - minY, maxY - layer!.getYP() - JArrays.get(shape, 1)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else {
            this.resolveOverlap(layer, body, x + layer!.gdObject!.width - minX, maxX - x, y + layer!.gdObject!.height - minY, maxY - y); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    resolveOverlap(layer: GDGameLayer | null, body: Motion | null, left: i32, right: i32, top: i32, bottom: i32): void {
        if (JThrowable.pending !== null) return;
        let x: i32 = layer!.getXP(); if (JThrowable.pending !== null) return;
        let y: i32 = layer!.getYP(); if (JThrowable.pending !== null) return;
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (JMath.min(left, right) < JMath.min(top, bottom)) { if (JThrowable.pending !== null) return;
            layer!.setPosition(x + ((left < right ? -left : right)), y, layer!.getZP()); if (JThrowable.pending !== null) return;
            body!.vx = 0;
            body!.remainderX = 0;
        } else { if (JThrowable.pending !== null) return;
            layer!.setPosition(x, y + ((top < bottom ? -top : bottom)), layer!.getZP()); if (JThrowable.pending !== null) return;
            body!.vy = 0;
            body!.remainderY = 0;
        } if (JThrowable.pending !== null) return;
        layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
    }
    

    ignoreDefaultControls(layer: GDGameLayer | null, ignore: bool): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.motion(layer); if (JThrowable.pending !== null) return; jnp(jo).defaultControls = (ignore ? 0 : 1); }; if (JThrowable.pending !== null) return;
    }
    

    setting(layer: GDGameLayer | null, speed: bool, initial: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let motion: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return 0.0;
        let setting: f64 = (speed ? motion!.speedSetting : motion!.decelerationSetting);
        return (setting < 0.0 ? initial : setting);
    }
    

    configure(layer: GDGameLayer | null, speed: bool, value: f64): void {
        if (JThrowable.pending !== null) return;
        if (speed) {
            { const jo = this.motion(layer); const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jnp(jo).speedSetting = jt; }; if (JThrowable.pending !== null) return;
        } else {
            { const jo = this.motion(layer); const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jnp(jo).decelerationSetting = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    step(layer: GDGameLayer | null, state: GDInstructionState | null, elapsed: i64, initialControls: bool, diagonals: bool, defaultSpeed: f64, acceleration: f64, defaultDeceleration: f64, rotate: bool, turnRate: f64, offset: f64, movementOffset: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Motion | null = this.motion(layer); if (JThrowable.pending !== null) return;
        let speed: f64 = (body!.speedSetting < 0 ? defaultSpeed : body!.speedSetting);
        let defaults: bool = (body!.defaultControls < 0 ? initialControls : body!.defaultControls == 1);
        let deceleration: f64 = (body!.decelerationSetting < 0 ? defaultDeceleration : body!.decelerationSetting);
        let dt: f64 = JMath.max(0, elapsed) * 0.001; if (JThrowable.pending !== null) return;
        let keys: i32 = body!.controls;
        body!.controls = 0;
        let x: i32 = (((keys & 2) != 0 || defaults && state!.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state!.held("Left") ? 1 : 0)); if (JThrowable.pending !== null) return;
        let y: i32 = (!diagonals && x != 0 ? 0 : (((keys & 8) != 0 || defaults && state!.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state!.held("Up") ? 1 : 0))); if (JThrowable.pending !== null) return;
        let grid: bool = body!.cellSize > 0 && movementOffset == 0.0;
        let brakeX: bool = grid && x == 0 && JMath.abs(body!.vx) > 0.00001; if (JThrowable.pending !== null) return;
        let brakeY: bool = grid && y == 0 && JMath.abs(body!.vy) > 0.00001; if (JThrowable.pending !== null) return;
        if (brakeX && !body!.brakingX) {
            { const jo = body; const jt = GDTopDownMotion.stoppingCell(layer!.getXP(), body!.vx, deceleration, body!.cellSize, body!.offsetX); if (JThrowable.pending !== null) return; jo!.targetX = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (brakeY && !body!.brakingY) {
            { const jo = body; const jt = GDTopDownMotion.stoppingCell(layer!.getYP(), body!.vy, deceleration, body!.cellSize, body!.offsetY); if (JThrowable.pending !== null) return; jo!.targetY = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        body!.brakingX = brakeX;
        body!.brakingY = brakeY;
        let active: bool = x != 0 || y != 0;
        let heading: f64 = JMath.atan2(y, x) + JMath.toRadians(movementOffset); if (JThrowable.pending !== null) return;
        let goalX: f64 = (active ? speed * JMath.cos(heading) : 0); if (JThrowable.pending !== null) return;
        let goalY: f64 = (active ? speed * JMath.sin(heading) : 0); if (JThrowable.pending !== null) return;
        let difference: f64 = JMath.hypot(goalX - body!.vx, goalY - body!.vy); if (JThrowable.pending !== null) return;
        let limit: f64 = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            body!.vx = goalX;
            body!.vy = goalY;
        } else {
            { const jo = body; const jl = jo!.vx; const jt = (goalX - body!.vx) * limit / difference; if (JThrowable.pending !== null) return; jo!.vx = jl + jt; }; if (JThrowable.pending !== null) return;
            { const jo = body; const jl = jo!.vy; const jt = (goalY - body!.vy) * limit / difference; if (JThrowable.pending !== null) return; jo!.vy = jl + jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (brakeX) {
            { const jo = body; const jt = GDTopDownMotion.arrivalVelocity(body!.targetX - layer!.getXP(), speed, deceleration, dt); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
            if (!diagonals) {
                body!.vy = 0;
            }
        } if (JThrowable.pending !== null) return;
        if (brakeY) {
            { const jo = body; const jt = GDTopDownMotion.arrivalVelocity(body!.targetY - layer!.getYP(), speed, deceleration, dt); if (JThrowable.pending !== null) return; jo!.vy = jt; }; if (JThrowable.pending !== null) return;
            if (!diagonals) {
                body!.vx = 0;
            }
        } if (JThrowable.pending !== null) return;
        if (!this.moving(layer)) { if (JThrowable.pending !== null) return;
            body!.barriers!.clear(); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        { const jo = body; const jt = JMath.toDegrees(JMath.atan2(body!.vy, body!.vx)); if (JThrowable.pending !== null) return; jo!.movementAngle = jt; }; if (JThrowable.pending !== null) return;
        if (body!.pixelIsometric) {
            let projected: f64 = JMath.sqrt(0.5) * dt; if (JThrowable.pending !== null) return;
            body!.remainderX += (body!.vx - body!.vy) * projected;
            body!.remainderY += (body!.vx + body!.vy) * projected * 0.5;
        } else {
            body!.remainderX += body!.vx * dt;
            body!.remainderY += body!.vy * dt;
        } if (JThrowable.pending !== null) return;
        let dx: i32 = (<i32>(body!.remainderX));
        let dy: i32 = (<i32>(body!.remainderY));
        body!.remainderX -= dx;
        body!.remainderY -= dy;
        if (rotate) {
            let diff: f64 = JMath.IEEEremainder(JMath.toDegrees(JMath.atan2(body!.vy, body!.vx)) + offset - (<f64>((<f64>(layer!.gdObject!.Angle_0())))), 360); if (JThrowable.pending !== null) return;
            { const jo = body; const jl = jo!.remainderAngle; const jt = JMath.max(-turnRate * dt, JMath.min(diff, turnRate * dt)); if (JThrowable.pending !== null) return; jo!.remainderAngle = jl + jt; }; if (JThrowable.pending !== null) return;
            let change: i32 = (<i32>(body!.remainderAngle));
            body!.remainderAngle -= change;
            if (change != 0) {
                layer!.gdObject!.setAngle_2((<i16>(((<i32>((<i32>(layer!.gdObject!.Angle_0())))) + change))), layer); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (brakeX && layer!.getXP() + dx == body!.targetX) { if (JThrowable.pending !== null) return;
            body!.vx = 0;
            body!.remainderX = 0;
        } if (JThrowable.pending !== null) return;
        if (brakeY && layer!.getYP() + dy == body!.targetY) { if (JThrowable.pending !== null) return;
            body!.vy = 0;
            body!.remainderY = 0;
        } if (JThrowable.pending !== null) return;
        let nextX: i32 = layer!.getXP() + dx; if (JThrowable.pending !== null) return;
        let nextY: i32 = layer!.getYP() + dy; if (JThrowable.pending !== null) return;
        if (body!.navigationCollision && !state!.navigation!.traversable(nextX, nextY)) { if (JThrowable.pending !== null) return;
            if (state!.navigation!.traversable(nextX, layer!.getYP())) { if (JThrowable.pending !== null) return;
                { const jt = layer!.getYP(); if (JThrowable.pending !== null) return; nextY = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (state!.navigation!.traversable(layer!.getXP(), nextY)) { if (JThrowable.pending !== null) return;
                { const jt = layer!.getXP(); if (JThrowable.pending !== null) return; nextX = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                { const jt = layer!.getXP(); if (JThrowable.pending !== null) return; nextX = jt; }; if (JThrowable.pending !== null) return;
                { const jt = layer!.getYP(); if (JThrowable.pending !== null) return; nextY = jt; }; if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        body!.navigationCollision = false;
        layer!.setPosition(nextX, nextY, layer!.getZP()); if (JThrowable.pending !== null) return;
        layer!.updateGDObject(elapsed); if (JThrowable.pending !== null) return;
        const jiterable_4 = body!.barriers;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let barrier: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_4.next());
            if (!barrier!.isDestroyed()) { if (JThrowable.pending !== null) return;
                this.pushOut(layer, barrier, body); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        body!.barriers!.clear(); if (JThrowable.pending !== null) return;
    }
}

@global export class Motion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Motion";
    }
    vx: f64 = 0.0;
    vy: f64 = 0.0;
    remainderX: f64 = 0.0;
    remainderY: f64 = 0.0;
    remainderAngle: f64 = 0.0;
    movementAngle: f64 = 0.0;
    speedSetting: f64 = 0.0;
    decelerationSetting: f64 = 0.0;
    defaultControls: i32 = 0;
    controls: i32 = 0;
    cellSize: i32 = 0;
    offsetX: i32 = 0;
    offsetY: i32 = 0;
    brakingX: bool = false;
    brakingY: bool = false;
    pixelIsometric: bool = false;
    navigationCollision: bool = false;
    targetX: i32 = 0;
    targetY: i32 = 0;
    barriers: JArrayList | null = null;

    jfields_Motion(): void {
        this.vx = 0.0;
        this.vy = 0.0;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.remainderAngle = 0.0;
        this.movementAngle = 0.0;
        this.speedSetting = (<f64>(-1));
        this.decelerationSetting = (<f64>(-1));
        this.defaultControls = -1;
        this.controls = 0;
        this.cellSize = 0;
        this.offsetX = 0;
        this.offsetY = 0;
        this.brakingX = false;
        this.brakingY = false;
        this.pixelIsometric = false;
        this.navigationCollision = false;
        this.targetX = 0;
        this.targetY = 0;
        this.barriers = new JArrayList().jinit_JArrayList_0();
    }

    jinit_Motion_0(): Motion {
        super.jinit_JObject_0();
        this.jfields_Motion();
        return this;
    }
}

