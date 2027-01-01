/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const GDGameLayer
import { GDMutableGrid } from '../../../../org/allbinary/game/layer/GDMutableGrid.js';
//not GWT import const GDPrimitiveDrawing
import { GDMarchingField } from '../../../../org/allbinary/game/layer/GDMarchingField.js';
//not GWT import const GDMarchingField
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Body } from './Body.js';
//sameFolderImports - not GWT import - same folder const Body
import { GDPlatformerTrajectory } from './GDPlatformerTrajectory.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmax(a, b) { return a >= b ? a : b; }
function jr$lmin(a, b) { return a <= b ? a : b; }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a, b) { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
export class GDPlatformMotion extends Object {
    constructor() {
        super(...arguments);
        this.bodies = new WeakHashMap();
        this.bounds = new IdentityHashMap();
        this.surfaces = new ArrayList();
        this.ladders = new ArrayList();
    }
    body(layer) {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new GDPlatformMotion.Body());
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.bodies.get(layer);
        ;
    }
    reset() {
        this.surfaces.clear();
        this.ladders.clear();
        this.bodies.clear();
        this.bounds.clear();
    }
    beginFrame() {
        this.surfaces.clear();
        this.ladders.clear();
    }
    addLadders(...args) {
        if (args.length === 1)
            return this.addLadders$overload1(args[0]);
        if (args.length === 2)
            return this.addLadders$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: addLadders');
    }
    addLadders$overload1(platforms) {
        this.ladders.add(platforms);
    }
    addLadders$overload2(platforms, rectangles) {
        this.addLadders$overload1(platforms);
        this.bounds.put(platforms, rectangles);
    }
    //@Throws(Exception.constructor)
    addJumpThroughTiles(platforms, rectangles) {
        this.addSurfaces$overload2(platforms, rectangles);
        for (let i = 0; i < platforms.size(); i++) {
            this.jumpThrough(platforms.get(i), true);
        }
    }
    onLadder(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).climbing;
    }
    //@Throws(Exception.constructor)
    nearLadder(layer) {
        let mid = layer.getXP() + (layer.gdObject.width / 2 | 0) | 0;
        ;
        for (const list of this.ladders) {
            for (let i = 0; i < list.size(); i++) {
                let ladder = list.get(i);
                ;
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds.containsKey(list)) {
                    let rectangles = this.bounds.get(list);
                    ;
                    for (let r = 0; r < rectangles.length; r = r + 4 | 0) {
                        let left = ladder.getXP() + rectangles[r] | 0;
                        ;
                        let top = ladder.getYP() + rectangles[r + 1] | 0;
                        ;
                        if (mid >= left && mid < (left + rectangles[r + 2] | 0) && layer.getY2() > top && layer.getYP() < (top + rectangles[r + 3] | 0)) {
                            //if statement needs to be on the same line and ternary does not work the same way.
                            return true;
                        }
                    }
                    continue;
                }
                if (mid >= ladder.getXP() && mid < ladder.getX2() && layer.getY2() > ladder.getYP() && layer.getYP() < ladder.getY2()) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return true;
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    addSurfaces(...args) {
        if (args.length === 1)
            return this.addSurfaces$overload1(args[0]);
        if (args.length === 2)
            return this.addSurfaces$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: addSurfaces');
    }
    addSurfaces$overload1(platforms) {
        this.surfaces.add(platforms);
    }
    contains(target, x, y) {
        for (const list of this.bounds.keySet()) {
            if (!list.contains(target)) {
                continue;
            }
            let rectangles = this.bounds.get(list);
            ;
            for (let r = 0; r < rectangles.length; r = r + 4 | 0) {
                let left = target.getXP() + rectangles[r] | 0;
                ;
                let top = target.getYP() + rectangles[r + 1] | 0;
                ;
                if (x >= left && x < (left + rectangles[r + 2] | 0) && y >= top && y < (top + rectangles[r + 3] | 0)) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return true;
                }
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }
    addSurfaces$overload2(platforms, rectangles) {
        this.addSurfaces$overload1(platforms);
        this.bounds.put(platforms, rectangles);
    }
    falling(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).vy > 0;
    }
    grounded(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).grounded;
    }
    markFootOrigin(layer) {
        this.body(layer).footOrigin = true;
    }
    canJump(layer) {
        let body = this.body(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return !body.paused && (body.canJump || body.remainingMillis > 0);
    }
    allowJump(layer) {
        this.body(layer).canJump = true;
    }
    jumpSpeed(...args) {
        if (args.length === 2 && typeof args[1] === 'number')
            return this.jumpSpeed$overload2(args[0], args[1]);
        if (args.length === 1)
            return this.jumpSpeed$overload1(args[0]);
        throw new TypeError('No matching overload: jumpSpeed');
    }
    jumpSpeed$overload1(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).jumpSpeed;
    }
    //@Throws(Exception.constructor)
    configureEvaluator(characters, gravity, maxFall, maxSpeed, sustain, height) {
        for (let index = 0; index < characters.size(); index++) {
            let layer = characters.get(index);
            ;
            let body = this.body(layer);
            ;
            if (body.evaluator) {
                continue;
            }
            body.evaluator = true;
            body.gravity = gravity;
            body.maxFall = maxFall;
            body.maxSpeed = maxSpeed;
            this.setJumpSustain(layer, sustain);
            this.jumpHeight(layer, height);
        }
    }
    gravity(...args) {
        if (args.length === 2 && typeof args[1] === 'number')
            return this.gravity$overload2(args[0], args[1]);
        if (args.length === 1)
            return this.gravity$overload1(args[0]);
        throw new TypeError('No matching overload: gravity');
    }
    gravity$overload1(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).gravity;
    }
    maxFall(...args) {
        if (args.length === 2 && typeof args[1] === 'number')
            return this.maxFall$overload2(args[0], args[1]);
        if (args.length === 1)
            return this.maxFall$overload1(args[0]);
        throw new TypeError('No matching overload: maxFall');
    }
    maxFall$overload1(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).maxFall;
    }
    sustain(...args) {
        if (args.length === 2 && typeof args[1] === 'number')
            return this.sustain$overload2(args[0], args[1]);
        if (args.length === 1)
            return this.sustain$overload1(args[0]);
        throw new TypeError('No matching overload: sustain');
    }
    sustain$overload1(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).sustainDuration;
    }
    gravity$overload2(layer, value) {
        let body = this.body(layer);
        ;
        body.gravity = Math.max(0, value);
        body.customGravity = true;
    }
    maxFall$overload2(layer, value) {
        let body = this.body(layer);
        ;
        body.maxFall = Math.max(0, value);
        body.customMaxFall = true;
    }
    sustain$overload2(layer, value) {
        let body = this.body(layer);
        ;
        body.sustainDuration = Math.max(0, value);
        body.customSustain = true;
    }
    jumpHeight(layer, height) {
        let body = this.body(layer);
        ;
        this.jumpSpeed$overload2(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall));
    }
    drawJump(layer, painter) {
        let body = this.body(layer);
        ;
        let frequency = 30;
        ;
        let samples = 3 * frequency;
        ;
        let x = new Array(samples).fill(0);
        ;
        let held = new Array(samples).fill(0);
        ;
        let released = new Array(samples).fill(0);
        ;
        let speed = this.maximumSpeed(layer);
        ;
        for (let index = 0; index < samples; index++) {
            let time = index / frequency;
            ;
            x[index] = jr$l2i(jr$d2l(Math.round(speed * time)));
            held[index] = jr$l2i(jr$d2l(Math.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall))));
            released[index] = jr$l2i(jr$d2l(Math.round(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall))));
        }
        painter.drawBand(x, held, released);
    }
    evaluateJump(layer, property, value, sustain) {
        let body = this.body(layer);
        ;
        let speed = body.jumpSpeed;
        ;
        if ((property === "JumpY")) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall);
            ;
        }
        if ((property === "JumpPeakTime") || (property === "JumpPeakY")) {
            let peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall);
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return ((property === "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDPlatformerTrajectory.crossingTime(value, (property === "JumpDownTime"), sustain, speed, body.gravity, body.maxFall);
        ;
    }
    jumpSpeed$overload2(layer, value) {
        let body = this.body(layer);
        ;
        body.jumpSpeed = Math.max(0, value);
        body.customJumpSpeed = true;
    }
    coyoteTime(layer, seconds) {
        let body = this.body(layer);
        ;
        if (body.initialStep) {
            body.canJump = false;
        }
        body.graceMillis = jr$lmax(0, jr$d2l(Math.round(seconds * 1000)));
    }
    canCoyoteJump(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).remainingMillis > 0;
    }
    jumping(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return !this.onLadder(layer) && this.body(layer).vy < 0;
    }
    hasBodies() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return !this.bodies.isEmpty();
    }
    usesLayerBounds(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.bodies.containsKey(layer) && this.body(layer).maxSpeed > 0;
    }
    horizontalSpeed(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.body(layer).vx;
    }
    moving(layer) {
        let body = this.body(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return body.vx != 0 || body.vy != 0 || body.move != 0;
    }
    movingEvenALittle(layer) {
        let body = this.body(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return body.vx != 0 || body.vy != 0;
    }
    setMaximumSpeed(layer, value) {
        this.body(layer).speedLimit = Math.max(0, value);
    }
    maximumSpeed(layer) {
        let body = this.body(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (body.speedLimit >= 0 ? body.speedLimit : body.maxSpeed);
    }
    ignoreControls(layer, ignore) {
        this.body(layer).ignoreControls = ignore;
    }
    jumpThrough(layer, jumpThrough) {
        this.body(layer).jumpThrough = jumpThrough;
    }
    active(layer, active) {
        this.body(layer).paused = !active;
    }
    configureDive(layer, speed, gravity, limit) {
        let body = this.body(layer);
        ;
        body.diveSpeed = speed;
        body.diveGravity = gravity;
        body.diveLimit = limit;
    }
    configureDash(layer, initial, acceleration, maximum, gravity, minimumTime, maximumTime) {
        let body = this.body(layer);
        ;
        body.dashInitial = initial;
        body.dashAcceleration = acceleration;
        body.dashMax = maximum;
        body.dashGravity = gravity;
        body.minDuration = minimumTime;
        body.maxDuration = maximumTime;
    }
    dash(layer) {
        this.body(layer).dashHeld = true;
    }
    dive(layer) {
        let body = this.body(layer);
        ;
        if (!body.paused && !body.grounded && !body.diving && body.vy != 0) {
            body.requestDive = true;
        }
    }
    setJumpSustain(layer, seconds) {
        let body = this.body(layer);
        ;
        if (!body.customSustain) {
            body.sustainDuration = Math.max(0, seconds);
        }
    }
    mapControls(layer, up, left, down, right, jump) {
        this.body(layer).controls = [
            up, left, down, right, jump
        ];
    }
    remappedControls(layer, state, defaults) {
        let body = this.body(layer);
        ;
        if (body.controls.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (body.ignoreControls || body.paused) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (state.held(body.controls[0])) {
            this.control(layer, "Up");
        }
        if (state.held(body.controls[1])) {
            this.control(layer, "Left");
        }
        if (state.held(body.controls[2])) {
            this.control(layer, "Down");
        }
        if (state.held(body.controls[3])) {
            this.control(layer, "Right");
        }
        body.jumpHeld = state.held(body.controls[4]);
        if (state.justPressed(body.controls[4])) {
            this.control(layer, "Jump");
        }
    }
    defaultControls(layer, state) {
        let body = this.body(layer);
        ;
        if (body.ignoreControls || body.paused) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.ladders.isEmpty()) {
            if (state.held("Up")) {
                this.control(layer, "Up");
            }
            if (state.held("Down")) {
                this.control(layer, "Down");
            }
        }
        if (state.held("Left")) {
            this.control(layer, "Left");
        }
        if (state.held("Right")) {
            this.control(layer, "Right");
        }
        body.jumpHeld = state.held("Space") || state.held("Up") || state.held("LShift");
        if (state.justPressed("Space") || state.justPressed("Up") || state.justPressed("LShift")) {
            this.control(layer, "Jump");
        }
    }
    touchControls(layer, state, mapper, sticks, buttons) {
        let body = this.body(layer);
        ;
        if (body.paused || !state.enabled(layer, mapper)) {
            body.touchJumpHeld = false;
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (let i = 0; i < sticks.size(); i++) {
            let stick = sticks.get(i);
            ;
            if (state.joystick(stick, false) <= 0.2) {
                continue;
            }
            let direction = state.joystick(stick, true);
            ;
            let angle = Math.abs(direction);
            ;
            if (angle < 67.5) {
                this.control(layer, "Right");
            }
            if (angle > 112.5) {
                this.control(layer, "Left");
            }
            if (!this.ladders.isEmpty() && angle > 22.5 && angle < 157.5) {
                this.control(layer, (direction < 0 ? "Up" : "Down"));
            }
            break;
        }
        let pressed = state.pressingAny(buttons);
        ;
        if (pressed && !body.touchJumpHeld) {
            this.control(layer, "Jump");
        }
        body.touchJumpHeld = pressed;
        body.jumpHeld = !!(body.jumpHeld | pressed);
    }
    control(layer, command) {
        let body = this.body(layer);
        ;
        if (jr$seqi("Jump", command)) {
            body.jump = true;
            body.jumpHeld = true;
        }
        if (jr$seqi("Ladder", command)) {
            body.grabLadder = true;
        }
        if (jr$seqi("Up", command)) {
            body.climb = -1;
        }
        if (jr$seqi("Down", command)) {
            body.climb = 1;
        }
        if (jr$seqi("Right", command)) {
            body.move = body.move + 1 | 0;
        }
        if (jr$seqi("Left", command)) {
            body.move = body.move - 1 | 0;
        }
    }
    //@Throws(Exception.constructor)
    step(layer, elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration) {
        if (elapsed <= 0 || layer.isDestroyed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let body = this.body(layer);
        ;
        if (!body.customJumpSpeed) {
            body.jumpSpeed = jump;
        }
        if (!body.customGravity) {
            body.gravity = gravity;
        }
        if (!body.customMaxFall) {
            body.maxFall = maxFall;
        }
        if (body.paused) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        body.maxSpeed = maxSpeed;
        let limit = this.maximumSpeed(layer);
        ;
        let seconds = Number(jr$lmin(elapsed, 100)) / 1000.0;
        ;
        if (body.remainingMillis > 0) {
            body.remainingMillis = jr$lmax(0, jr$lsub(body.remainingMillis, elapsed));
        }
        let ladder = (!this.ladders.isEmpty() && (body.climbing || body.grabLadder || body.climb != 0)) && this.nearLadder(layer);
        ;
        body.climbing = ladder && (!body.jump || body.climb != 0);
        body.grabLadder = false;
        if (body.climbing) {
            body.jump = false;
            body.canJump = true;
            body.sustainLeft = 0;
        }
        let takingOff = (body.canJump || body.remainingMillis > 0) && body.jump;
        ;
        if (takingOff) {
            body.remainingMillis = 0;
            body.vy = -body.jumpSpeed;
            if (body.evaluator) {
                body.flightTime = 0;
                body.flightSpeed = body.jumpSpeed;
                body.flightSustain = body.sustainDuration;
            }
            body.sustainLeft = body.sustainDuration;
            body.canJump = false;
        }
        body.jump = false;
        if (!body.dashing && body.move != 0) {
            body.facing = (body.move < 0 ? -1 : 1);
        }
        if (body.dashHeld && body.dashReady && body.maxDuration > 0) {
            body.dashReady = false;
            body.dashing = true;
            body.dashTime = 0;
            body.vx = body.facing * body.dashInitial;
            body.vy = 0;
            body.remainderY = 0;
        }
        if (body.dashing && (body.requestDive || body.dashTime >= body.maxDuration || (!body.dashHeld && body.dashTime >= body.minDuration))) {
            body.dashing = false;
        }
        if (!body.dashHeld && body.grounded && !body.dashing) {
            body.dashReady = true;
        }
        body.dashHeld = false;
        if (body.dashing) {
            body.dashTime += seconds;
            body.vx = body.facing * Math.min(body.dashMax, Math.abs(body.vx) + body.dashAcceleration * seconds);
        }
        else if (body.move != 0) {
            body.vx = Math.max(-limit, Math.min(limit, body.vx + Math.signum(jr$fround(body.move)) * acceleration * seconds));
        }
        else {
            body.vx = Math.signum(body.vx) * Math.max(0, Math.abs(body.vx) - deceleration * seconds);
        }
        body.move = 0;
        if (body.requestDive && body.diveLimit > 0) {
            body.diving = true;
            body.remainingMillis = 0;
            body.canJump = false;
            body.vy = body.diveSpeed;
            body.remainderY = 0;
        }
        body.requestDive = false;
        if (!body.jumpHeld && body.evaluator) {
            body.flightSustain = Math.min(body.flightTime, body.flightSustain);
        }
        if (!body.jumpHeld || body.vy >= 0 || body.dashing || body.diving) {
            body.sustainLeft = 0;
        }
        body.jumpHeld = false;
        let sustained = Math.min(seconds, body.sustainLeft);
        ;
        body.sustainLeft -= sustained;
        body.remainderX += body.vx * seconds;
        if (body.evaluator && body.flightSpeed > 0 && !body.diving && !body.dashing && !body.climbing) {
            let before = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            ;
            body.flightTime += seconds;
            let after = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            ;
            body.vy = (after - before) / seconds;
            body.remainderY += after - before;
        }
        else {
            body.flightSpeed = 0;
            body.vy = (body.diving ? Math.min(body.diveLimit, body.vy + body.diveGravity * seconds) : Math.min(body.maxFall, body.vy + ((body.dashing ? body.dashGravity : body.gravity)) * (seconds - sustained)));
            if (body.climbing) {
                body.vy = body.climb * limit;
            }
            body.remainderY += body.vy * seconds;
        }
        body.climb = 0;
        let dx = jr$d2i(body.remainderX);
        ;
        let dy = jr$d2i(body.remainderY);
        ;
        body.remainderX -= dx;
        body.remainderY -= dy;
        let x = layer.getXP() + dx | 0;
        ;
        let y = layer.getYP() + dy | 0;
        ;
        let height = layer.getY2() - layer.getYP() | 0;
        ;
        let wasGrounded = body.grounded;
        ;
        body.grounded = false;
        for (const platforms of this.surfaces) {
            let fixed = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT);
            ;
            for (let i = 0; i < platforms.size(); i++) {
                let platform = platforms.get(i);
                ;
                if (platform == layer || platform.isDestroyed()) {
                    continue;
                }
                let field = platform.field != GDMarchingField.EMPTY;
                ;
                let grid = platform.grid != GDMutableGrid.EMPTY;
                ;
                let rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed));
                ;
                let whole = rectangles.length == 0;
                ;
                if ((field || grid) && whole) {
                    continue;
                }
                for (let r = 0; r < Math.max(4, rectangles.length); r = r + 4 | 0) {
                    let left = ((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r])) | 0;
                    ;
                    let right = (whole ? platform.getX2() : (left + rectangles[r + 2] | 0));
                    ;
                    if (x >= right || (layer.getX2() + dx | 0) <= left) {
                        continue;
                    }
                    let top = ((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[r + 1])) | 0;
                    ;
                    let bottom = (whole ? platform.getY2() : (top + rectangles[r + 3] | 0));
                    ;
                    let footAtTop = body.initialStep && body.footOrigin && layer.getYP() == top;
                    ;
                    let startsOnFloor = (body.initialStep || grid) && !this.body(platform).jumpThrough && (footAtTop || (layer.getYP() + (height / 2 | 0) | 0) <= top) && layer.getY2() > top;
                    ;
                    if (body.vy >= 0 && (layer.getY2() <= top || startsOnFloor) && (y + height | 0) >= top) {
                        y = top - height | 0;
                        body.flightSpeed = 0;
                        body.grounded = true;
                        body.diving = false;
                        body.canJump = true;
                        body.vy = 0;
                        body.remainderY = 0;
                    }
                    else if (!this.body(platform).jumpThrough && body.vy < 0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body.flightSpeed = 0;
                        body.vy = 0;
                        body.remainderY = 0;
                    }
                }
            }
        }
        if (body.grounded) {
            body.remainingMillis = 0;
        }
        else if (wasGrounded && !takingOff && body.graceMillis >= 0) {
            body.canJump = false;
            body.remainingMillis = body.graceMillis;
        }
        body.initialStep = false;
        layer.setPosition(x, y, layer.getZP());
        layer.updateGDObject(elapsed);
    }
}
//inner= member=true isStatic=static
GDPlatformMotion.Body = class Body extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.controls = [];
        this.vx = 0.0;
        this.vy = 0.0;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.grounded = false;
        this.footOrigin = false;
        this.graceMillis = -1;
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
        this.gravity = 1000;
        this.maxFall = 700;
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
        this.speedLimit = -1;
        this.maxSpeed = 0.0;
        this.ignoreControls = false;
        this.jumpThrough = false;
        this.climbing = false;
        this.grabLadder = false;
        this.climb = 0;
    }
};
GDPlatformMotion.WHOLE_OBJECT = [];
