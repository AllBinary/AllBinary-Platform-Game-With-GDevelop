// Generated Code Do Not Modify
module org_allbinary_game_layer_GDParticleEmitter;

import jall;
static import java_util_Arrays;
static import java_util_Random;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;

//Software particles in scene coordinates. Active particles occupy the start of the array.
final class GDParticleEmitter : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias Random = java_util_Random.Random;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private GDParticleEmitter.Particle[] particles; alias particles_jfield = particles;
    private Random random; alias random_jfield = random;
    private int count; alias count_jfield = count;
    private int remaining; alias remaining_jfield = remaining;
    private double credit = 0; alias credit_jfield = credit;
    private double flow = 0; alias flow_jfield = flow;
    private bool autoDestroy; alias autoDestroy_jfield = autoDestroy;
    private double radius = 0; alias radius_jfield = radius;
    private double angle = 0; alias angle_jfield = angle;
    private double arc = 0; alias arc_jfield = arc;
    private double force = 0; alias force_jfield = force;
    private double forceRange = 0; alias forceRange_jfield = forceRange;
    private double lifetime = 0; alias lifetime_jfield = lifetime;
    private double lifeRange = 0; alias lifeRange_jfield = lifeRange;
    private double gravityX = 0; alias gravityX_jfield = gravityX;
    private double gravityY = 0; alias gravityY_jfield = gravityY;
    private int[] start; alias start_jfield = start;
    private int[] end; alias end_jfield = end;
    private bool additive; alias additive_jfield = additive;
    private bool line; alias line_jfield = line;
    private double width = 0; alias width_jfield = width;
    private double height = 0; alias height_jfield = height;
    private double initialSize = 0; alias initialSize_jfield = initialSize;
    private double sizeChange = 0; alias sizeChange_jfield = sizeChange;
    private int[] texture; alias texture_jfield = texture;
    private int textureWidth = 1; alias textureWidth_jfield = textureWidth;
    private int textureHeight = 1; alias textureHeight_jfield = textureHeight;
    private int[] pixels; alias pixels_jfield = pixels;
    private bool disk; alias disk_jfield = disk;
    private double minSpin = 0; alias minSpin_jfield = minSpin;
    private double spinRange = 0; alias spinRange_jfield = spinRange;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDParticleEmitter()
{
    this.random = new Random();
    this.texture = jtyped(cast(int[])[-1]);
    this.pixels = jnewArray!(int[])(0);
}
    

    this(int capacity, int tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int[] start, int[] end, bool additive, bool line, double width, double height, double initialSize, double finalSize, string resource)
    {
        this.jfields_GDParticleEmitter();
        this.particles = jnewArray!(GDParticleEmitter.Particle[])(Math.max(1, capacity));
        this.flow = flow;
        this.autoDestroy = autoDestroy;
        this.radius = radius;
        this.angle = fromAngle;
        this.arc = toAngle - fromAngle;
        this.force = minForce;
        this.forceRange = maxForce - minForce;
        this.lifetime = minLife;
        this.lifeRange = maxLife - minLife;
        this.gravityX = gravityX;
        this.gravityY = gravityY;
        this.start = start;
        this.end = end;
        this.additive = additive;
        this.line = line;
        this.width = width;
        this.height = height;
        this.initialSize = initialSize * 0.01;
        this.sizeChange = (finalSize - initialSize) * 0.01;
        if (!line && !jstring_isEmpty(resource)) {
            Image image = GDWorldImage.load(resource);
            this.textureWidth = image.getWidth();
            this.textureHeight = image.getHeight();
            this.texture = jnewArray!(int[])(this.textureWidth * this.textureHeight);
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
    }
    

    void configureRendering(bool disk, double minSpin, double maxSpin)
    {
        this.disk = disk;
        this.minSpin = Math.toRadians(minSpin);
        this.spinRange = Math.toRadians(maxSpin - minSpin);
    }
    

    int size()
    {
        return this.count;
    }
    

    private void emit()
    {
        if (this.particles[this.count] is null) {
            this.particles[this.count] = new GDParticleEmitter.Particle();
        }
        GDParticleEmitter.Particle particle = this.particles[this.count++];
        double direction = Math.toRadians(this.angle + this.arc * this.random.nextDouble());
        double speed = this.force + this.forceRange * this.random.nextDouble();
        double distance = this.radius * Math.sqrt(this.random.nextDouble());
        double bearing = this.random.nextDouble() * 2.0 * Math.PI;
        particle.x = distance * Math.cos(bearing);
        particle.y = distance * Math.sin(bearing);
        particle.vx = speed * Math.cos(direction);
        particle.vy = speed * Math.sin(direction);
        particle.age = 0;
        particle.spin = this.minSpin + this.spinRange * this.random.nextDouble();
        particle.bearing = direction;
        particle.life = Math.max(0.001, this.lifetime + this.lifeRange * this.random.nextDouble());
        if (this.remaining > 0) {
            this.remaining--;
        }
    }
    

    bool step(long elapsed)
    {
        double seconds = cast(double) (elapsed) * 0.001;
        for (int i = this.count - 1; i >= 0; i--) {
            GDParticleEmitter.Particle particle = this.particles[i];
            jop!"+"(particle.age, seconds);
            if (particle.age >= particle.life) {
                this.particles[i] = this.particles[--this.count];
                this.particles[this.count] = particle;
                continue;
            }
            jop!"+"(particle.x, (particle.vx + this.gravityX * seconds * 0.5) * seconds);
            jop!"+"(particle.y, (particle.vy + this.gravityY * seconds * 0.5) * seconds);
            jop!"+"(particle.vx, this.gravityX * seconds);
            jop!"+"(particle.vy, this.gravityY * seconds);
        }
        this.credit += (this.flow < 0.0 ? cast(int) this.particles.length : this.flow * seconds);
        int requested = jdoubleToInt(this.credit);
        this.credit -= requested;
        for (int i = 0; i < requested && this.remaining != 0 && this.count < cast(int) this.particles.length; i++) {
            this.emit();
        }
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }
    

    private int channel(int index, double t)
    {
        return Math.max(0, Math.min(255, jdoubleToInt((cast(double) (this.start[index]) + cast(double) ((this.end[index] - this.start[index])) * t))));
    }
    

    private void blend(int index, int alpha, int red, int green, int blue)
    {
        if (alpha == 0) {
            return;
        }
        int previous = this.pixels[index];
        int weight = (this.additive ? 255 : 255 - alpha);
        int a = Math.min(255, alpha + (previous >>> 24) * weight / 255);
        int r = Math.min(255, (red * alpha + ((previous >>> 16) & 255) * weight) / 255);
        int g = Math.min(255, (green * alpha + ((previous >>> 8) & 255) * weight) / 255);
        int b = Math.min(255, (blue * alpha + (previous & 255) * weight) / 255);
        this.pixels[index] = (a << 24) | (r << 16) | (g << 8) | b;
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        if (this.count == 0) {
            return;
        }
        int left = Integer.MAX_VALUE;
        int top = Integer.MAX_VALUE;
        int right = Integer.MIN_VALUE;
        int bottom = Integer.MIN_VALUE;
        int pad = 2 + jdoubleToInt(Math.ceil((this.width + this.height) * Math.max(this.initialSize, this.initialSize + this.sizeChange)));
        for (int i = 0; i < this.count; i++) {
            GDParticleEmitter.Particle p = this.particles[i];
            left = Math.min(left, jprim!(int)(p.x) - pad);
            right = Math.max(right, jprim!(int)(p.x) + pad);
            top = Math.min(top, jprim!(int)(p.y) - pad);
            bottom = Math.max(bottom, jprim!(int)(p.y) + pad);
        }
        left = Math.max(left, graphics.getClipX() - x);
        top = Math.max(top, graphics.getClipY() - y);
        right = Math.min(right, graphics.getClipX() + graphics.getClipWidth() - x);
        bottom = Math.min(bottom, graphics.getClipY() + graphics.getClipHeight() - y);
        int stride = right - left;
        int rows = bottom - top;
        if (stride <= 0 || rows <= 0) {
            return;
        }
        int length = stride * rows;
        if (cast(int) this.pixels.length < length) {
            this.pixels = jnewArray!(int[])(length + length / 4);
        }
        Arrays.fill(this.pixels, 0, length, 0);
        for (int i = 0; i < this.count; i++) {
            GDParticleEmitter.Particle p = this.particles[i];
            double t = jdiv(p.age, p.life);
            int alpha = this.channel(3, t);
            int red = this.channel(0, t);
            int green = this.channel(1, t);
            int blue = this.channel(2, t);
            double scale = this.initialSize + t * this.sizeChange;
            int w = Math.max(1, jprim!(int)(Math.round(this.width * scale)));
            int h = Math.max(1, jprim!(int)(Math.round(this.height * scale)));
            int cx = jprim!(int)(Math.round(p.x)) - left;
            int cy = jprim!(int)(Math.round(p.y)) - top;
            if (this.disk) {
                for (int dy = Math.max(-w, -cy); dy <= Math.min(w, rows - 1 - cy); dy++) {
                    int extent = jdoubleToInt(Math.sqrt(cast(double) (w) * cast(double) (w) - cast(double) (dy) * cast(double) (dy)));
                    for (int dx = Math.max(-extent, -cx); dx <= Math.min(extent, stride - 1 - cx); dx++) {
                        this.blend((cy + dy) * stride + cx + dx, alpha, red, green, blue);
                    }
                }
            } else if (this.line) {
                double direction = (p.spin == 0 && (p.vx != 0 || p.vy != 0) ? Math.atan2(p.vy, p.vx) : p.bearing + p.age * p.spin);
                double cos = Math.cos(direction);
                double sin = Math.sin(direction);
                for (int j = -w / 2; j < w - w / 2; j++) {
                    for (int k = -h / 2; k < h - h / 2; k++) {
                        int px = cx + jprim!(int)(Math.round(cos * cast(double) (j) - sin * cast(double) (k)));
                        int py = cy + jprim!(int)(Math.round(sin * cast(double) (j) + cos * cast(double) (k)));
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend(py * stride + px, alpha, red, green, blue);
                        }
                    }
                }
            } else if (p.spin != 0) {
                double cos = Math.cos(p.age * p.spin);
                double sin = Math.sin(p.age * p.spin);
                int radius = jdoubleToInt(Math.ceil(Math.hypot(w, h) / 2.0));
                for (int py = Math.max(0, cy - radius); py < Math.min(rows, cy + radius); py++) {
                    for (int px = Math.max(0, cx - radius); px < Math.min(stride, cx + radius); px++) {
                        double dx = cast(double) (px - cx) + 0.5;
                        double dy = cast(double) (py - cy) + 0.5;
                        int sx = jdoubleToInt(Math.floor((0.5 + (dx * cos + dy * sin) / cast(double) (w)) * cast(double) (this.textureWidth)));
                        int sy = jdoubleToInt(Math.floor((0.5 + (dy * cos - dx * sin) / cast(double) (h)) * cast(double) (this.textureHeight)));
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth || sy >= this.textureHeight) {
                            continue;
                        }
                        int sample = this.texture[sy * this.textureWidth + sx];
                        this.blend(py * stride + px, alpha * (sample >>> 24) / 255, red * ((sample >>> 16) & 255) / 255, green * ((sample >>> 8) & 255) / 255, blue * (sample & 255) / 255);
                    }
                }
            } else {
                int ox = cx - w / 2;
                int oy = cy - h / 2;
                for (int py = Math.max(0, oy); py < Math.min(rows, oy + h); py++) {
                    int sy = jdiv((py - oy) * this.textureHeight, h);
                    for (int px = Math.max(0, ox); px < Math.min(stride, ox + w); px++) {
                        int sample = this.texture[sy * this.textureWidth + jdiv((px - ox) * this.textureWidth, w)];
                        this.blend(py * stride + px, alpha * (sample >>> 24) / 255, red * ((sample >>> 16) & 255) / 255, green * ((sample >>> 8) & 255) / 255, blue * (sample & 255) / 255);
                    }
                }
            }
        }
        for (int i = 0; i < length; i++) {
            int pixel = this.pixels[i];
            int alpha = pixel >>> 24;
            if (alpha > 0 && alpha < 255) {
                this.pixels[i] = (alpha << 24) | ((jdiv(((pixel >>> 16) & 255) * 255, alpha)) << 16) | ((jdiv(((pixel >>> 8) & 255) * 255, alpha)) << 8) | (jdiv((pixel & 255) * 255, alpha));
            }
        }
        graphics.drawRGB(this.pixels, 0, stride, x + left, y + top, stride, rows, true);
    }

    static final class Particle : JObjectBase
    {
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        double vx = 0; alias vx_jfield = vx;
        double vy = 0; alias vy_jfield = vy;
        double age = 0; alias age_jfield = age;
        double life = 0; alias life_jfield = life;
        double spin = 0; alias spin_jfield = spin;
        double bearing = 0; alias bearing_jfield = bearing;
    }
}

