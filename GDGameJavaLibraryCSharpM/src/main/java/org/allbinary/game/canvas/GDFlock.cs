// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
public class GDFlock
{
    private readonly WeakHashMap<GDGameLayer, Bird> flock = new WeakHashMap<GDGameLayer, Bird>();
    private readonly IdentityHashMap<BasicArrayList, long?> stepped = new IdentityHashMap<BasicArrayList, long?>();
    private Bird[] birds = new Bird[0];
    public class Bird
    {
        public double x = 0.0;
        public double y = 0.0;
        public double vx = 0.0;
        public double vy = 0.0;
        public double ax = 0.0;
        public double ay = 0.0;
        public double requestX = 0.0;
        public double requestY = 0.0;
        public double speed = 360.0;
        public double acceleration = 360.0;
        public double cohesion = 1.0;
        public double separation = 10.0;
        public double alignment = 1.0;
        public double cohesionRadius = 64.0;
        public double separationRadius = 32.0;
        public double alignmentRadius = 48.0;
        public bool rotate = true;
        public bool configured = false;
        public int changed = 0;
        public virtual void point(double dx, double dy, double weight)
        {
            double length = global::java.lang.JavaMath.hypot(dx, dy);
            if (length > 0.0) {
                this.requestX += weight * dx / length;
                this.requestY += weight * dy / length;
            }
        }

        public virtual void steer(Bird[] neighbors, int size)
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
                Bird other = neighbors[i];
                if (other == this) {
                    continue;
                }
                double dx = other.x - this.x;
                double dy = other.y - this.y;
                double distance = dx * dx + dy * dy;
                if (distance < close && distance > 0.0) {
                    separateX -= dx / distance;
                    separateY -= dy / distance;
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
            double desired = global::java.lang.JavaMath.hypot(this.requestX, this.requestY);
            double factor = (desired > 0.0 ? this.speed / desired : 0);
            this.ax = this.requestX * factor - this.vx;
            this.ay = this.requestY * factor - this.vy;
            double length = global::java.lang.JavaMath.hypot(this.ax, this.ay);
            if (length > this.acceleration) {
                this.ax *= this.acceleration / length;
                this.ay *= this.acceleration / length;
            }
            this.requestX = 0.0;
            this.requestY = 0.0;
        }

        // throws Exception
        public virtual void move(GDGameLayer layer, double seconds)
        {
            double oldX = this.vx;
            double oldY = this.vy;
            this.vx += this.ax * seconds;
            this.vy += this.ay * seconds;
            double length = global::java.lang.JavaMath.hypot(this.vx, this.vy);
            if (length > this.speed) {
                this.vx *= this.speed / length;
                this.vy *= this.speed / length;
            }
            this.x += (oldX + this.vx) * seconds * 0.5;
            this.y += (oldY + this.vy) * seconds * 0.5;
            GDObject anyType = layer.gdObject;
            anyType.setX(((int) global::java.lang.JavaMath.round(this.x)));
            anyType.setY(((int) global::java.lang.JavaMath.round(this.y)));
            if (this.rotate && length > 0.0) {
                short heading = ((short) global::java.lang.JavaMath.floorMod(((int) global::java.lang.JavaMath.round(((Math.Atan2(this.vy, this.vx)) * 57.29577951308232))), 360));
                if (layer.worldImage.Length > 0) {
                    anyType.setAngle(heading);
                } else {
                    anyType.setAngle(heading, layer);
                }
            }
            layer.updatePosition();
        }

    }
    private Bird bird(GDGameLayer layer)
    {
        if (!this.flock.containsKey(layer)) {
            Bird bird = new Bird();
            bird.x = layer.getXP();
            bird.y = layer.getYP();
            this.flock.put(layer, bird);
        }
        return this.flock.get(layer);
    }

    public virtual void set(GDGameLayer layer, string key, double value)
    {
        Bird bird = this.bird(layer);
        bird.changed |= GDFlock.settingMask(key);
        GDFlock.apply(bird, key, value);
    }

    private static int settingMask(string key)
    {
        switch (key) {
            case "MaxSpeed":
                return 1;
            case "MaxAcceleration":
                return 2;
            case "AlignmentWeight":
                return 4;
            case "SeparationWeight":
                return 8;
            case "CohesionWeight":
                return 16;
            case "AlignmentRadius":
                return 32;
            case "SeparationRadius":
                return 64;
            case "CohesionRadius":
                return 128;
            default:
                return 0;
        }
    }

    public virtual bool needsConfiguration(GDGameLayer layer)
    {
        return !this.bird(layer).configured;
    }

    public virtual void initial(GDGameLayer layer, string key, double value)
    {
        Bird bird = this.bird(layer);
        if ((bird.changed & GDFlock.settingMask(key)) == 0) {
            GDFlock.apply(bird, key, value);
        }
    }

    private static void apply(Bird bird, string key, double value)
    {
        switch (key) {
            case "MaxSpeed":
                bird.speed = Math.Max(0, value);
                break;
            case "MaxAcceleration":
                bird.acceleration = Math.Max(0, value);
                break;
            case "AlignmentWeight":
                bird.alignment = value;
                break;
            case "SeparationWeight":
                bird.separation = value;
                break;
            case "CohesionWeight":
                bird.cohesion = value;
                break;
            case "AlignmentRadius":
                bird.alignmentRadius = Math.Max(0, value);
                break;
            case "SeparationRadius":
                bird.separationRadius = Math.Max(0, value);
                break;
            case "CohesionRadius":
                bird.cohesionRadius = Math.Max(0, value);
                break;
        }
    }

    public virtual void seek(GDGameLayer layer, GDGameLayer target, double weight)
    {
        this.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight);
    }

    public virtual void seek(GDGameLayer layer, double x, double y, double weight)
    {
        this.bird(layer).point(x - layer.gdObject.CenterX(), y - layer.gdObject.CenterY(), weight);
    }

    public virtual void avoid(GDGameLayer layer, double x, double y, double radius, double weight)
    {
        Bird bird = this.bird(layer);
        double speed = global::java.lang.JavaMath.hypot(bird.vx, bird.vy);
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        double dx = x - layer.gdObject.CenterX();
        double dy = y - layer.gdObject.CenterY();
        double distance = (bird.vy * dx - bird.vx * dy) / speed;
        if (distance > 0.0 && distance < radius) {
            bird.point(-dy, dx, weight);
        } else if (distance < 0.0 && distance > -radius) {
            bird.point(dy, -dx, weight);
        }
    }

    // throws Exception
    public virtual void step(BasicArrayList layers, long frame, long elapsed, bool rotate)
    {
        if (this.stepped.containsKey(layers) && this.stepped.get(layers) == frame) {
            return;
        }
        this.stepped.put(layers, frame);
        int size = layers.size();
        if (this.birds.Length < size) {
            this.birds = new Bird[size];
        }
        for (int i_swtLocal0 = 0; i_swtLocal0 < size; i_swtLocal0++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i_swtLocal0));
            Bird bird = this.bird(layer);
            if (layer.getXP() != global::java.lang.JavaMath.round(bird.x)) {
                bird.x = layer.getXP();
            }
            if (layer.getYP() != global::java.lang.JavaMath.round(bird.y)) {
                bird.y = layer.getYP();
            }
            bird.rotate = rotate;
            bird.configured = true;
            this.birds[i_swtLocal0] = bird;
        }
        for (int i_swtLocal1 = 0; i_swtLocal1 < size; i_swtLocal1++) {
            this.birds[i_swtLocal1].steer(this.birds, size);
        }
        double seconds = Math.Max(0, elapsed) * 0.001;
        for (int i_swtLocal2 = 0; i_swtLocal2 < size; i_swtLocal2++) {
            this.birds[i_swtLocal2].move(((GDGameLayer) layers.get(i_swtLocal2)), seconds);
        }
    }

    public virtual void remove(GDGameLayer layer)
    {
        this.flock.remove(layer);
    }

    public virtual void clear()
    {
        this.flock.clear();
        this.stepped.clear();
        this.birds = new Bird[0];
    }

}

