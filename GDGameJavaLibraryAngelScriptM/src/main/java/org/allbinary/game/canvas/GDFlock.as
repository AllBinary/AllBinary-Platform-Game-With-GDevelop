// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
class GDFlock : JObjectBase
{
    WeakHashMap@ flock_GDFlock;
    IdentityHashMap@ stepped_GDFlock;
    GDFlock_Bird@[]@ birds_GDFlock;

    // Java field initializers run after the super constructor
    void jfields_GDFlock()
    {
    @this.flock_GDFlock = WeakHashMap().jinit_WeakHashMap();
    @this.stepped_GDFlock = IdentityHashMap().jinit_IdentityHashMap();
    @this.birds_GDFlock = array<GDFlock_Bird@>(0);
    }

    GDFlock@ jinit_GDFlock()
    {
        this.jfields_GDFlock();
        return this;
    }
    

    GDFlock_Bird@ bird(GDGameLayer@ layer)
    {
        if (!this.flock_GDFlock.containsKey(layer)) {
            GDFlock_Bird@ bird = GDFlock_Bird().jinit_GDFlock_Bird();
            bird.x = layer.getXP();
            bird.y = layer.getYP();
            this.flock_GDFlock.put(layer, bird);
        }
        return (cast<GDFlock_Bird>(this.flock_GDFlock.get(layer)));
    }
    

    void set(GDGameLayer@ layer, string key, double value)
    {
        GDFlock_Bird@ bird = this.bird(layer);
        bird.changed |= GDFlock::settingMask(key);
        GDFlock::apply(bird, key, value);
    }
    

    bool needsConfiguration(GDGameLayer@ layer)
    {
        return !this.bird(layer).configured;
    }
    

    void initial(GDGameLayer@ layer, string key, double value)
    {
        GDFlock_Bird@ bird = this.bird(layer);
        if ((bird.changed & GDFlock::settingMask(key)) == 0) {
            GDFlock::apply(bird, key, value);
        }
    }
    

    void seek(GDGameLayer@ layer, GDGameLayer@ target, double weight)
    {
        this.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight);
    }
    

    void seek(GDGameLayer@ layer, double x, double y, double weight)
    {
        this.bird(layer).point(x - double(layer.gdObject.CenterX()), y - double(layer.gdObject.CenterY()), weight);
    }
    

    void avoid(GDGameLayer@ layer, double x, double y, double radius, double weight)
    {
        GDFlock_Bird@ bird = this.bird(layer);
        double speed = Math::hypot(bird.vx, bird.vy);
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        double dx = x - double(layer.gdObject.CenterX());
        double dy = y - double(layer.gdObject.CenterY());
        double distance = (speed == 0 ? jdiv(speed, (bird.vy * dx - bird.vx * dy)) : (bird.vy * dx - bird.vx * dy) / speed);
        if (0.0 < distance && distance < radius) {
            bird.point(-dy, dx, weight);
        } else if (distance < 0.0 && -radius < distance) {
            bird.point(dy, -dx, weight);
        }
    }
    

    void step(BasicArrayList@ layers, int64 frame, int64 elapsed, bool rotate)
    {
        if (this.stepped_GDFlock.containsKey(layers) && (cast<JLong>(this.stepped_GDFlock.get(layers))).longValue() == frame) {
            return;
        }
        this.stepped_GDFlock.put(layers, Long::valueOf(frame));
        int size = layers.size();
        if (int(this.birds_GDFlock.length()) < size) {
            @this.birds_GDFlock = array<GDFlock_Bird@>(size);
        }
        for (int i = 0; i < size; i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            GDFlock_Bird@ bird = this.bird(layer);
            if (layer.getXP() != Math::round(bird.x)) {
                bird.x = layer.getXP();
            }
            if (layer.getYP() != Math::round(bird.y)) {
                bird.y = layer.getYP();
            }
            bird.rotate = rotate;
            bird.configured = true;
            @this.birds_GDFlock[i] = bird;
        }
        for (int i = 0; i < size; i++) {
            this.birds_GDFlock[i].steer(this.birds_GDFlock, size);
        }
        double seconds = Math::max(0, elapsed) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
        for (int i = 0; i < size; i++) {
            this.birds_GDFlock[i].move(cast<GDGameLayer>(layers.get(i)), seconds);
        }
    }
    

    void remove(GDGameLayer@ layer)
    {
        this.flock_GDFlock.remove(layer);
    }
    

    void clear()
    {
        this.flock_GDFlock.clear();
        this.stepped_GDFlock.clear();
        @this.birds_GDFlock = array<GDFlock_Bird@>(0);
    }
}

namespace GDFlock
{
    

    int settingMask(string key)
    {
        { string jswitch0 = key; int jcase0 = -1;
        switch (int(jswitch0.length())) {
        case 8: if (jswitch0 == "MaxSpeed") { jcase0 = 0; } break;
        case 15: if (jswitch0 == "MaxAcceleration") { jcase0 = 1; } else if (jswitch0 == "AlignmentWeight") { jcase0 = 2; } else if (jswitch0 == "AlignmentRadius") { jcase0 = 5; } break;
        case 16: if (jswitch0 == "SeparationWeight") { jcase0 = 3; } else if (jswitch0 == "SeparationRadius") { jcase0 = 6; } break;
        case 14: if (jswitch0 == "CohesionWeight") { jcase0 = 4; } else if (jswitch0 == "CohesionRadius") { jcase0 = 7; } break; }
        switch (jcase0) {
        case 0:
                return 1;
        case 1:
                return 2;
        case 2:
                return 4;
        case 3:
                return 8;
        case 4:
                return 16;
        case 5:
                return 32;
        case 6:
                return 64;
        case 7:
                return 128;
        default:
                return 0;
        } }
        return 0;
    }
    

    void apply(GDFlock_Bird@ bird, string key, double value)
    {
        { string jswitch1 = key; int jcase1 = -1;
        switch (int(jswitch1.length())) {
        case 8: if (jswitch1 == "MaxSpeed") { jcase1 = 0; } break;
        case 15: if (jswitch1 == "MaxAcceleration") { jcase1 = 1; } else if (jswitch1 == "AlignmentWeight") { jcase1 = 2; } else if (jswitch1 == "AlignmentRadius") { jcase1 = 5; } break;
        case 16: if (jswitch1 == "SeparationWeight") { jcase1 = 3; } else if (jswitch1 == "SeparationRadius") { jcase1 = 6; } break;
        case 14: if (jswitch1 == "CohesionWeight") { jcase1 = 4; } else if (jswitch1 == "CohesionRadius") { jcase1 = 7; } break; }
        switch (jcase1) {
        case 0:
                bird.speed = Math::max(0, value);
                break;
        case 1:
                bird.acceleration = Math::max(0, value);
                break;
        case 2:
                bird.alignment = value;
                break;
        case 3:
                bird.separation = value;
                break;
        case 4:
                bird.cohesion = value;
                break;
        case 5:
                bird.alignmentRadius = Math::max(0, value);
                break;
        case 6:
                bird.separationRadius = Math::max(0, value);
                break;
        case 7:
                bird.cohesionRadius = Math::max(0, value);
                break;
        } }
    }
}

class GDFlock_Bird : JObjectBase
{
    double x;
    double y;
    double vx;
    double vy;
    double ax;
    double ay;
    double requestX;
    double requestY;
    double speed;
    double acceleration;
    double cohesion;
    double separation;
    double alignment;
    double cohesionRadius;
    double separationRadius;
    double alignmentRadius;
    bool rotate;
    bool configured;
    int changed;

    // Java field initializers run after the super constructor
    void jfields_GDFlock_Bird()
    {
        
        
        
        
        
        
        
        
        this.speed = 360.0;
        this.acceleration = 360.0;
        this.cohesion = 1.0;
        this.separation = 10.0;
        this.alignment = 1.0;
        this.cohesionRadius = 64.0;
        this.separationRadius = 32.0;
        this.alignmentRadius = 48.0;
        this.rotate = true;
        
        
    }

    GDFlock_Bird@ jinit_GDFlock_Bird()
    {
        this.jfields_GDFlock_Bird();
        return this;
    }
        

        void point(double dx, double dy, double weight)
        {
            double length = Math::hypot(dx, dy);
            if (0.0 < length) {
                this.requestX += (length == 0 ? jdiv(length, weight * dx) : weight * dx / length);
                this.requestY += (length == 0 ? jdiv(length, weight * dy) : weight * dy / length);
            }
        }
        

        void steer(GDFlock_Bird@[]@ neighbors, int size)
        {
            double separateX = 0.0;
            double separateY = 0.0;
            double alignX = 0.0;
            double alignY = 0.0;
            double gatherX = 0.0;
            double gatherY = 0.0;
            double close = this.separationRadius * this.separationRadius;
            double parallel = this.alignmentRadius * this.alignmentRadius;
            double gather = this.cohesionRadius * this.cohesionRadius;
            for (int i = 0; i < size; i++) {
                GDFlock_Bird@ other = neighbors[i];
                if (other is this) {
                    continue;
                }
                double dx = other.x - this.x;
                double dy = other.y - this.y;
                double distance = dx * dx + dy * dy;
                if (distance < close && 0.0 < distance) {
                    separateX -= (distance == 0 ? jdiv(distance, dx) : dx / distance);
                    separateY -= (distance == 0 ? jdiv(distance, dy) : dy / distance);
                }
                if (distance < parallel) {
                    alignX += other.vx;
                    alignY += other.vy;
                }
                if (distance < gather) {
                    gatherX += dx;
                    gatherY += dy;
                }
            }
            this.point(separateX, separateY, this.separation);
            this.point(alignX, alignY, this.alignment);
            this.point(gatherX, gatherY, this.cohesion);
            double desired = Math::hypot(this.requestX, this.requestY);
            double factor = (0.0 < desired ? (desired == 0 ? jdiv(desired, this.speed) : this.speed / desired) : 0);
            this.ax = this.requestX * factor - this.vx;
            this.ay = this.requestY * factor - this.vy;
            double length = Math::hypot(this.ax, this.ay);
            if (this.acceleration < length) {
                this.ax *= (length == 0 ? jdiv(length, this.acceleration) : this.acceleration / length);
                this.ay *= (length == 0 ? jdiv(length, this.acceleration) : this.acceleration / length);
            }
            this.requestX = 0.0;
            this.requestY = 0.0;
        }
        

        void move(GDGameLayer@ layer, double seconds)
        {
            double oldX = this.vx;
            double oldY = this.vy;
            this.vx += this.ax * seconds;
            this.vy += this.ay * seconds;
            double length = Math::hypot(this.vx, this.vy);
            if (this.speed < length) {
                this.vx *= (length == 0 ? jdiv(length, this.speed) : this.speed / length);
                this.vy *= (length == 0 ? jdiv(length, this.speed) : this.speed / length);
            }
            this.x += (oldX + this.vx) * seconds * 0.5;
            this.y += (oldY + this.vy) * seconds * 0.5;
            GDObject@ anyType = layer.gdObject;
            anyType.setX(int(Math::round(this.x)));
            anyType.setY(int(Math::round(this.y)));
            if (this.rotate && 0.0 < length) {
                int16 heading = int16(jdoubleToInt(Math::floorMod(int(Math::round(Math::toDegrees(Math::atan2(this.vy, this.vx)))), 360)));
                if (int(layer.worldImage.length()) > 0) {
                    anyType.setAngle(heading);
                } else {
                    anyType.setAngle(heading, layer);
                }
            }
            layer.updatePosition();
        }
}

