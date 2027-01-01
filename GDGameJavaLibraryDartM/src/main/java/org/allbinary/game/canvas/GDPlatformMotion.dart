// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMutableGrid.dart';
import 'package:allbinary/org/allbinary/game/layer/GDPrimitiveDrawing.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMarchingField.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPlatformerTrajectory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
class GDPlatformMotion {
    static final List<int> WHOLE_OBJECT = jTagJavaArray('INT', List<int>.filled(0, 0));
    late WeakHashMap bodies;
    dynamic bounds;
    late ArrayList surfaces;
    late ArrayList ladders;

    // Java field initializers run after the base constructor
    void initFieldsGDPlatformMotion() {
    this.bodies = WeakHashMap();
    this.bounds = IdentityHashMap();
    this.surfaces = ArrayList();
    this.ladders = ArrayList();
    }

    GDPlatformMotion() {
        this.initFieldsGDPlatformMotion();
    }
    

    Body body(dynamic layer) {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, Body());
        }
        return this.bodies.get(layer);
    }
    

    void reset() {
        this.surfaces.clear();
        this.ladders.clear();
        this.bodies.clear();
        this.bounds.clear();
    }
    

    void beginFrame() {
        this.surfaces.clear();
        this.ladders.clear();
    }
    

    void addLadders([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<BasicArrayList>(p0)) {
            this.addLadders$1(p0);
            return;
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<BasicArrayList>(p0) && (p1 == null || jIsList(p1))) {
            this.addLadders$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'addLadders');
    }

    void addLadders$1(BasicArrayList platforms) {
        this.ladders.add(platforms);
    }
    

    void addLadders$2(BasicArrayList platforms, List<int> rectangles) {
        this.addLadders(platforms);
        this.bounds.put(platforms, rectangles);
    }
    

    void addJumpThroughTiles(BasicArrayList platforms, List<int> rectangles) {
        this.addSurfaces(platforms, rectangles);
        for (int i = 0; i < platforms.size(); i++) {
            this.jumpThrough(jJavaCast<GDGameLayer>(platforms.get(i)), true);
        }
    }
    

    bool onLadder(GDGameLayer layer) {
        return this.body(layer).climbing;
    }
    

    bool nearLadder(GDGameLayer layer) {
        final int mid = jint(layer.getXP() + (layer.gdObject.width ~/ 2 as int));
        for (BasicArrayList list in jiterate<BasicArrayList>(this.ladders)) {
            for (int i = 0; i < list.size(); i++) {
                final GDGameLayer ladder = jJavaCast<GDGameLayer>(list.get(i));
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds.containsKey(list)) {
                    final List<int> rectangles = this.bounds.get(list);
                    for (int r = 0; r < rectangles.length; r = jint(r + 4)) {
                        final int left = jint(ladder.getXP() + (rectangles[r] as int));
                        final int top = jint(ladder.getYP() + (rectangles[r + 1] as int));
                        if (mid >= left && mid < jint(left + (rectangles[r + 2] as int)) && layer.getY2() > top && layer.getYP() < jint(top + (rectangles[r + 3] as int))) {
                            return true;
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
    

    void addSurfaces([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<BasicArrayList>(p0)) {
            this.addSurfaces$1(p0);
            return;
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<BasicArrayList>(p0) && (p1 == null || jIsList(p1))) {
            this.addSurfaces$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'addSurfaces');
    }

    void addSurfaces$1(BasicArrayList platforms) {
        this.surfaces.add(platforms);
    }
    

    bool contains(GDGameLayer target, int x, int y) {
        for (BasicArrayList list in jiterate<BasicArrayList>(this.bounds.keySet())) {
            if (!list.contains(target)) {
                continue;
            }
            final List<int> rectangles = this.bounds.get(list);
            for (int r = 0; r < rectangles.length; r = jint(r + 4)) {
                final int left = jint(target.getXP() + (rectangles[r] as int));
                final int top = jint(target.getYP() + (rectangles[r + 1] as int));
                if (x >= left && x < jint(left + (rectangles[r + 2] as int)) && y >= top && y < jint(top + (rectangles[r + 3] as int))) {
                    return true;
                }
            }
            return false;
        }
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }
    

    void addSurfaces$2(BasicArrayList platforms, List<int> rectangles) {
        this.addSurfaces(platforms);
        this.bounds.put(platforms, rectangles);
    }
    

    bool falling(GDGameLayer layer) {
        return this.body(layer).vy > 0.0;
    }
    

    bool grounded(GDGameLayer layer) {
        return this.body(layer).grounded;
    }
    

    void markFootOrigin(GDGameLayer layer) {
        this.body(layer).footOrigin = true;
    }
    

    bool canJump(GDGameLayer layer) {
        final Body body = this.body(layer);
        return !body.paused && (body.canJump || body.remainingMillis > 0);
    }
    

    void allowJump(dynamic layer) {
        this.body(layer).canJump = true;
    }
    

    dynamic jumpSpeed([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            return this.jumpSpeed$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double) {
            return this.jumpSpeed$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'jumpSpeed');
    }

    double jumpSpeed$1(dynamic layer) {
        return this.body(layer).jumpSpeed;
    }
    

    void configureEvaluator(BasicArrayList characters, double gravity, double maxFall, double maxSpeed, double sustain, double height) {
        for (int index = 0; index < characters.size(); index++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(characters.get(index));
            final Body body = this.body(layer);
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
    

    dynamic gravity([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            return this.gravity$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double) {
            return this.gravity$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'gravity');
    }

    double gravity$1(dynamic layer) {
        return this.body(layer).gravity;
    }
    

    dynamic maxFall([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            return this.maxFall$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double) {
            return this.maxFall$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'maxFall');
    }

    double maxFall$1(dynamic layer) {
        return this.body(layer).maxFall;
    }
    

    dynamic sustain([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            return this.sustain$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double) {
            return this.sustain$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'sustain');
    }

    double sustain$1(dynamic layer) {
        return this.body(layer).sustainDuration;
    }
    

    void gravity$2(dynamic layer, double value) {
        final Body body = this.body(layer);
        body.gravity = JMath.maxDouble(0.0, value);
        body.customGravity = true;
    }
    

    void maxFall$2(dynamic layer, double value) {
        final Body body = this.body(layer);
        body.maxFall = JMath.maxDouble(0.0, value);
        body.customMaxFall = true;
    }
    

    void sustain$2(dynamic layer, double value) {
        final Body body = this.body(layer);
        body.sustainDuration = JMath.maxDouble(0.0, value);
        body.customSustain = true;
    }
    

    void jumpHeight(dynamic layer, double height) {
        final Body body = this.body(layer);
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall));
    }
    

    void drawJump(dynamic layer, GDPrimitiveDrawing painter) {
        final Body body = this.body(layer);
        final int frequency = 30;
        final int samples = 3 * frequency;
        final List<int> x = jTagJavaArray('INT', List<int>.filled(samples, 0));
        final List<int> held = jTagJavaArray('INT', List<int>.filled(samples, 0));
        final List<int> released = jTagJavaArray('INT', List<int>.filled(samples, 0));
        final double speed = this.maximumSpeed(layer);
        for (int index = 0; index < samples; index++) {
            final double time = (index).toDouble() / (frequency).toDouble();
            x[index] = jint(JMath.round(speed * time));
            held[index] = jint(JMath.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)));
            released[index] = jint(JMath.round(GDPlatformerTrajectory.jumpY(time, 0.0, body.jumpSpeed, body.gravity, body.maxFall)));
        }
        painter.drawBand(x, held, released);
    }
    

    double evaluateJump(GDGameLayer layer, String property, double value, double sustain) {
        final Body body = this.body(layer);
        final double speed = body.jumpSpeed;
        if ((property == "JumpY")) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall);
        }
        if ((property == "JumpPeakTime") || (property == "JumpPeakY")) {
            final double peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall);
            return ((property == "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall));
        }
        return GDPlatformerTrajectory.crossingTime(value, (property == "JumpDownTime"), sustain, speed, body.gravity, body.maxFall);
    }
    

    void jumpSpeed$2(dynamic layer, double value) {
        final Body body = this.body(layer);
        body.jumpSpeed = JMath.maxDouble(0.0, value);
        body.customJumpSpeed = true;
    }
    

    void coyoteTime(GDGameLayer layer, double seconds) {
        final Body body = this.body(layer);
        if (body.initialStep) {
            body.canJump = false;
        }
        body.graceMillis = JMath.maxInt(0, JMath.round(seconds * 1000.0));
    }
    

    bool canCoyoteJump(GDGameLayer layer) {
        return this.body(layer).remainingMillis > 0;
    }
    

    bool jumping(GDGameLayer layer) {
        return !this.onLadder(layer) && this.body(layer).vy < 0.0;
    }
    

    bool hasBodies() {
        return !this.bodies.isEmpty();
    }
    

    bool usesLayerBounds(GDGameLayer layer) {
        return this.bodies.containsKey(layer) && this.body(layer).maxSpeed > 0.0;
    }
    

    double horizontalSpeed(GDGameLayer layer) {
        return this.body(layer).vx;
    }
    

    bool moving(dynamic layer) {
        final Body body = this.body(layer);
        return body.vx != 0.0 || body.vy != 0.0 || body.move != 0;
    }
    

    bool movingEvenALittle(GDGameLayer layer) {
        final Body body = this.body(layer);
        return body.vx != 0.0 || body.vy != 0.0;
    }
    

    void setMaximumSpeed(dynamic layer, double value) {
        this.body(layer).speedLimit = JMath.maxDouble(0.0, value);
    }
    

    double maximumSpeed(dynamic layer) {
        final Body body = this.body(layer);
        return (body.speedLimit >= 0.0 ? body.speedLimit : body.maxSpeed);
    }
    

    void ignoreControls(GDGameLayer layer, bool ignore) {
        this.body(layer).ignoreControls = ignore;
    }
    

    void jumpThrough(GDGameLayer layer, bool jumpThrough) {
        this.body(layer).jumpThrough = jumpThrough;
    }
    

    void active(dynamic layer, bool active) {
        this.body(layer).paused = !active;
    }
    

    void configureDive(GDGameLayer layer, double speed, double gravity, double limit) {
        final Body body = this.body(layer);
        body.diveSpeed = speed;
        body.diveGravity = gravity;
        body.diveLimit = limit;
    }
    

    void configureDash(GDGameLayer layer, double initial, double acceleration, double maximum, double gravity, double minimumTime, double maximumTime) {
        final Body body = this.body(layer);
        body.dashInitial = initial;
        body.dashAcceleration = acceleration;
        body.dashMax = maximum;
        body.dashGravity = gravity;
        body.minDuration = minimumTime;
        body.maxDuration = maximumTime;
    }
    

    void dash(dynamic layer) {
        this.body(layer).dashHeld = true;
    }
    

    void dive(dynamic layer) {
        final Body body = this.body(layer);
        if (!body.paused && !body.grounded && !body.diving && body.vy != 0.0) {
            body.requestDive = true;
        }
    }
    

    void setJumpSustain(GDGameLayer layer, double seconds) {
        final Body body = this.body(layer);
        if (!body.customSustain) {
            body.sustainDuration = JMath.maxDouble(0.0, seconds);
        }
    }
    

    void mapControls(dynamic layer, String up, String left, String down, String right, String jump) {
        this.body(layer).controls = <String?>[up, left, down, right, jump];
    }
    

    void remappedControls(GDGameLayer layer, GDInstructionState state, bool defaults) {
        final Body body = this.body(layer);
        if (body.controls.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            return;
        }
        if (body.ignoreControls || body.paused) {
            return;
        }
        if (state.held((body.controls[0] as dynamic))) {
            this.control(layer, "Up");
        }
        if (state.held((body.controls[1] as dynamic))) {
            this.control(layer, "Left");
        }
        if (state.held((body.controls[2] as dynamic))) {
            this.control(layer, "Down");
        }
        if (state.held((body.controls[3] as dynamic))) {
            this.control(layer, "Right");
        }
        body.jumpHeld = state.held((body.controls[4] as dynamic));
        if (state.justPressed((body.controls[4] as dynamic))) {
            this.control(layer, "Jump");
        }
    }
    

    void defaultControls(GDGameLayer layer, GDInstructionState state) {
        final Body body = this.body(layer);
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
    

    void touchControls(GDGameLayer layer, GDInstructionState state, String mapper, BasicArrayList sticks, BasicArrayList buttons) {
        final Body body = this.body(layer);
        if (body.paused || !state.enabled(layer, mapper)) {
            body.touchJumpHeld = false;
            return;
        }
        for (int i = 0; i < sticks.size(); i++) {
            final GDGameLayer stick = jJavaCast<GDGameLayer>(sticks.get(i));
            if (state.joystick(stick, false) <= 0.2) {
                continue;
            }
            final double direction = state.joystick(stick, true);
            final double angle = (direction).abs();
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
        final bool pressed = state.pressingAny(buttons);
        if (pressed && !body.touchJumpHeld) {
            this.control(layer, "Jump");
        }
        body.touchJumpHeld = pressed;
        body.jumpHeld |= pressed;
    }
    

    void control(dynamic layer, dynamic command) {
        final Body body = this.body(layer);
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
            body.move = jint(body.move + 1);
        }
        if (("Left".toLowerCase() == command.toLowerCase())) {
            body.move = jint(body.move - 1);
        }
    }
    

    void step(GDGameLayer layer, int elapsed, double gravity, double maxFall, double jump, double maxSpeed, double acceleration, double deceleration) {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        final Body body = this.body(layer);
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
        final double limit = this.maximumSpeed(layer);
        final double seconds = ((elapsed < 100 ? elapsed : 100)).toDouble() / 1000.0;
        if (body.remainingMillis > 0) {
            body.remainingMillis = JMath.maxInt(0, body.remainingMillis - elapsed);
        }
        final bool ladder = (!this.ladders.isEmpty() && (body.climbing || body.grabLadder || body.climb != 0)) && this.nearLadder(layer);
        body.climbing = ladder && (!body.jump || body.climb != 0);
        body.grabLadder = false;
        if (body.climbing) {
            body.jump = false;
            body.canJump = true;
            body.sustainLeft = 0.0;
        }
        final bool takingOff = (body.canJump || body.remainingMillis > 0) && body.jump;
        if (takingOff) {
            body.remainingMillis = 0;
            body.vy = -body.jumpSpeed;
            if (body.evaluator) {
                body.flightTime = 0.0;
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
        if (body.dashHeld && body.dashReady && body.maxDuration > 0.0) {
            body.dashReady = false;
            body.dashing = true;
            body.dashTime = 0.0;
            body.vx = (body.facing).toDouble() * body.dashInitial;
            body.vy = 0.0;
            body.remainderY = 0.0;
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
            body.vx = (body.facing).toDouble() * JMath.minDouble(body.dashMax, (body.vx).abs() + body.dashAcceleration * seconds);
        } else if (body.move != 0) {
            body.vx = JMath.maxDouble(-limit, JMath.minDouble(limit, body.vx + JMath.signum(jfloat((body.move).toDouble())) * acceleration * seconds));
        } else {
            body.vx = JMath.signum(body.vx) * JMath.maxDouble(0.0, (body.vx).abs() - deceleration * seconds);
        }
        body.move = 0;
        if (body.requestDive && body.diveLimit > 0.0) {
            body.diving = true;
            body.remainingMillis = 0;
            body.canJump = false;
            body.vy = body.diveSpeed;
            body.remainderY = 0.0;
        }
        body.requestDive = false;
        if (!body.jumpHeld && body.evaluator) {
            body.flightSustain = JMath.minDouble(body.flightTime, body.flightSustain);
        }
        if (!body.jumpHeld || body.vy >= 0.0 || body.dashing || body.diving) {
            body.sustainLeft = 0.0;
        }
        body.jumpHeld = false;
        final double sustained = JMath.minDouble(seconds, body.sustainLeft);
        body.sustainLeft -= sustained;
        body.remainderX += body.vx * seconds;
        if (body.evaluator && body.flightSpeed > 0.0 && !body.diving && !body.dashing && !body.climbing) {
            final double before = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.flightTime += seconds;
            final double after = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.vy = (after - before) / seconds;
            body.remainderY += after - before;
        } else {
            body.flightSpeed = 0.0;
            body.vy = (body.diving ? JMath.minDouble(body.diveLimit, body.vy + body.diveGravity * seconds) : JMath.minDouble(body.maxFall, body.vy + ((body.dashing ? body.dashGravity : body.gravity)) * (seconds - sustained)));
            if (body.climbing) {
                body.vy = (body.climb).toDouble() * limit;
            }
            body.remainderY += body.vy * seconds;
        }
        body.climb = 0;
        final int dx = JMath.toInt32(body.remainderX);
        final int dy = JMath.toInt32(body.remainderY);
        body.remainderX -= (dx).toDouble();
        body.remainderY -= (dy).toDouble();
        final int x = jint(layer.getXP() + dx);
        int y = jint(layer.getYP() + dy);
        final int height = jint(layer.getY2() - (layer.getYP() as int));
        final bool wasGrounded = body.grounded;
        body.grounded = false;
        for (BasicArrayList platforms in jiterate<BasicArrayList>(this.surfaces)) {
            final List<int> fixed = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT);
            for (int i = 0; i < platforms.size(); i++) {
                final GDGameLayer platform = jJavaCast<GDGameLayer>(platforms.get(i));
                if (identical(platform, layer) || platform.isDestroyed()) {
                    continue;
                }
                final bool field = !identical(platform.field, GDMarchingField.EMPTY);
                final bool grid = !identical(platform.grid, GDMutableGrid.EMPTY);
                final List<int> rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed));
                final bool whole = rectangles.length == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                for (int r = 0; r < JMath.maxInt(4, rectangles.length); r = jint(r + 4)) {
                    final int left = jint(((field ? 0 : platform.getXP())) + (((whole ? 0 : rectangles[r])) as int));
                    final int right = (whole ? platform.getX2() : jint(left + (rectangles[r + 2] as int)));
                    if (x >= right || jint(layer.getX2() + dx) <= left) {
                        continue;
                    }
                    final int top = jint(((field ? 0 : platform.getYP())) + (((whole ? 0 : rectangles[r + 1])) as int));
                    final int bottom = (whole ? platform.getY2() : jint(top + (rectangles[r + 3] as int)));
                    final bool footAtTop = body.initialStep && body.footOrigin && layer.getYP() == top;
                    final bool startsOnFloor = (body.initialStep || grid) && !this.body(platform).jumpThrough && (footAtTop || jint(layer.getYP() + height ~/ 2) <= top) && layer.getY2() > top;
                    if (body.vy >= 0.0 && (layer.getY2() <= top || startsOnFloor) && jint(y + height) >= top) {
                        y = jint(top - height);
                        body.flightSpeed = 0.0;
                        body.grounded = true;
                        body.diving = false;
                        body.canJump = true;
                        body.vy = 0.0;
                        body.remainderY = 0.0;
                    } else if (!this.body(platform).jumpThrough && body.vy < 0.0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body.flightSpeed = 0.0;
                        body.vy = 0.0;
                        body.remainderY = 0.0;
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
}

class Body {
    dynamic controls;
    double vx = 0.0;
    double vy = 0.0;
    double remainderX = 0.0;
    double remainderY = 0.0;
    bool grounded = false;
    bool footOrigin = false;
    int graceMillis = 0;
    int remainingMillis = 0;
    bool initialStep = false;
    bool paused = false;
    bool canJump = false;
    bool jump = false;
    bool jumpHeld = false;
    bool touchJumpHeld = false;
    double jumpSpeed = 0.0;
    bool customJumpSpeed = false;
    bool evaluator = false;
    bool customSustain = false;
    double gravity = 0.0;
    double maxFall = 0.0;
    bool customGravity = false;
    bool customMaxFall = false;
    double flightTime = 0.0;
    double flightSpeed = 0.0;
    double flightSustain = 0.0;
    double sustainLeft = 0.0;
    double sustainDuration = 0.0;
    bool diving = false;
    bool requestDive = false;
    bool dashHeld = false;
    bool dashing = false;
    bool dashReady = false;
    int facing = 0;
    double dashTime = 0.0;
    double dashInitial = 0.0;
    double dashAcceleration = 0.0;
    double dashMax = 0.0;
    double dashGravity = 0.0;
    double minDuration = 0.0;
    double maxDuration = 0.0;
    double diveSpeed = 0.0;
    double diveGravity = 0.0;
    double diveLimit = 0.0;
    int move = 0;
    double speedLimit = 0.0;
    double maxSpeed = 0.0;
    bool ignoreControls = false;
    bool jumpThrough = false;
    bool climbing = false;
    bool grabLadder = false;
    int climb = 0;

    // Java field initializers run after the base constructor
    void initFieldsBody() {
        this.controls = List<String?>.filled(0, null);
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
        this.speedLimit = (-1).toDouble();
        this.maxSpeed = 0.0;
        this.ignoreControls = false;
        this.jumpThrough = false;
        this.climbing = false;
        this.grabLadder = false;
        this.climb = 0;
    }

    Body() {
        this.initFieldsBody();
    }
}

