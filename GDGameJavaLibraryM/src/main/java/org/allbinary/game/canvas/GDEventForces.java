package org.allbinary.game.canvas;

import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

/** Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. */
public final class GDEventForces {
    private static final class Motion {
        double vx;
        double vy;
        double xFraction;
        double yFraction;
        double angleFraction;
        long impulseFrame = -1;
        double frameX;
        double frameY;
    }

    private final WeakHashMap<GDObject, Motion> motions = new WeakHashMap<>();

    void setVelocity(final GDGameLayer layer, final double x, final double y) {
        final Motion motion = new Motion();
        motion.vx = x;
        motion.vy = y;
        this.motions.put(layer.gdObject,motion);
    }

    void add(final GDGameLayer layer, final double degrees, final double speed) {
        if (!this.motions.containsKey(layer.gdObject)) { this.motions.put(layer.gdObject, new Motion()); }
        final Motion motion = this.motions.get(layer.gdObject);
        motion.vx += Math.cos(Math.toRadians(degrees)) * speed;
        motion.vy += Math.sin(Math.toRadians(degrees)) * speed;
    }

    double speed(final GDGameLayer layer) {
        if (!this.motions.containsKey(layer.gdObject)) { return 0; }
        final Motion motion = this.motions.get(layer.gdObject);
        return Math.hypot(motion.vx, motion.vy);
    }

    double angle(final GDGameLayer layer) {
        if (!this.motions.containsKey(layer.gdObject)) { return layer.gdObject.ForceAngle(); }
        final Motion motion = this.motions.get(layer.gdObject);
        return (360 + Math.toDegrees(Math.atan2(motion.vy,motion.vx))) % 360;
    }

    void reflectNormal(final GDGameLayer layer, final double nx, final double ny) {
        if (!this.motions.containsKey(layer.gdObject)) { return; }
        final Motion motion = this.motions.get(layer.gdObject);
        final double dot = motion.vx*nx + motion.vy*ny;
        if (dot >= 0) { return; }
        motion.vx -= 2*dot*nx;
        motion.vy -= 2*dot*ny;
        motion.xFraction = 0;
        motion.yFraction = 0;
    }

    void reflect(final GDGameLayer layer, final boolean horizontal, final int sign) {
        if (!this.motions.containsKey(layer.gdObject)) { return; }
        final Motion motion = this.motions.get(layer.gdObject);
        if (horizontal) {
            motion.vx = sign * Math.abs(motion.vx);
            motion.xFraction = 0;
        } else {
            motion.vy = sign * Math.abs(motion.vy);
            motion.yFraction = 0;
        }
    }

    void stop(final GDGameLayer layer) {
        this.motions.remove(layer.gdObject);
        layer.StopForce();
    }

    void impulse(final GDGameLayer layer, final double degrees, final double speed, final long elapsed) throws Exception {
        if (elapsed <= 0 || layer.isDestroyed()) { return; }
        if (!this.motions.containsKey(layer.gdObject)) { this.motions.put(layer.gdObject,new Motion()); }
        final Motion motion = this.motions.get(layer.gdObject);
        final double distance = speed * elapsed / 1000.0;
        this.advance(layer, motion, Math.cos(Math.toRadians(degrees))*distance, Math.sin(Math.toRadians(degrees))*distance, elapsed);
    }

    double component(final GDGameLayer layer, final boolean horizontal, final long frame) {
        final Motion motion = this.motions.get(layer.gdObject);
        if (motion == null) { return 0; }
        final double base = horizontal ? motion.vx : motion.vy;
        if (motion.impulseFrame != frame) { return base; }
        return base + (horizontal ? motion.frameX : motion.frameY);
    }

    void impulseXY(final GDGameLayer layer, final double vx, final double vy, final long elapsed) {
        this.moveBy(layer,vx * elapsed / 1000.0,vy * elapsed / 1000.0,elapsed);
    }

    void impulseXY(final GDGameLayer layer, final double vx, final double vy, final long elapsed, final long frame) {
        this.impulseXY(layer, vx, vy, elapsed);
        final Motion motion = this.motions.get(layer.gdObject);
        if (motion.impulseFrame != frame) {
            motion.frameX = 0;
            motion.frameY = 0;
            motion.impulseFrame = frame;
        }
        motion.frameX += vx;
        motion.frameY += vy;
    }

    void moveBy(final GDGameLayer layer, final double dx, final double dy, final long elapsed) {
        if (!this.motions.containsKey(layer.gdObject)) { this.motions.put(layer.gdObject, new Motion()); }
        this.advance(layer,this.motions.get(layer.gdObject),dx,dy,elapsed);
    }

    void rotate(final GDGameLayer layer, final double degrees) throws Exception {
        if (!this.motions.containsKey(layer.gdObject)) { this.motions.put(layer.gdObject, new Motion()); }
        final Motion motion = this.motions.get(layer.gdObject);
        motion.angleFraction += degrees;
        final int turn = (int)Math.round(motion.angleFraction);
        motion.angleFraction -= turn;
        if (turn != 0) {
            layer.gdObject.setAngle((short)(layer.gdObject.Angle() + turn), layer);
        }
    }

    private void advance(final GDGameLayer layer, final Motion motion, final double x, final double y, final long elapsed) {
        motion.xFraction += x;
        motion.yFraction += y;
        final int dx = (int)Math.round(motion.xFraction);
        final int dy = (int)Math.round(motion.yFraction);
        motion.xFraction -= dx;
        motion.yFraction -= dy;
        layer.setPosition(layer.getXP()+dx, layer.getYP()+dy, layer.getZP());
        layer.updateGDObject(elapsed);
    }

    public void step(final BasicArrayList layers, final long elapsed) throws Exception {
        if (elapsed <= 0) { return; }
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = (GDGameLayer)layers.get(i);
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) { continue; }
            final Motion motion = this.motions.get(layer.gdObject);
            this.advance(layer, motion, motion.vx * elapsed / 1000.0, motion.vy * elapsed / 1000.0, elapsed);
        }
    }

    void reset() { this.motions.clear(); }
}
