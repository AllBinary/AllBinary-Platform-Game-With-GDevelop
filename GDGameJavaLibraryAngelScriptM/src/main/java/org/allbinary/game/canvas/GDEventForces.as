// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces : JObjectBase
{
    WeakHashMap@ motions_GDEventForces;

    // Java field initializers run after the super constructor
    void jfields_GDEventForces()
    {
    @this.motions_GDEventForces = WeakHashMap().jinit_WeakHashMap();
    }

    GDEventForces@ jinit_GDEventForces()
    {
        this.jfields_GDEventForces();
        return this;
    }
    

    void setVelocity(GDGameLayer@ layer, double x, double y)
    {
        GDEventForces_Motion@ motion = GDEventForces_Motion().jinit_GDEventForces_Motion();
        motion.vx = x;
        motion.vy = y;
        this.motions_GDEventForces.put(layer.gdObject, motion);
    }
    

    void add(GDGameLayer@ layer, double degrees, double speed)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            this.motions_GDEventForces.put(layer.gdObject, GDEventForces_Motion().jinit_GDEventForces_Motion());
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        motion.vx += Math::cos(Math::toRadians(degrees)) * speed;
        motion.vy += Math::sin(Math::toRadians(degrees)) * speed;
    }
    

    double speed(GDGameLayer@ layer)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            return 0.0;
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        return Math::hypot(motion.vx, motion.vy);
    }
    

    double angle(GDGameLayer@ layer)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            return double(layer.gdObject.ForceAngle());
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        return (360.0 + Math::toDegrees(Math::atan2(motion.vy, motion.vx))) % 360.0;
    }
    

    void reflectNormal(GDGameLayer@ layer, double nx, double ny)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            return;
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        double dot = motion.vx * nx + motion.vy * ny;
        if (0.0 <= dot) {
            return;
        }
        motion.vx -= 2.0 * dot * nx;
        motion.vy -= 2.0 * dot * ny;
        motion.xFraction = 0;
        motion.yFraction = 0;
    }
    

    void reflect(GDGameLayer@ layer, bool horizontal, int sign)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            return;
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        if (horizontal) {
            motion.vx = sign * Math::abs(motion.vx);
            motion.xFraction = 0;
        } else {
            motion.vy = sign * Math::abs(motion.vy);
            motion.yFraction = 0;
        }
    }
    

    void stop(GDGameLayer@ layer)
    {
        this.motions_GDEventForces.remove(layer.gdObject);
        layer.StopForce();
    }
    

    void impulse(GDGameLayer@ layer, double degrees, double speed, int64 elapsed)
    {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            this.motions_GDEventForces.put(layer.gdObject, GDEventForces_Motion().jinit_GDEventForces_Motion());
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        double distance = speed * double(elapsed) / 1000.0;
        auto jo1 = Math::cos(Math::toRadians(degrees)) * distance; this.advance(layer, motion, jo1, Math::sin(Math::toRadians(degrees)) * distance, elapsed);
    }
    

    double component(GDGameLayer@ layer, bool horizontal, int64 frame)
    {
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        if (motion is null) {
            return 0.0;
        }
        double base = (horizontal ? motion.vx : motion.vy);
        if (motion.impulseFrame != frame) {
            return base;
        }
        return base + ((horizontal ? motion.frameX : motion.frameY));
    }
    

    void impulseXY(GDGameLayer@ layer, double vx, double vy, int64 elapsed)
    {
        this.moveBy(layer, vx * double(elapsed) / 1000.0, vy * double(elapsed) / 1000.0, elapsed);
    }
    

    void impulseXY(GDGameLayer@ layer, double vx, double vy, int64 elapsed, int64 frame)
    {
        this.impulseXY(layer, vx, vy, elapsed);
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        if (motion.impulseFrame != frame) {
            motion.frameX = 0;
            motion.frameY = 0;
            motion.impulseFrame = frame;
        }
        motion.frameX += vx;
        motion.frameY += vy;
    }
    

    void moveBy(GDGameLayer@ layer, double dx, double dy, int64 elapsed)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            this.motions_GDEventForces.put(layer.gdObject, GDEventForces_Motion().jinit_GDEventForces_Motion());
        }
        this.advance(layer, cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject)), dx, dy, elapsed);
    }
    

    void rotate(GDGameLayer@ layer, double degrees)
    {
        if (!this.motions_GDEventForces.containsKey(layer.gdObject)) {
            this.motions_GDEventForces.put(layer.gdObject, GDEventForces_Motion().jinit_GDEventForces_Motion());
        }
        GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
        motion.angleFraction += degrees;
        int turn = int(Math::round(motion.angleFraction));
        motion.angleFraction -= turn;
        if (turn != 0) {
            layer.gdObject.setAngle(int16((int(layer.gdObject.Angle()) + turn)), layer);
        }
    }
    

    void advance(GDGameLayer@ layer, GDEventForces_Motion@ motion, double x, double y, int64 elapsed)
    {
        motion.xFraction += x;
        motion.yFraction += y;
        int dx = int(Math::round(motion.xFraction));
        int dy = int(Math::round(motion.yFraction));
        motion.xFraction -= dx;
        motion.yFraction -= dy;
        auto jo2 = layer.getXP() + dx; auto jo3 = layer.getYP() + dy; layer.setPosition(jo2, jo3, layer.getZP());
        layer.updateGDObject(elapsed);
    }
    

    void step(BasicArrayList@ layers, int64 elapsed)
    {
        if (elapsed <= 0) {
            return;
        }
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (!this.motions_GDEventForces.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue;
            }
            GDEventForces_Motion@ motion = cast<GDEventForces_Motion>(this.motions_GDEventForces.get(layer.gdObject));
            this.advance(layer, motion, motion.vx * elapsed / 1000.0, motion.vy * elapsed / 1000.0, elapsed);
        }
    }
    

    void reset()
    {
        this.motions_GDEventForces.clear();
    }
}

class GDEventForces_Motion : JObjectBase
{
    double vx;
    double vy;
    double xFraction;
    double yFraction;
    double angleFraction;
    int64 impulseFrame;
    double frameX;
    double frameY;

    // Java field initializers run after the super constructor
    void jfields_GDEventForces_Motion()
    {
        
        
        
        
        
        this.impulseFrame = int64(-1);
        
        
    }

    GDEventForces_Motion@ jinit_GDEventForces_Motion()
    {
        this.jfields_GDEventForces_Motion();
        return this;
    }
}

