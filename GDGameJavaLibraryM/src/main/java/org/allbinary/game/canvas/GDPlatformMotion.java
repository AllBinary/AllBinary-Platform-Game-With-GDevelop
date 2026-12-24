package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

/** Rectangular GDevelop platforms and per-instance motion in scene coordinates. */
public final class GDPlatformMotion {
    private static final class Body {
        double vx;
        double vy;
        double remainderX;
        double remainderY;
        boolean grounded;
        long graceMillis = -1;
        long remainingMillis;
        boolean initialStep = true;
        boolean paused;
        boolean canJump = true;
        boolean jump;
        int move;
        double speedLimit = -1;
        double maxSpeed;
        boolean ignoreControls;
        boolean jumpThrough;
    }

    private final WeakHashMap<GDGameLayer, Body> bodies = new WeakHashMap<>();
    private static final int[] WHOLE_OBJECT = new int[0];
    private final IdentityHashMap<BasicArrayList, int[]> bounds = new IdentityHashMap<>();
    private final ArrayList<BasicArrayList> surfaces = new ArrayList<>();

    private Body body(final GDGameLayer layer) {
        if (!this.bodies.containsKey(layer)) { this.bodies.put(layer, new Body()); }
        return this.bodies.get(layer);
    }

    void reset() {
        this.surfaces.clear();
        this.bodies.clear();
        this.bounds.clear();
    }

    public void beginFrame() { this.surfaces.clear(); }
    public void addSurfaces(final BasicArrayList platforms) { this.surfaces.add(platforms); }
    boolean contains(final GDGameLayer target, final int x, final int y) {
        for (final BasicArrayList list : this.bounds.keySet()) {
            if (!list.contains(target)) { continue; }
            final int[] rectangles = this.bounds.get(list);
            for (int r = 0; r < rectangles.length; r += 4) {
                final int left = target.getXP() + rectangles[r];
                final int top = target.getYP() + rectangles[r + 1];
                if (x >= left && x < left + rectangles[r + 2] && y >= top && y < top + rectangles[r + 3]) { return true; }
            }
            return false;
        }
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }

    public void addSurfaces(final BasicArrayList platforms, final int[] rectangles) {
        this.addSurfaces(platforms);
        this.bounds.put(platforms, rectangles);
    }
    boolean falling(final GDGameLayer layer) { return this.body(layer).vy > 0; }
    boolean grounded(final GDGameLayer layer) { return this.body(layer).grounded; }
    void allowJump(final GDGameLayer layer) { this.body(layer).canJump = true; }

    public void coyoteTime(final GDGameLayer layer, final double seconds) {
        final Body body = this.body(layer);
        if (body.initialStep) { body.canJump = false; }
        body.graceMillis = Math.max(0L, Math.round(seconds * 1000));
    }

    boolean canCoyoteJump(final GDGameLayer layer) {
        return this.body(layer).remainingMillis > 0;
    }

    boolean jumping(final GDGameLayer layer) { return this.body(layer).vy < 0; }
    boolean moving(final GDGameLayer layer) {
        final Body body = this.body(layer);
        return body.vx != 0 || body.vy != 0 || body.move != 0;
    }
    void setMaximumSpeed(final GDGameLayer layer, final double value) {
        this.body(layer).speedLimit = Math.max(0, value);
    }
    double maximumSpeed(final GDGameLayer layer) {
        final Body body = this.body(layer);
        return body.speedLimit >= 0 ? body.speedLimit : body.maxSpeed;
    }
    void ignoreControls(final GDGameLayer layer, final boolean ignore) { this.body(layer).ignoreControls = ignore; }
    void jumpThrough(final GDGameLayer layer, final boolean jumpThrough) { this.body(layer).jumpThrough = jumpThrough; }

    void active(final GDGameLayer layer, final boolean active) {
        this.body(layer).paused = !active;
    }

    public void defaultControls(final GDGameLayer layer, final GDInstructionState state) {
        final Body body = this.body(layer);
        if (body.ignoreControls || body.paused) { return; }
        if (state.held("Left")) { this.control(layer,"Left"); }
        if (state.held("Right")) { this.control(layer,"Right"); }
        if (state.justPressed("Space") || state.justPressed("Up")) { this.control(layer,"Jump"); }
    }

    void control(final GDGameLayer layer, final String command) {
        final Body body = this.body(layer);
        if ("Jump".equalsIgnoreCase(command)) { body.jump = true; }
        if ("Right".equalsIgnoreCase(command)) { body.move++; }
        if ("Left".equalsIgnoreCase(command)) { body.move--; }
    }

    public void step(final GDGameLayer layer, final long elapsed, final double gravity, final double maxFall,
            final double jump, final double maxSpeed, final double acceleration, final double deceleration) throws Exception {
        if (elapsed <= 0 || layer.isDestroyed()) { return; }
        final Body body = this.body(layer);
        if (body.paused) { return; }
        body.maxSpeed = maxSpeed;
        final double limit = this.maximumSpeed(layer);
        // Ignore startup and resume stalls when integrating a single physics frame.
        final double seconds = Math.min(elapsed, 100L) / 1000.0;
        if (body.remainingMillis > 0) {
            body.remainingMillis = Math.max(0L, body.remainingMillis - elapsed);
        }
        final boolean takingOff = (body.canJump || body.remainingMillis > 0) && body.jump;
        if (takingOff) {
            body.remainingMillis = 0;
            body.vy = -jump;
            body.canJump = false;
        }
        body.jump = false;
        if (body.move != 0) {
            body.vx = Math.max(-limit, Math.min(limit, body.vx + Math.signum(body.move) * acceleration * seconds));
        } else {
            body.vx = Math.signum(body.vx) * Math.max(0, Math.abs(body.vx) - deceleration * seconds);
        }
        body.move = 0;
        body.vy = Math.min(maxFall, body.vy + gravity * seconds);
        body.remainderX += body.vx * seconds;
        body.remainderY += body.vy * seconds;
        final int dx = (int) body.remainderX;
        final int dy = (int) body.remainderY;
        body.remainderX -= dx;
        body.remainderY -= dy;
        final int x = layer.getXP() + dx;
        int y = layer.getYP() + dy;
        final int height = layer.getY2() - layer.getYP();
        final boolean wasGrounded = body.grounded;
        body.grounded = false;
        for (final BasicArrayList platforms : this.surfaces) {
            final int[] rectangles = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT);
            final boolean whole = rectangles.length == 0;
            for (int i = 0; i < platforms.size(); i++) {
                final GDGameLayer platform = (GDGameLayer) platforms.get(i);
                if (platform == layer || platform.isDestroyed()) { continue; }
                for (int r = 0; r < Math.max(4, rectangles.length); r += 4) {
                    final int left = platform.getXP() + (whole ? 0 : rectangles[r]);
                    final int right = whole ? platform.getX2() : left + rectangles[r + 2];
                    if (x >= right || layer.getX2() + dx <= left) { continue; }
                    final int top = platform.getYP() + (whole ? 0 : rectangles[r + 1]);
                    final int bottom = whole ? platform.getY2() : top + rectangles[r + 3];
                    // A character can start partially inside a solid floor when its sprite extends below the feet.
                    final boolean startsOnFloor = body.initialStep && !this.body(platform).jumpThrough
                            && layer.getYP() + height / 2 <= top && layer.getY2() > top;
                    if (body.vy >= 0 && (layer.getY2() <= top || startsOnFloor) && y + height >= top) {
                        y = top - height;
                        body.grounded = true;
                        body.canJump = true;
                        body.vy = 0;
                        body.remainderY = 0;
                    } else if (!this.body(platform).jumpThrough && body.vy < 0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body.vy = 0;
                        body.remainderY = 0;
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
