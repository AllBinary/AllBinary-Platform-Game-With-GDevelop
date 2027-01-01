/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMutableGrid;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.util.BasicArrayList;

/** Rectangular GDevelop platforms and per-instance motion in scene coordinates. */
@groovy.transform.CompileStatic
public final class GDPlatformMotion {
    private static final class Body {
        private String[] controls = new String[0];

        @groovy.transform.PackageScope double vx;

        @groovy.transform.PackageScope double vy;

        @groovy.transform.PackageScope double remainderX;

        @groovy.transform.PackageScope double remainderY;

        @groovy.transform.PackageScope boolean grounded;

        @groovy.transform.PackageScope boolean footOrigin;

        @groovy.transform.PackageScope long graceMillis = -1;

        @groovy.transform.PackageScope long remainingMillis;

        @groovy.transform.PackageScope boolean initialStep = true;

        @groovy.transform.PackageScope boolean paused;

        @groovy.transform.PackageScope boolean canJump = true;

        @groovy.transform.PackageScope boolean jump;

        @groovy.transform.PackageScope boolean jumpHeld;

        @groovy.transform.PackageScope boolean touchJumpHeld;

        @groovy.transform.PackageScope double jumpSpeed;

        @groovy.transform.PackageScope boolean customJumpSpeed;

        @groovy.transform.PackageScope boolean evaluator;

        @groovy.transform.PackageScope boolean customSustain;

        @groovy.transform.PackageScope double gravity = 1000;

        @groovy.transform.PackageScope double maxFall = 700;

        @groovy.transform.PackageScope boolean customGravity;

        @groovy.transform.PackageScope boolean customMaxFall;

        @groovy.transform.PackageScope double flightTime;

        @groovy.transform.PackageScope double flightSpeed;

        @groovy.transform.PackageScope double flightSustain;

        @groovy.transform.PackageScope double sustainLeft;

        @groovy.transform.PackageScope double sustainDuration;

        @groovy.transform.PackageScope boolean diving;

        @groovy.transform.PackageScope boolean requestDive;

        @groovy.transform.PackageScope boolean dashHeld;

        @groovy.transform.PackageScope boolean dashing;

        @groovy.transform.PackageScope boolean dashReady = true;

        @groovy.transform.PackageScope int facing = 1;

        @groovy.transform.PackageScope double dashTime;

        @groovy.transform.PackageScope double dashInitial;

        @groovy.transform.PackageScope double dashAcceleration;

        @groovy.transform.PackageScope double dashMax;

        @groovy.transform.PackageScope double dashGravity;

        @groovy.transform.PackageScope double minDuration;

        @groovy.transform.PackageScope double maxDuration;

        @groovy.transform.PackageScope double diveSpeed;

        @groovy.transform.PackageScope double diveGravity;

        @groovy.transform.PackageScope double diveLimit;

        @groovy.transform.PackageScope int move;

        @groovy.transform.PackageScope double speedLimit = -1;

        @groovy.transform.PackageScope double maxSpeed;

        @groovy.transform.PackageScope boolean ignoreControls;

        @groovy.transform.PackageScope boolean jumpThrough;

        @groovy.transform.PackageScope boolean climbing;

        @groovy.transform.PackageScope boolean grabLadder;

        @groovy.transform.PackageScope int climb;

    }

    private final WeakHashMap<GDGameLayer, Body> bodies = new WeakHashMap<>();

    private static final int[] WHOLE_OBJECT = new int[0];

    private final IdentityHashMap<BasicArrayList, int[]> bounds = new IdentityHashMap<>();

    private final ArrayList<BasicArrayList> surfaces = new ArrayList<>();

    private final ArrayList<BasicArrayList> ladders = new ArrayList<>();

    private Body body(final GDGameLayer layer) {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new Body());
        }
        return this.bodies.get(layer);
    }

    @groovy.transform.PackageScope void reset() {
        this.surfaces.clear();
        this.ladders.clear();
        this.bodies.clear();
        this.bounds.clear();
    }

    public void beginFrame() {
        this.surfaces.clear();
        this.ladders.clear();
    }

    public void addLadders(final BasicArrayList platforms) {
        this.ladders.add(platforms);
    }

    public void addLadders(final BasicArrayList platforms, final int[] rectangles) {
        this.addLadders(platforms);
        this.bounds.put(platforms, rectangles);
    }

    public void addJumpThroughTiles(final BasicArrayList platforms, final int[] rectangles) throws Exception {
        this.addSurfaces(platforms, rectangles);
        for (int i = 0; i < platforms.size(); i++) {
            this.jumpThrough(((GDGameLayer) platforms.get(i)), true);
        }
    }

    @groovy.transform.PackageScope boolean onLadder(final GDGameLayer layer) {
        return this.body(layer).@climbing;
    }

    private boolean nearLadder(final GDGameLayer layer) throws Exception {
        final int mid = layer.getXP() + Math.divideExact(layer.@gdObject.@width, 2);
        for (final BasicArrayList list : this.ladders) {
            for (int i = 0; i < list.size(); i++) {
                final GDGameLayer ladder = ((GDGameLayer) list.get(i));
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds.containsKey(list)) {
                    final int[] rectangles = this.bounds.get(list);
                    for (int r = 0; r < rectangles.length; r += 4) {
                        final int left = ladder.getXP() + rectangles[r];
                        final int top = ladder.getYP() + rectangles[r + 1];
                        if (mid >= left && mid < left + rectangles[r + 2] && layer.getY2() > top && layer.getYP() < top + rectangles[r + 3]) {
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

    public void addSurfaces(final BasicArrayList platforms) {
        this.surfaces.add(platforms);
    }

    @groovy.transform.PackageScope boolean contains(final GDGameLayer target, final int x, final int y) {
        for (final BasicArrayList list : this.bounds.keySet()) {
            if (!list.contains(target)) {
                continue;
            }
            final int[] rectangles = this.bounds.get(list);
            for (int r = 0; r < rectangles.length; r += 4) {
                final int left = target.getXP() + rectangles[r];
                final int top = target.getYP() + rectangles[r + 1];
                if (x >= left && x < left + rectangles[r + 2] && y >= top && y < top + rectangles[r + 3]) {
                    return true;
                }
            }
            return false;
        }
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }

    public void addSurfaces(final BasicArrayList platforms, final int[] rectangles) {
        this.addSurfaces(platforms);
        this.bounds.put(platforms, rectangles);
    }

    @groovy.transform.PackageScope boolean falling(final GDGameLayer layer) {
        return this.body(layer).@vy > 0;
    }

    @groovy.transform.PackageScope boolean grounded(final GDGameLayer layer) {
        return this.body(layer).@grounded;
    }

    public void markFootOrigin(final GDGameLayer layer) {
        this.body(layer).@footOrigin = true;
    }

    @groovy.transform.PackageScope boolean canJump(final GDGameLayer layer) {
        final Body body = this.body(layer);
        return !body.@paused && (body.@canJump || body.@remainingMillis > 0);
    }

    @groovy.transform.PackageScope void allowJump(final GDGameLayer layer) {
        this.body(layer).@canJump = true;
    }

    @groovy.transform.PackageScope double jumpSpeed(final GDGameLayer layer) {
        return this.body(layer).@jumpSpeed;
    }

    public void configureEvaluator(final BasicArrayList characters, final double gravity, final double maxFall, final double maxSpeed, final double sustain, final double height) throws Exception {
        for (int index = 0; index < characters.size(); index++) {
            final GDGameLayer layer = ((GDGameLayer) characters.get(index));
            final Body body = this.body(layer);
            if (body.@evaluator) {
                continue;
            }
            body.@evaluator = true;
            body.@gravity = gravity;
            body.@maxFall = maxFall;
            body.@maxSpeed = maxSpeed;
            this.setJumpSustain(layer, sustain);
            this.jumpHeight(layer, height);
        }
    }

    @groovy.transform.PackageScope double gravity(final GDGameLayer layer) {
        return this.body(layer).@gravity;
    }

    @groovy.transform.PackageScope double maxFall(final GDGameLayer layer) {
        return this.body(layer).@maxFall;
    }

    @groovy.transform.PackageScope double sustain(final GDGameLayer layer) {
        return this.body(layer).@sustainDuration;
    }

    @groovy.transform.PackageScope void gravity(final GDGameLayer layer, final double value) {
        final Body body = this.body(layer);
        body.@gravity = Math.max(0, value);
        body.@customGravity = true;
    }

    @groovy.transform.PackageScope void maxFall(final GDGameLayer layer, final double value) {
        final Body body = this.body(layer);
        body.@maxFall = Math.max(0, value);
        body.@customMaxFall = true;
    }

    @groovy.transform.PackageScope void sustain(final GDGameLayer layer, final double value) {
        final Body body = this.body(layer);
        body.@sustainDuration = Math.max(0, value);
        body.@customSustain = true;
    }

    @groovy.transform.PackageScope void jumpHeight(final GDGameLayer layer, final double height) {
        final Body body = this.body(layer);
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.@sustainDuration, body.@gravity, body.@maxFall));
    }

    @groovy.transform.PackageScope void drawJump(final GDGameLayer layer, final GDPrimitiveDrawing painter) {
        final Body body = this.body(layer);
        // The extension samples three seconds of full and zero sustain at 30 Hz.
        final int frequency = 30;
        final int samples = 3 * frequency;
        final int[] x = new int[samples];
        final int[] held = new int[samples];
        final int[] released = new int[samples];
        final double speed = this.maximumSpeed(layer);
        for (int index = 0; index < samples; index++) {
            final double time = ((double) index) / frequency;
            x[index] = ((int) Math.round(speed * time));
            held[index] = ((int) Math.round(GDPlatformerTrajectory.jumpY(time, body.@sustainDuration, body.@jumpSpeed, body.@gravity, body.@maxFall)));
            released[index] = ((int) Math.round(GDPlatformerTrajectory.jumpY(time, 0, body.@jumpSpeed, body.@gravity, body.@maxFall)));
        }
        painter.drawBand(x, held, released);
    }

    @groovy.transform.PackageScope double evaluateJump(final GDGameLayer layer, final String property, final double value, final double sustain) {
        final Body body = this.body(layer);
        final double speed = body.@jumpSpeed;
        if (property.equals('JumpY')) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.@gravity, body.@maxFall);
        }
        if (property.equals('JumpPeakTime') || property.equals('JumpPeakY')) {
            final double peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.@gravity, body.@maxFall);
            return property.equals('JumpPeakTime') ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.@gravity, body.@maxFall);
        }
        return GDPlatformerTrajectory.crossingTime(value, property.equals('JumpDownTime'), sustain, speed, body.@gravity, body.@maxFall);
    }

    @groovy.transform.PackageScope void jumpSpeed(final GDGameLayer layer, final double value) {
        final Body body = this.body(layer);
        body.@jumpSpeed = Math.max(0, value);
        body.@customJumpSpeed = true;
    }

    public void coyoteTime(final GDGameLayer layer, final double seconds) {
        final Body body = this.body(layer);
        if (body.@initialStep) {
            body.@canJump = false;
        }
        body.@graceMillis = Math.max(0L, Math.round(seconds * 1000));
    }

    @groovy.transform.PackageScope boolean canCoyoteJump(final GDGameLayer layer) {
        return this.body(layer).@remainingMillis > 0;
    }

    @groovy.transform.PackageScope boolean jumping(final GDGameLayer layer) {
        return !this.onLadder(layer) && this.body(layer).@vy < 0;
    }

    @groovy.transform.PackageScope boolean hasBodies() {
        return !this.bodies.isEmpty();
    }

    // Platform movement integrates layer bounds from the upper left.
    @groovy.transform.PackageScope boolean usesLayerBounds(final GDGameLayer layer) {
        return this.bodies.containsKey(layer) && this.body(layer).@maxSpeed > 0;
    }

    @groovy.transform.PackageScope double horizontalSpeed(final GDGameLayer layer) {
        return this.body(layer).@vx;
    }

    @groovy.transform.PackageScope boolean moving(final GDGameLayer layer) {
        final Body body = this.body(layer);
        return body.@vx != 0 || body.@vy != 0 || body.@move != 0;
    }

    @groovy.transform.PackageScope boolean movingEvenALittle(final GDGameLayer layer) {
        final Body body = this.body(layer);
        return body.@vx != 0 || body.@vy != 0;
    }

    @groovy.transform.PackageScope void setMaximumSpeed(final GDGameLayer layer, final double value) {
        this.body(layer).@speedLimit = Math.max(0, value);
    }

    @groovy.transform.PackageScope double maximumSpeed(final GDGameLayer layer) {
        final Body body = this.body(layer);
        return body.@speedLimit >= 0 ? body.@speedLimit : body.@maxSpeed;
    }

    @groovy.transform.PackageScope void ignoreControls(final GDGameLayer layer, final boolean ignore) {
        this.body(layer).@ignoreControls = ignore;
    }

    @groovy.transform.PackageScope void jumpThrough(final GDGameLayer layer, final boolean jumpThrough) {
        this.body(layer).@jumpThrough = jumpThrough;
    }

    @groovy.transform.PackageScope void active(final GDGameLayer layer, final boolean active) {
        this.body(layer).@paused = !active;
    }

    public void configureDive(final GDGameLayer layer, final double speed, final double gravity, final double limit) {
        final Body body = this.body(layer);
        body.@diveSpeed = speed;
        body.@diveGravity = gravity;
        body.@diveLimit = limit;
    }

    public void configureDash(final GDGameLayer layer, final double initial, final double acceleration, final double maximum, final double gravity, final double minimumTime, final double maximumTime) {
        final Body body = this.body(layer);
        body.@dashInitial = initial;
        body.@dashAcceleration = acceleration;
        body.@dashMax = maximum;
        body.@dashGravity = gravity;
        body.@minDuration = minimumTime;
        body.@maxDuration = maximumTime;
    }

    @groovy.transform.PackageScope void dash(final GDGameLayer layer) {
        this.body(layer).@dashHeld = true;
    }

    @groovy.transform.PackageScope void dive(final GDGameLayer layer) {
        final Body body = this.body(layer);
        if (!body.@paused && !body.@grounded && !body.@diving && body.@vy != 0) {
            body.@requestDive = true;
        }
    }

    public void setJumpSustain(final GDGameLayer layer, final double seconds) {
        final Body body = this.body(layer);
        if (!body.@customSustain) {
            body.@sustainDuration = Math.max(0, seconds);
        }
    }

    @groovy.transform.PackageScope void mapControls(final GDGameLayer layer, final String up, final String left, final String down, final String right, final String jump) {
        this.body(layer).@controls = new String[] {up, left, down, right, jump};
    }

    public void remappedControls(final GDGameLayer layer, final GDInstructionState state, final boolean defaults) {
        final Body body = this.body(layer);
        if (body.@controls.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            return;
        }
        if (body.@ignoreControls || body.@paused) {
            return;
        }
        if (state.held(body.@controls[0])) {
            this.control(layer, 'Up');
        }
        if (state.held(body.@controls[1])) {
            this.control(layer, 'Left');
        }
        if (state.held(body.@controls[2])) {
            this.control(layer, 'Down');
        }
        if (state.held(body.@controls[3])) {
            this.control(layer, 'Right');
        }
        body.@jumpHeld = state.held(body.@controls[4]);
        if (state.justPressed(body.@controls[4])) {
            this.control(layer, 'Jump');
        }
    }

    public void defaultControls(final GDGameLayer layer, final GDInstructionState state) {
        final Body body = this.body(layer);
        if (body.@ignoreControls || body.@paused) {
            return;
        }
        if (!this.ladders.isEmpty()) {
            if (state.held('Up')) {
                this.control(layer, 'Up');
            }
            if (state.held('Down')) {
                this.control(layer, 'Down');
            }
        }
        if (state.held('Left')) {
            this.control(layer, 'Left');
        }
        if (state.held('Right')) {
            this.control(layer, 'Right');
        }
        body.@jumpHeld = state.held('Space') || state.held('Up') || state.held('LShift');
        if (state.justPressed('Space') || state.justPressed('Up') || state.justPressed('LShift')) {
            this.control(layer, 'Jump');
        }
    }

    public void touchControls(final GDGameLayer layer, final GDInstructionState state, final String mapper, final BasicArrayList sticks, final BasicArrayList buttons) {
        final Body body = this.body(layer);
        if (body.@paused || !state.enabled(layer, mapper)) {
            body.@touchJumpHeld = false;
            return;
        }
        for (int i = 0; i < sticks.size(); i++) {
            final GDGameLayer stick = ((GDGameLayer) sticks.get(i));
            if (state.joystick(stick, false) <= 0.2d) {
                continue;
            }
            final double direction = state.joystick(stick, true);
            final double angle = Math.abs(direction);
            if (angle < 67.5d) {
                this.control(layer, 'Right');
            }
            if (angle > 112.5d) {
                this.control(layer, 'Left');
            }
            if (!this.ladders.isEmpty() && angle > 22.5d && angle < 157.5d) {
                this.control(layer, direction < 0 ? 'Up' : 'Down');
            }
            break;
        }
        final boolean pressed = state.pressingAny(buttons);
        if (pressed && !body.@touchJumpHeld) {
            this.control(layer, 'Jump');
        }
        body.@touchJumpHeld = pressed;
        body.@jumpHeld |= pressed;
    }

    @groovy.transform.PackageScope void control(final GDGameLayer layer, final String command) {
        final Body body = this.body(layer);
        if ('Jump'.equalsIgnoreCase(command)) {
            body.@jump = true;
            body.@jumpHeld = true;
        }
        if ('Ladder'.equalsIgnoreCase(command)) {
            body.@grabLadder = true;
        }
        if ('Up'.equalsIgnoreCase(command)) {
            body.@climb = -1;
        }
        if ('Down'.equalsIgnoreCase(command)) {
            body.@climb = 1;
        }
        if ('Right'.equalsIgnoreCase(command)) {
            body.@move++;
        }
        if ('Left'.equalsIgnoreCase(command)) {
            body.@move--;
        }
    }

    public void step(final GDGameLayer layer, final long elapsed, final double gravity, final double maxFall, final double jump, final double maxSpeed, final double acceleration, final double deceleration) throws Exception {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        final Body body = this.body(layer);
        if (!body.@customJumpSpeed) {
            body.@jumpSpeed = jump;
        }
        if (!body.@customGravity) {
            body.@gravity = gravity;
        }
        if (!body.@customMaxFall) {
            body.@maxFall = maxFall;
        }
        if (body.@paused) {
            return;
        }
        body.@maxSpeed = maxSpeed;
        final double limit = this.maximumSpeed(layer);
        // Ignore startup and resume stalls when integrating a single physics frame.
        final double seconds = Math.min(elapsed, 100L) / 1000.0d;
        if (body.@remainingMillis > 0) {
            body.@remainingMillis = Math.max(0L, body.@remainingMillis - elapsed);
        }
        final boolean ladder = (!this.ladders.isEmpty() && (body.@climbing || body.@grabLadder || body.@climb != 0)) && this.nearLadder(layer);
        body.@climbing = ladder && (!body.@jump || body.@climb != 0);
        body.@grabLadder = false;
        if (body.@climbing) {
            body.@jump = false;
            body.@canJump = true;
            body.@sustainLeft = 0;
        }
        final boolean takingOff = (body.@canJump || body.@remainingMillis > 0) && body.@jump;
        if (takingOff) {
            body.@remainingMillis = 0;
            body.@vy = -body.@jumpSpeed;
            if (body.@evaluator) {
                body.@flightTime = 0;
                body.@flightSpeed = body.@jumpSpeed;
                body.@flightSustain = body.@sustainDuration;
            }
            body.@sustainLeft = body.@sustainDuration;
            body.@canJump = false;
        }
        body.@jump = false;
        if (!body.@dashing && body.@move != 0) {
            body.@facing = body.@move < 0 ? -1 : 1;
        }
        if (body.@dashHeld && body.@dashReady && body.@maxDuration > 0) {
            body.@dashReady = false;
            body.@dashing = true;
            body.@dashTime = 0;
            body.@vx = body.@facing * body.@dashInitial;
            body.@vy = 0;
            body.@remainderY = 0;
        }
        if (body.@dashing && (body.@requestDive || body.@dashTime >= body.@maxDuration || (!body.@dashHeld && body.@dashTime >= body.@minDuration))) {
            body.@dashing = false;
        }
        if (!body.@dashHeld && body.@grounded && !body.@dashing) {
            body.@dashReady = true;
        }
        body.@dashHeld = false;
        if (body.@dashing) {
            body.@dashTime += seconds;
            body.@vx = body.@facing * Math.min(body.@dashMax, Math.abs(body.@vx) + body.@dashAcceleration * seconds);
        } else if (body.@move != 0) {
            body.@vx = Math.max(-limit, Math.min(limit, body.@vx + Math.signum(body.@move) * acceleration * seconds));
        } else {
            body.@vx = Math.signum(body.@vx) * Math.max(0, Math.abs(body.@vx) - deceleration * seconds);
        }
        body.@move = 0;
        if (body.@requestDive && body.@diveLimit > 0) {
            body.@diving = true;
            body.@remainingMillis = 0;
            body.@canJump = false;
            body.@vy = body.@diveSpeed;
            body.@remainderY = 0;
        }
        body.@requestDive = false;
        if (!body.@jumpHeld && body.@evaluator) {
            body.@flightSustain = Math.min(body.@flightTime, body.@flightSustain);
        }
        if (!body.@jumpHeld || body.@vy >= 0 || body.@dashing || body.@diving) {
            body.@sustainLeft = 0;
        }
        body.@jumpHeld = false;
        final double sustained = Math.min(seconds, body.@sustainLeft);
        body.@sustainLeft -= sustained;
        body.@remainderX += body.@vx * seconds;
        if (body.@evaluator && body.@flightSpeed > 0 && !body.@diving && !body.@dashing && !body.@climbing) {
            final double before = GDPlatformerTrajectory.jumpY(body.@flightTime, body.@flightSustain, body.@flightSpeed, body.@gravity, body.@maxFall);
            body.@flightTime += seconds;
            final double after = GDPlatformerTrajectory.jumpY(body.@flightTime, body.@flightSustain, body.@flightSpeed, body.@gravity, body.@maxFall);
            body.@vy = (after - before) / seconds;
            body.@remainderY += after - before;
        } else {
            body.@flightSpeed = 0;
            body.@vy = body.@diving ? Math.min(body.@diveLimit, body.@vy + body.@diveGravity * seconds) : Math.min(body.@maxFall, body.@vy + (body.@dashing ? body.@dashGravity : body.@gravity) * (seconds - sustained));
            if (body.@climbing) {
                body.@vy = body.@climb * limit;
            }
            body.@remainderY += body.@vy * seconds;
        }
        body.@climb = 0;
        final int dx = ((int) body.@remainderX);
        final int dy = ((int) body.@remainderY);
        body.@remainderX -= dx;
        body.@remainderY -= dy;
        final int x = layer.getXP() + dx;
        int y = layer.getYP() + dy;
        final int height = layer.getY2() - layer.getYP();
        final boolean wasGrounded = body.@grounded;
        body.@grounded = false;
        for (final BasicArrayList platforms : this.surfaces) {
            final int[] fixed = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT);
            for (int i = 0; i < platforms.size(); i++) {
                final GDGameLayer platform = ((GDGameLayer) platforms.get(i));
                if (platform === layer || platform.isDestroyed()) {
                    continue;
                }
                final boolean field = platform.@field !== GDMarchingField.EMPTY;
                final boolean grid = platform.@grid !== GDMutableGrid.EMPTY;
                final int[] rectangles = field ? platform.@field.hitboxes() : grid ? platform.@grid.@bounds : fixed;
                final boolean whole = rectangles.length == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                for (int r = 0; r < Math.max(4, rectangles.length); r += 4) {
                    final int left = (field ? 0 : platform.getXP()) + (whole ? 0 : rectangles[r]);
                    final int right = whole ? platform.getX2() : left + rectangles[r + 2];
                    if (x >= right || layer.getX2() + dx <= left) {
                        continue;
                    }
                    final int top = (field ? 0 : platform.getYP()) + (whole ? 0 : rectangles[r + 1]);
                    final int bottom = whole ? platform.getY2() : top + rectangles[r + 3];
                    // The floor may be created under the character's feet after startup.
                    final boolean footAtTop = body.@initialStep && body.@footOrigin && layer.getYP() == top;
                    final boolean startsOnFloor = (body.@initialStep || grid) && !this.body(platform).@jumpThrough && (footAtTop || layer.getYP() + Math.divideExact(height, 2) <= top) && layer.getY2() > top;
                    if (body.@vy >= 0 && (layer.getY2() <= top || startsOnFloor) && y + height >= top) {
                        y = top - height;
                        body.@flightSpeed = 0;
                        body.@grounded = true;
                        body.@diving = false;
                        body.@canJump = true;
                        body.@vy = 0;
                        body.@remainderY = 0;
                    } else if (!this.body(platform).@jumpThrough && body.@vy < 0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body.@flightSpeed = 0;
                        body.@vy = 0;
                        body.@remainderY = 0;
                    }
                }
            }
        }
        if (body.@grounded) {
            body.@remainingMillis = 0;
        } else if (wasGrounded && !takingOff && body.@graceMillis >= 0) {
            body.@canJump = false;
            body.@remainingMillis = body.@graceMillis;
        }
        body.@initialStep = false;
        layer.setPosition(x, y, layer.getZP());
        layer.updateGDObject(elapsed);
    }

}


