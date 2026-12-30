// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMutableGrid;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
@:allow(org.allbinary.game.canvas) class GDPlatformMotion {
    private final bodies : WeakHashMap<GDGameLayer, GDPlatformMotion_Body> = new WeakHashMap();
    private static final WHOLE_OBJECT : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private final bounds : IdentityHashMap<BasicArrayList, haxe.ds.Vector<Int>> = new IdentityHashMap();
    private final surfaces : ArrayList<BasicArrayList> = new ArrayList();
    private final ladders : ArrayList<BasicArrayList> = new ArrayList();
    private function body(layer : GDGameLayer) : GDPlatformMotion_Body {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new GDPlatformMotion_Body());
        }
        return this.bodies.get(layer);
    }

    public function reset() : Void {
        this.surfaces.clear();
        this.ladders.clear();
        this.bodies.clear();
        this.bounds.clear();
    }

    public function beginFrame() : Void {
        this.surfaces.clear();
        this.ladders.clear();
    }

    public function addLadders(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.addLadders_BasicArrayList(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.addLadders_BasicArrayList_intArray(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: addLadders");
    }

    public function addLadders_BasicArrayList(platforms : BasicArrayList) : Void {
        this.ladders.add(platforms);
    }

    public function addLadders_BasicArrayList_intArray(platforms : BasicArrayList, rectangles : haxe.ds.Vector<Int>) : Void {
        this.addLadders(platforms);
        this.bounds.put(platforms, rectangles);
    }

    // throws Exception
    public function addJumpThroughTiles(platforms : BasicArrayList, rectangles : haxe.ds.Vector<Int>) : Void {
        this.addSurfaces(platforms, rectangles);
        for (i in 0...platforms.size()) {
            this.jumpThrough((cast platforms.get(i) : GDGameLayer), true);
        }
    }

    public function onLadder(layer : GDGameLayer) : Bool {
        return this.body(layer).climbing;
    }

    // throws Exception
    private function nearLadder(layer : GDGameLayer) : Bool {
        final mid : Int = jre.lang.JavaNumber.toInt(layer.getXP() + jre.lang.JavaNumber.divide(layer.gdObject.width, 2));
        for (jforeachN68227 in jre.lang.JavaIterable.of(this.ladders)) {
            var list : BasicArrayList = jforeachN68227;
            for (i in 0...list.size()) {
                final ladder : GDGameLayer = (cast list.get(i) : GDGameLayer);
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds.containsKey(list)) {
                    final rectangles : haxe.ds.Vector<Int> = this.bounds.get(list);
                    {
                        var r : Int = 0;
                        while (r < rectangles.length) {
                        final left : Int = ladder.getXP() + rectangles[r];
                        final top : Int = ladder.getYP() + rectangles[r + 1];
                        if (mid >= left && mid < left + rectangles[r + 2] && layer.getY2() > top && layer.getYP() < top + rectangles[r + 3]) {
                            return true;
                        }
                            r += 4;
                        }
                    }
                    continue;
                }
                if (mid >= ladder.getXP() && mid < ladder.getX2() && layer.getY2() > ladder.getYP() && layer.getYP() < ladder.getY2()) {
                    return true;
                }
            }
        }
        return false;
    }

    public function addSurfaces(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.addSurfaces_BasicArrayList(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.addSurfaces_BasicArrayList_intArray(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: addSurfaces");
    }

    public function addSurfaces_BasicArrayList(platforms : BasicArrayList) : Void {
        this.surfaces.add(platforms);
    }

    public function contains(target : GDGameLayer, x : Int, y : Int) : Bool {
        for (jforeachN69336 in jre.lang.JavaIterable.of(this.bounds.keySet())) {
            var list : BasicArrayList = jforeachN69336;
            if (!list.contains(target)) {
                continue;
            }
            final rectangles : haxe.ds.Vector<Int> = this.bounds.get(list);
            {
                var r : Int = 0;
                while (r < rectangles.length) {
                final left : Int = target.getXP() + rectangles[r];
                final top : Int = target.getYP() + rectangles[r + 1];
                if (x >= left && x < left + rectangles[r + 2] && y >= top && y < top + rectangles[r + 3]) {
                    return true;
                }
                    r += 4;
                }
            }
            return false;
        }
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }

    public function addSurfaces_BasicArrayList_intArray(platforms : BasicArrayList, rectangles : haxe.ds.Vector<Int>) : Void {
        this.addSurfaces(platforms);
        this.bounds.put(platforms, rectangles);
    }

    public function falling(layer : GDGameLayer) : Bool {
        return this.body(layer).vy > 0;
    }

    public function grounded(layer : GDGameLayer) : Bool {
        return this.body(layer).grounded;
    }

    public function markFootOrigin(layer : GDGameLayer) : Void {
        this.body(layer).footOrigin = true;
    }

    public function canJump(layer : GDGameLayer) : Bool {
        final body : GDPlatformMotion_Body = this.body(layer);
        return !body.paused && (body.canJump || body.remainingMillis > 0);
    }

    public function allowJump(layer : GDGameLayer) : Void {
        this.body(layer).canJump = true;
    }

    public function jumpSpeed(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.jumpSpeed_GDGameLayer(args[0]);
        }
        if (args.length == 2) {
            this.jumpSpeed_GDGameLayer_double(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: jumpSpeed");
    }

    public function jumpSpeed_GDGameLayer(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.body(layer).jumpSpeed);
    }

    // throws Exception
    public function configureEvaluator(characters : BasicArrayList, gravity : Float, maxFall : Float, maxSpeed : Float, sustain : Float, height : Float) : Void {
        for (index in 0...characters.size()) {
            final layer : GDGameLayer = (cast characters.get(index) : GDGameLayer);
            final body : GDPlatformMotion_Body = this.body(layer);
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

    public function gravity(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.gravity_GDGameLayer(args[0]);
        }
        if (args.length == 2) {
            this.gravity_GDGameLayer_double(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: gravity");
    }

    public function gravity_GDGameLayer(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.body(layer).gravity);
    }

    public function maxFall(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.maxFall_GDGameLayer(args[0]);
        }
        if (args.length == 2) {
            this.maxFall_GDGameLayer_double(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: maxFall");
    }

    public function maxFall_GDGameLayer(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.body(layer).maxFall);
    }

    public function sustain(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.sustain_GDGameLayer(args[0]);
        }
        if (args.length == 2) {
            this.sustain_GDGameLayer_double(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: sustain");
    }

    public function sustain_GDGameLayer(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.body(layer).sustainDuration);
    }

    public function gravity_GDGameLayer_double(layer : GDGameLayer, value : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        body.gravity = jre.lang.JavaMath.dmax(0, value);
        body.customGravity = true;
    }

    public function maxFall_GDGameLayer_double(layer : GDGameLayer, value : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        body.maxFall = jre.lang.JavaMath.dmax(0, value);
        body.customMaxFall = true;
    }

    public function sustain_GDGameLayer_double(layer : GDGameLayer, value : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        body.sustainDuration = jre.lang.JavaMath.dmax(0, value);
        body.customSustain = true;
    }

    public function jumpHeight(layer : GDGameLayer, height : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall));
    }

    public function drawJump(layer : GDGameLayer, painter : GDPrimitiveDrawing) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        final frequency : Int = 30;
        final samples : Int = 3 * frequency;
        final x : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...samples) 0]);
        final held : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...samples) 0]);
        final released : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...samples) 0]);
        final speed : Float = this.maximumSpeed(layer);
        for (index in 0...samples) {
            final time : Float = index / frequency;
            x[index] = (jre.lang.JavaMath.roundD(speed * time)).low;
            held[index] = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)));
            released[index] = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall)));
        }
        painter.drawBand(x, held, released);
    }

    public function evaluateJump(layer : GDGameLayer, property : String, value : Float, sustain : Float) : Float {
        final body : GDPlatformMotion_Body = this.body(layer);
        final speed : Float = jre.lang.JavaNumber.toFloat(body.jumpSpeed);
        if ((property == "JumpY")) {
            return jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall));
        }
        if ((property == "JumpPeakTime") || (property == "JumpPeakY")) {
            final peak : Float = jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall));
            return ((property == "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall));
        }
        return jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.crossingTime(value, (property == "JumpDownTime"), sustain, speed, body.gravity, body.maxFall));
    }

    public function jumpSpeed_GDGameLayer_double(layer : GDGameLayer, value : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        body.jumpSpeed = jre.lang.JavaMath.dmax(0, value);
        body.customJumpSpeed = true;
    }

    public function coyoteTime(layer : GDGameLayer, seconds : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (body.initialStep) {
            body.canJump = false;
        }
        body.graceMillis = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), jre.lang.JavaMath.roundD(seconds * 1000.0));
    }

    public function canCoyoteJump(layer : GDGameLayer) : Bool {
        return this.body(layer).remainingMillis > 0;
    }

    public function jumping(layer : GDGameLayer) : Bool {
        return !this.onLadder(layer) && this.body(layer).vy < 0;
    }

    public function hasBodies() : Bool {
        return !this.bodies.isEmpty();
    }

    public function usesLayerBounds(layer : GDGameLayer) : Bool {
        return this.bodies.containsKey(layer) && this.body(layer).maxSpeed > 0;
    }

    public function horizontalSpeed(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.body(layer).vx);
    }

    public function moving(layer : GDGameLayer) : Bool {
        final body : GDPlatformMotion_Body = this.body(layer);
        return body.vx != 0 || body.vy != 0 || body.move != 0;
    }

    public function movingEvenALittle(layer : GDGameLayer) : Bool {
        final body : GDPlatformMotion_Body = this.body(layer);
        return body.vx != 0 || body.vy != 0;
    }

    public function setMaximumSpeed(layer : GDGameLayer, value : Float) : Void {
        this.body(layer).speedLimit = jre.lang.JavaMath.dmax(0, value);
    }

    public function maximumSpeed(layer : GDGameLayer) : Float {
        final body : GDPlatformMotion_Body = this.body(layer);
        return (body.speedLimit >= 0 ? body.speedLimit : body.maxSpeed);
    }

    public function ignoreControls(layer : GDGameLayer, ignore : Bool) : Void {
        this.body(layer).ignoreControls = ignore;
    }

    public function jumpThrough(layer : GDGameLayer, jumpThrough : Bool) : Void {
        this.body(layer).jumpThrough = jumpThrough;
    }

    public function active(layer : GDGameLayer, active : Bool) : Void {
        this.body(layer).paused = !active;
    }

    public function configureDive(layer : GDGameLayer, speed : Float, gravity : Float, limit : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        body.diveSpeed = speed;
        body.diveGravity = gravity;
        body.diveLimit = limit;
    }

    public function configureDash(layer : GDGameLayer, initial : Float, acceleration : Float, maximum : Float, gravity : Float, minimumTime : Float, maximumTime : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        body.dashInitial = initial;
        body.dashAcceleration = acceleration;
        body.dashMax = maximum;
        body.dashGravity = gravity;
        body.minDuration = minimumTime;
        body.maxDuration = maximumTime;
    }

    public function dash(layer : GDGameLayer) : Void {
        this.body(layer).dashHeld = true;
    }

    public function dive(layer : GDGameLayer) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (!body.paused && !body.grounded && !body.diving && body.vy != 0) {
            body.requestDive = true;
        }
    }

    public function setJumpSustain(layer : GDGameLayer, seconds : Float) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (!body.customSustain) {
            body.sustainDuration = jre.lang.JavaMath.dmax(0, seconds);
        }
    }

    public function mapControls(layer : GDGameLayer, up : String, left : String, down : String, right : String, jump : String) : Void {
        this.body(layer).controls = haxe.ds.Vector.fromArrayCopy(([up, left, down, right, jump] : Array<String>));
    }

    public function remappedControls(layer : GDGameLayer, state : GDInstructionState, defaults : Bool) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (body.controls.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            return;
        }
        if (body.ignoreControls || body.paused) {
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

    public function defaultControls(layer : GDGameLayer, state : GDInstructionState) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (body.ignoreControls || body.paused) {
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

    public function touchControls(layer : GDGameLayer, state : GDInstructionState, mapper : String, sticks : BasicArrayList, buttons : BasicArrayList) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (body.paused || !state.enabled(layer, mapper)) {
            body.touchJumpHeld = false;
            return;
        }
        for (i in 0...sticks.size()) {
            final stick : GDGameLayer = (cast sticks.get(i) : GDGameLayer);
            if (state.joystick(stick, false) <= 0.2) {
                continue;
            }
            final direction : Float = jre.lang.JavaNumber.toFloat(state.joystick(stick, true));
            final angle : Float = jre.lang.JavaMath.dabs(direction);
            if (angle < 67.5) {
                this.control(layer, "Right");
            }
            if (angle > 112.5) {
                this.control(layer, "Left");
            }
            if (!this.ladders.isEmpty() && angle > 22.5 && angle < 157.5) {
                this.control(layer, (direction < 0.0 ? "Up" : "Down"));
            }
            break;
        }
        final pressed : Bool = state.pressingAny(buttons);
        if (pressed && !body.touchJumpHeld) {
            this.control(layer, "Jump");
        }
        body.touchJumpHeld = pressed;
        jre.lang.JavaField.op(body.jumpHeld |= pressed);
    }

    public function control(layer : GDGameLayer, command : String) : Void {
        final body : GDPlatformMotion_Body = this.body(layer);
        if (("Jump".toLowerCase() == command.toLowerCase())) {
            body.jump = true;
            body.jumpHeld = true;
        }
        if (("Ladder".toLowerCase() == command.toLowerCase())) {
            body.grabLadder = true;
        }
        if (("Up".toLowerCase() == command.toLowerCase())) {
            body.climb = -1;
        }
        if (("Down".toLowerCase() == command.toLowerCase())) {
            body.climb = 1;
        }
        if (("Right".toLowerCase() == command.toLowerCase())) {
            jre.lang.JavaField.op(body.move++);
        }
        if (("Left".toLowerCase() == command.toLowerCase())) {
            jre.lang.JavaField.op(body.move--);
        }
    }

    // throws Exception
    public function step(layer : GDGameLayer, elapsed : haxe.Int64, gravity : Float, maxFall : Float, jump : Float, maxSpeed : Float, acceleration : Float, deceleration : Float) : Void {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        final body : GDPlatformMotion_Body = this.body(layer);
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
            return;
        }
        body.maxSpeed = maxSpeed;
        final limit : Float = this.maximumSpeed(layer);
        final seconds : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(elapsed, haxe.Int64.ofInt(100))) /1000.0;
        if (body.remainingMillis > 0) {
            body.remainingMillis = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), body.remainingMillis - elapsed);
        }
        final ladder : Bool = (!this.ladders.isEmpty() && (body.climbing || body.grabLadder || body.climb != 0)) && this.nearLadder(layer);
        body.climbing = ladder && (!body.jump || body.climb != 0);
        body.grabLadder = false;
        if (body.climbing) {
            body.jump = false;
            body.canJump = true;
            body.sustainLeft = 0;
        }
        final takingOff : Bool = (body.canJump || body.remainingMillis > 0) && body.jump;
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
            jre.lang.JavaField.op(body.dashTime += seconds);
            body.vx = cast (body.facing * jre.lang.JavaMath.min(body.dashMax, jre.lang.JavaMath.abs(body.vx) + jre.lang.JavaNumber.toFloat(body.dashAcceleration) *seconds));
        } else if (body.move != 0) {
            body.vx = jre.lang.JavaMath.max(-limit, jre.lang.JavaMath.min(limit, body.vx + jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.signum(body.move)
            ) *acceleration * seconds));
        } else {
            body.vx = cast (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.signum(body.vx)
            ) *jre.lang.JavaMath.dmax(0, cast (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(body.vx)) -deceleration * seconds)));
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
            body.flightSustain = jre.lang.JavaMath.min(body.flightTime, body.flightSustain);
        }
        if (!body.jumpHeld || body.vy >= 0 || body.dashing || body.diving) {
            body.sustainLeft = 0;
        }
        body.jumpHeld = false;
        final sustained : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(seconds, body.sustainLeft));
        jre.lang.JavaField.op(body.sustainLeft -= sustained);
        jre.lang.JavaField.op(body.remainderX += jre.lang.JavaNumber.toFloat(body.vx) *seconds);
        if (body.evaluator && body.flightSpeed > 0 && !body.diving && !body.dashing && !body.climbing) {
            final before : Float = jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall));
            jre.lang.JavaField.op(body.flightTime += seconds);
            final after : Float = jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall));
            body.vy = (after - before) / seconds;
            jre.lang.JavaField.op(body.remainderY += after - before);
        } else {
            body.flightSpeed = 0;
            body.vy = (body.diving ? jre.lang.JavaMath.min(body.diveLimit, body.vy + jre.lang.JavaNumber.toFloat(body.diveGravity) *seconds) : jre.lang.JavaMath.min(body.maxFall, body.vy + ((body.dashing ? body.dashGravity : body.gravity)) * (seconds - sustained)));
            if (body.climbing) {
                body.vy = jre.lang.JavaNumber.toFloat(body.climb) *limit;
            }
            jre.lang.JavaField.op(body.remainderY += jre.lang.JavaNumber.toFloat(body.vy) *seconds);
        }
        body.climb = 0;
        final dx : Int = jre.lang.JavaNumber.toInt(body.remainderX);
        final dy : Int = jre.lang.JavaNumber.toInt(body.remainderY);
        jre.lang.JavaField.op(body.remainderX -= dx);
        jre.lang.JavaField.op(body.remainderY -= dy);
        final x : Int = layer.getXP() + dx;
        var y : Int = layer.getYP() + dy;
        final height : Int = jre.lang.JavaNumber.toInt(layer.getY2() - layer.getYP());
        final wasGrounded : Bool = body.grounded;
        body.grounded = false;
        for (jforeachN85726 in jre.lang.JavaIterable.of(this.surfaces)) {
            var platforms : BasicArrayList = jforeachN85726;
            final fixed : haxe.ds.Vector<Int> = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT);
            for (i in 0...platforms.size()) {
                final platform : GDGameLayer = (cast platforms.get(i) : GDGameLayer);
                if (platform == layer || platform.isDestroyed()) {
                    continue;
                }
                final field : Bool = platform.field != GDMarchingField.EMPTY;
                final grid : Bool = platform.grid != GDMutableGrid.EMPTY;
                final rectangles : haxe.ds.Vector<Int> = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed));
                final whole : Bool = rectangles.length == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                {
                    var r : Int = 0;
                    while (r < jre.lang.JavaMath.imax(4, rectangles.length)) {
                        // continue skips the update below
                    final left : Int = ((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r]));
                    final right : Int = (whole ? platform.getX2() : left + rectangles[r + 2]);
                    if (x >= right || layer.getX2() + dx <= left) {
                        { r += 4; continue; }
                    }
                    final top : Int = ((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[r + 1]));
                    final bottom : Int = (whole ? platform.getY2() : top + rectangles[r + 3]);
                    final footAtTop : Bool = body.initialStep && body.footOrigin && layer.getYP() == top;
                    final startsOnFloor : Bool = (body.initialStep || grid) && !this.body(platform).jumpThrough && (footAtTop || layer.getYP() + Std.int(height / 2) <= top) && layer.getY2() > top;
                    if (body.vy >= 0 && (layer.getY2() <= top || startsOnFloor) && y + height >= top) {
                        y = top - height;
                        body.flightSpeed = 0;
                        body.grounded = true;
                        body.diving = false;
                        body.canJump = true;
                        body.vy = 0;
                        body.remainderY = 0;
                    } else if (!this.body(platform).jumpThrough && body.vy < 0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body.flightSpeed = 0;
                        body.vy = 0;
                        body.remainderY = 0;
                    }
                        r += 4;
                    }
                }
            }
        }
        if (body.grounded) {
            body.remainingMillis = 0;
        } else if (wasGrounded && !takingOff && body.graceMillis >= 0) {
            body.canJump = false;
            body.remainingMillis = body.graceMillis;
        }
        body.initialStep = false;
        layer.setPosition(x, y, layer.getZP());
        layer.updateGDObject(elapsed);
    }

    public function new() {
    }
}

