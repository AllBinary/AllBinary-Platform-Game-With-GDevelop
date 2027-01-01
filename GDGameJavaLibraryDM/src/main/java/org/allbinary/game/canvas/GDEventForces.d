// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDEventForces;

import jall;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_util_BasicArrayList;

//Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second.
final class GDEventForces : JObjectBase
{
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private WeakHashMap motions; alias motions_jfield = motions;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDEventForces()
{
    this.motions = new WeakHashMap();
}

this()
{
    this.jfields_GDEventForces();
}
    

    void setVelocity(GDGameLayer layer, double x, double y)
    {
        GDEventForces.Motion motion = new GDEventForces.Motion();
        motion.vx = x;
        motion.vy = y;
        this.motions.put(layer.gdObject, motion);
    }
    

    void add(GDGameLayer layer, double degrees, double speed)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        jop!"+"(motion.vx, Math.cos(Math.toRadians(degrees)) * speed);
        jop!"+"(motion.vy, Math.sin(Math.toRadians(degrees)) * speed);
    }
    

    double speed(GDGameLayer layer)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return 0.0;
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        return Math.hypot(motion.vx, motion.vy);
    }
    

    double angle(GDGameLayer layer)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return cast(double) (layer.gdObject.ForceAngle());
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        return (360.0 + Math.toDegrees(Math.atan2(motion.vy, motion.vx))) % 360.0;
    }
    

    void reflectNormal(GDGameLayer layer, double nx, double ny)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        double dot = motion.vx * nx + motion.vy * ny;
        if (dot >= 0.0) {
            return;
        }
        jop!"-"(motion.vx, 2.0 * dot * nx);
        jop!"-"(motion.vy, 2.0 * dot * ny);
        motion.xFraction = 0;
        motion.yFraction = 0;
    }
    

    void reflect(GDGameLayer layer, bool horizontal, int sign)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        if (horizontal) {
            motion.vx = sign * Math.abs(motion.vx);
            motion.xFraction = 0;
        } else {
            motion.vy = sign * Math.abs(motion.vy);
            motion.yFraction = 0;
        }
    }
    

    void stop(GDGameLayer layer)
    {
        this.motions.remove(layer.gdObject);
        layer.StopForce();
    }
    

    void impulse(GDGameLayer layer, double degrees, double speed, long elapsed)
    {
        if (elapsed <= 0L || layer.isDestroyed()) {
            return;
        }
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        double distance = speed * cast(double) (elapsed) / 1000.0;
        this.advance(layer, motion, Math.cos(Math.toRadians(degrees)) * distance, Math.sin(Math.toRadians(degrees)) * distance, elapsed);
    }
    

    double component(GDGameLayer layer, bool horizontal, long frame)
    {
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        if (motion is null) {
            return 0.0;
        }
        double base = (horizontal ? motion.vx : motion.vy);
        if (motion.impulseFrame != frame) {
            return base;
        }
        return base + ((horizontal ? motion.frameX : motion.frameY));
    }
    

    void impulseXY(GDGameLayer layer, double vx, double vy, long elapsed)
    {
        this.moveBy(layer, vx * cast(double) (elapsed) / 1000.0, vy * cast(double) (elapsed) / 1000.0, elapsed);
    }
    

    void impulseXY(GDGameLayer layer, double vx, double vy, long elapsed, long frame)
    {
        this.impulseXY(layer, vx, vy, elapsed);
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        if (motion.impulseFrame != frame) {
            motion.frameX = 0;
            motion.frameY = 0;
            motion.impulseFrame = frame;
        }
        jop!"+"(motion.frameX, vx);
        jop!"+"(motion.frameY, vy);
    }
    

    void moveBy(GDGameLayer layer, double dx, double dy, long elapsed)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        this.advance(layer, jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject)), dx, dy, elapsed);
    }
    

    void rotate(GDGameLayer layer, double degrees)
    {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces.Motion());
        }
        GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
        jop!"+"(motion.angleFraction, degrees);
        int turn = jprim!(int)(Math.round(motion.angleFraction));
        jop!"-"(motion.angleFraction, turn);
        if (turn != 0) {
            layer.gdObject.setAngle(cast(short) ((cast(int) (layer.gdObject.Angle()) + turn)), layer);
        }
    }
    

    private void advance(GDGameLayer layer, GDEventForces.Motion motion, double x, double y, long elapsed)
    {
        jop!"+"(motion.xFraction, x);
        jop!"+"(motion.yFraction, y);
        int dx = jprim!(int)(Math.round(motion.xFraction));
        int dy = jprim!(int)(Math.round(motion.yFraction));
        jop!"-"(motion.xFraction, dx);
        jop!"-"(motion.yFraction, dy);
        layer.setPosition(layer.getXP() + dx, layer.getYP() + dy, layer.getZP());
        layer.updateGDObject(elapsed);
    }
    

    void step(BasicArrayList layers, long elapsed)
    {
        if (elapsed <= 0L) {
            return;
        }
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue;
            }
            GDEventForces.Motion motion = jcast!(GDEventForces.Motion)(this.motions.get(layer.gdObject));
            this.advance(layer, motion, motion.vx * elapsed / 1000.0, motion.vy * elapsed / 1000.0, elapsed);
        }
    }
    

    void reset()
    {
        this.motions.clear();
    }

    static final class Motion : JObjectBase
    {
        double vx = 0; alias vx_jfield = vx;
        double vy = 0; alias vy_jfield = vy;
        double xFraction = 0; alias xFraction_jfield = xFraction;
        double yFraction = 0; alias yFraction_jfield = yFraction;
        double angleFraction = 0; alias angleFraction_jfield = angleFraction;
        long impulseFrame = cast(long) (-1); alias impulseFrame_jfield = impulseFrame;
        double frameX = 0; alias frameX_jfield = frameX;
        double frameY = 0; alias frameY_jfield = frameY;
    }
}

