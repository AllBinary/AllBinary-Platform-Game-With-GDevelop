// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDFlock;

import jall;
static import java_util_IdentityHashMap;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_util_BasicArrayList;

//Integrates one flock per object collection. All steering uses the same pre-step positions.
final class GDFlock : JObjectBase
{
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private WeakHashMap flock; alias flock_jfield = flock;
    private IdentityHashMap stepped; alias stepped_jfield = stepped;
    private GDFlock.Bird[] birds; alias birds_jfield = birds;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDFlock()
{
    this.flock = new WeakHashMap();
    this.stepped = new IdentityHashMap();
    this.birds = jnewArray!(GDFlock.Bird[])(0);
}

this()
{
    this.jfields_GDFlock();
}
    

    private GDFlock.Bird bird(GDGameLayer layer)
    {
        if (!this.flock.containsKey(layer)) {
            GDFlock.Bird bird = new GDFlock.Bird();
            bird.x = layer.getXP();
            bird.y = layer.getYP();
            this.flock.put(layer, bird);
        }
        return (jcast!(GDFlock.Bird)(this.flock.get(layer)));
    }
    

    void set(GDGameLayer layer, string key, double value)
    {
        GDFlock.Bird bird = this.bird(layer);
        jold(bird.changed_jfield).op!"|"(GDFlock.settingMask(key));
        GDFlock.apply(bird, key, value);
    }
    

    static int settingMask(string key)
    {
        switch (key) {
        case "MaxSpeed": {
                return 1;
        }
        case "MaxAcceleration": {
                return 2;
        }
        case "AlignmentWeight": {
                return 4;
        }
        case "SeparationWeight": {
                return 8;
        }
        case "CohesionWeight": {
                return 16;
        }
        case "AlignmentRadius": {
                return 32;
        }
        case "SeparationRadius": {
                return 64;
        }
        case "CohesionRadius": {
                return 128;
        }
        default: {
                return 0;
        }
        }
        return 0;
    }
    

    bool needsConfiguration(GDGameLayer layer)
    {
        return !this.bird(layer).configured;
    }
    

    void initial(GDGameLayer layer, string key, double value)
    {
        GDFlock.Bird bird = this.bird(layer);
        if ((bird.changed_jfield & GDFlock.settingMask(key)) == 0) {
            GDFlock.apply(bird, key, value);
        }
    }
    

    static void apply(GDFlock.Bird bird, string key, double value)
    {
        switch (key) {
        case "MaxSpeed": {
                bird.speed = Math.max(0, value);
                break;
        }
        case "MaxAcceleration": {
                bird.acceleration = Math.max(0, value);
                break;
        }
        case "AlignmentWeight": {
                bird.alignment = value;
                break;
        }
        case "SeparationWeight": {
                bird.separation = value;
                break;
        }
        case "CohesionWeight": {
                bird.cohesion = value;
                break;
        }
        case "AlignmentRadius": {
                bird.alignmentRadius = Math.max(0, value);
                break;
        }
        case "SeparationRadius": {
                bird.separationRadius = Math.max(0, value);
                break;
        }
        case "CohesionRadius": {
                bird.cohesionRadius = Math.max(0, value);
                break;
        }
        default: break;
        }
    }
    

    void seek(GDGameLayer layer, GDGameLayer target, double weight)
    {
        this.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight);
    }
    

    void seek(GDGameLayer layer, double x, double y, double weight)
    {
        this.bird(layer).point(x - cast(double) (layer.gdObject.CenterX()), y - cast(double) (layer.gdObject.CenterY()), weight);
    }
    

    void avoid(GDGameLayer layer, double x, double y, double radius, double weight)
    {
        GDFlock.Bird bird = this.bird(layer);
        double speed = Math.hypot(bird.vx, bird.vy);
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        double dx = x - cast(double) (layer.gdObject.CenterX());
        double dy = y - cast(double) (layer.gdObject.CenterY());
        double distance = (bird.vy * dx - bird.vx * dy) / speed;
        if (distance > 0.0 && distance < radius) {
            bird.point(-dy, dx, weight);
        } else if (distance < 0.0 && distance > -radius) {
            bird.point(dy, -dx, weight);
        }
    }
    

    void step(BasicArrayList layers, long frame, long elapsed, bool rotate)
    {
        if (this.stepped.containsKey(layers) && (jcast!(Long)(this.stepped.get(layers))).longValue() == frame) {
            return;
        }
        this.stepped.put(layers, Long.valueOf(frame));
        int size = layers.size();
        if (cast(int) this.birds.length < size) {
            this.birds = jnewArray!(GDFlock.Bird[])(size);
        }
        for (int i = 0; i < size; i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            GDFlock.Bird bird = this.bird(layer);
            if (layer.getXP() != Math.round(bird.x)) {
                bird.x = layer.getXP();
            }
            if (layer.getYP() != Math.round(bird.y)) {
                bird.y = layer.getYP();
            }
            bird.rotate = rotate;
            bird.configured = true;
            this.birds[i] = bird;
        }
        for (int i = 0; i < size; i++) {
            this.birds[i].steer(this.birds, size);
        }
        double seconds = Math.max(0, elapsed) * 0.001;
        for (int i = 0; i < size; i++) {
            this.birds[i].move(jcast!(GDGameLayer)(layers.get(i)), seconds);
        }
    }
    

    void remove(GDGameLayer layer)
    {
        this.flock.remove(layer);
    }
    

    void clear()
    {
        this.flock.clear();
        this.stepped.clear();
        this.birds = jnewArray!(GDFlock.Bird[])(0);
    }

    static final class Bird : JObjectBase
    {
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        double vx = 0; alias vx_jfield = vx;
        double vy = 0; alias vy_jfield = vy;
        double ax = 0; alias ax_jfield = ax;
        double ay = 0; alias ay_jfield = ay;
        double requestX = 0; alias requestX_jfield = requestX;
        double requestY = 0; alias requestY_jfield = requestY;
        double speed = 360.0; alias speed_jfield = speed;
        double acceleration = 360.0; alias acceleration_jfield = acceleration;
        double cohesion = 1.0; alias cohesion_jfield = cohesion;
        double separation = 10.0; alias separation_jfield = separation;
        double alignment = 1.0; alias alignment_jfield = alignment;
        double cohesionRadius = 64.0; alias cohesionRadius_jfield = cohesionRadius;
        double separationRadius = 32.0; alias separationRadius_jfield = separationRadius;
        double alignmentRadius = 48.0; alias alignmentRadius_jfield = alignmentRadius;
        bool rotate = true; alias rotate_jfield = rotate;
        bool configured; alias configured_jfield = configured;
        int changed; alias changed_jfield = changed;
        

        void point(double dx, double dy, double weight)
        {
            double length = Math.hypot(dx, dy);
            if (length > 0.0) {
                this.requestX += weight * dx / length;
                this.requestY += weight * dy / length;
            }
        }
        

        void steer(GDFlock.Bird[] neighbors, int size)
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
                GDFlock.Bird other = neighbors[i];
                if (other is this) {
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
            double desired = Math.hypot(this.requestX, this.requestY);
            double factor = (desired > 0.0 ? this.speed / desired : 0);
            this.ax = this.requestX * factor - this.vx;
            this.ay = this.requestY * factor - this.vy;
            double length = Math.hypot(this.ax, this.ay);
            if (length > this.acceleration) {
                this.ax *= this.acceleration / length;
                this.ay *= this.acceleration / length;
            }
            this.requestX = 0.0;
            this.requestY = 0.0;
        }
        

        void move(GDGameLayer layer, double seconds)
        {
            double oldX = this.vx;
            double oldY = this.vy;
            this.vx += this.ax * seconds;
            this.vy += this.ay * seconds;
            double length = Math.hypot(this.vx, this.vy);
            if (length > this.speed) {
                this.vx *= this.speed / length;
                this.vy *= this.speed / length;
            }
            this.x += (oldX + this.vx) * seconds * 0.5;
            this.y += (oldY + this.vy) * seconds * 0.5;
            GDObject anyType = layer.gdObject;
            anyType.setX(jprim!(int)(Math.round(this.x)));
            anyType.setY(jprim!(int)(Math.round(this.y)));
            if (this.rotate && length > 0.0) {
                short heading = jprim!(short)(Math.floorMod(jprim!(int)(Math.round(Math.toDegrees(Math.atan2(this.vy, this.vx)))), 360));
                if (cast(int) layer.worldImage.length > 0) {
                    anyType.setAngle(heading);
                } else {
                    anyType.setAngle(heading, layer);
                }
            }
            layer.updatePosition();
        }
    }
}

