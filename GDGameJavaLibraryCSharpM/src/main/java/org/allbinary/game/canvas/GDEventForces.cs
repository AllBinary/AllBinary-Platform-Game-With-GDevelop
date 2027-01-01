// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
public class GDEventForces
{
    public class Motion
    {
        public double vx = 0.0;
        public double vy = 0.0;
        public double xFraction = 0.0;
        public double yFraction = 0.0;
        public double angleFraction = 0.0;
        public long impulseFrame = unchecked(((long) (-1)));
        public double frameX = 0.0;
        public double frameY = 0.0;
    }
    private readonly WeakHashMap<GDObject, Motion> motions = new WeakHashMap<GDObject, Motion>();
    public virtual void setVelocity(GDGameLayer layer, double x, double y)
    {
        Motion motion = new Motion();
        motion.vx = x;
        motion.vy = y;
        this.motions.put(layer.gdObject, motion);
    }

    public virtual void add(GDGameLayer layer, double degrees, double speed)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion());
        }
        Motion motion = this.motions.get(layer.gdObject);
        motion.vx += Math.Cos(((degrees) * 0.017453292519943295)) * speed;
        motion.vy += Math.Sin(((degrees) * 0.017453292519943295)) * speed;
    }

    public virtual double speed(GDGameLayer layer)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return 0.0;
        }
        Motion motion = this.motions.get(layer.gdObject);
        return global::java.lang.JavaMath.hypot(motion.vx, motion.vy);
    }

    public virtual double angle(GDGameLayer layer)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return layer.gdObject.ForceAngle();
        }
        Motion motion = this.motions.get(layer.gdObject);
        return (360 + ((Math.Atan2(motion.vy, motion.vx)) * 57.29577951308232)) % 360;
    }

    public virtual void reflectNormal(GDGameLayer layer, double nx, double ny)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        Motion motion = this.motions.get(layer.gdObject);
        double dot = motion.vx * nx + motion.vy * ny;
        if (dot >= 0.0) {
            return;
        }
        JavaOps.subSet(ref motion.vx, 2.0 * dot * nx);
        JavaOps.subSet(ref motion.vy, 2.0 * dot * ny);
        motion.xFraction = 0;
        motion.yFraction = 0;
    }

    public virtual void reflect(GDGameLayer layer, bool horizontal, int sign)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        Motion motion = this.motions.get(layer.gdObject);
        if (horizontal) {
            motion.vx = sign * JavaOps.abs(motion.vx);
            motion.xFraction = 0;
        } else {
            motion.vy = sign * JavaOps.abs(motion.vy);
            motion.yFraction = 0;
        }
    }

    public virtual void stop(GDGameLayer layer)
    {
        this.motions.remove(layer.gdObject);
        layer.StopForce();
    }

    // throws Exception
    public virtual void impulse(GDGameLayer layer, double degrees, double speed, long elapsed)
    {
        if (elapsed <= 0L || layer.isDestroyed()) {
            return;
        }
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion());
        }
        Motion motion = this.motions.get(layer.gdObject);
        double distance = speed * ((double) elapsed) / 1000.0;
        this.advance(layer, motion, Math.Cos(((degrees) * 0.017453292519943295)) * distance, Math.Sin(((degrees) * 0.017453292519943295)) * distance, elapsed);
    }

    public virtual double component(GDGameLayer layer, bool horizontal, long frame)
    {
        Motion motion = this.motions.get(layer.gdObject);
        if (motion == null) {
            return 0.0;
        }
        double @base = (horizontal ? motion.vx : motion.vy);
        if (motion.impulseFrame != frame) {
            return @base;
        }
        return @base + ((horizontal ? motion.frameX : motion.frameY));
    }

    public virtual void impulseXY(GDGameLayer layer, double vx, double vy, long elapsed)
    {
        this.moveBy(layer, vx * ((double) elapsed) / 1000.0, vy * ((double) elapsed) / 1000.0, elapsed);
    }

    public virtual void impulseXY(GDGameLayer layer, double vx, double vy, long elapsed, long frame)
    {
        this.impulseXY(layer, vx, vy, elapsed);
        Motion motion = this.motions.get(layer.gdObject);
        if (motion.impulseFrame != frame) {
            motion.frameX = 0;
            motion.frameY = 0;
            motion.impulseFrame = frame;
        }
        JavaOps.addSet(ref motion.frameX, vx);
        JavaOps.addSet(ref motion.frameY, vy);
    }

    public virtual void moveBy(GDGameLayer layer, double dx, double dy, long elapsed)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion());
        }
        this.advance(layer, this.motions.get(layer.gdObject), dx, dy, elapsed);
    }

    // throws Exception
    public virtual void rotate(GDGameLayer layer, double degrees)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion());
        }
        Motion motion = this.motions.get(layer.gdObject);
        JavaOps.addSet(ref motion.angleFraction, degrees);
        int turn = ((int) global::java.lang.JavaMath.round(motion.angleFraction));
        motion.angleFraction -= turn;
        if (turn != 0) {
            layer.gdObject.setAngle(((short) (layer.gdObject.Angle() + turn)), layer);
        }
    }

    private void advance(GDGameLayer layer, Motion motion, double x, double y, long elapsed)
    {
        JavaOps.addSet(ref motion.xFraction, x);
        JavaOps.addSet(ref motion.yFraction, y);
        int dx = ((int) global::java.lang.JavaMath.round(motion.xFraction));
        int dy = ((int) global::java.lang.JavaMath.round(motion.yFraction));
        motion.xFraction -= dx;
        motion.yFraction -= dy;
        layer.setPosition(layer.getXP() + dx, layer.getYP() + dy, layer.getZP());
        layer.updateGDObject(elapsed);
    }

    // throws Exception
    public virtual void step(BasicArrayList layers, long elapsed)
    {
        if (elapsed <= 0L) {
            return;
        }
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue;
            }
            Motion motion = this.motions.get(layer.gdObject);
            this.advance(layer, motion, motion.vx * elapsed / 1000.0, motion.vy * elapsed / 1000.0, elapsed);
        }
    }

    public virtual void reset()
    {
        this.motions.clear();
    }

}

