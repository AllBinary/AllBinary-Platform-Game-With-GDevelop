// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using Random = java.util.Random;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// Software particles in scene coordinates. Active particles occupy the start of the array. 
public class GDParticleEmitter
{
    public class Particle
    {
        public double x = 0.0;
        public double y = 0.0;
        public double vx = 0.0;
        public double vy = 0.0;
        public double age = 0.0;
        public double life = 0.0;
        public double spin = 0.0;
        public double bearing = 0.0;
    }
    private readonly Particle[] particles;
    private readonly Random random = new Random();
    private int count = 0;
    private int remaining;
    private double credit = 0.0;
    private readonly double flow;
    private readonly bool autoDestroy;
    private readonly double radius;
    private readonly double angle;
    private readonly double arc;
    private readonly double force;
    private readonly double forceRange;
    private readonly double lifetime;
    private readonly double lifeRange;
    private readonly double gravityX;
    private readonly double gravityY;
    private readonly int[] start;
    private readonly int[] end;
    private readonly bool additive;
    private readonly bool line;
    private readonly double width;
    private readonly double height;
    private readonly double initialSize;
    private readonly double sizeChange;
    private int[] texture = new int[] { -1 };
    private int textureWidth = 1;
    private int textureHeight = 1;
    private int[] pixels = new int[0];
    public GDParticleEmitter(int capacity, int tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int[] start, int[] end, bool additive, bool line, double width, double height, double initialSize, double finalSize, string resource)
    {
        this.particles = new Particle[Math.Max(1, capacity)];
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
        if (!line && !(resource.Length == 0)) {
            Image image = GDWorldImage.load(resource);
            this.textureWidth = image.getWidth();
            this.textureHeight = image.getHeight();
            this.texture = new int[this.textureWidth * this.textureHeight];
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
    }

    private bool disk = false;
    private double minSpin = 0.0;
    private double spinRange = 0.0;
    public virtual void configureRendering(bool disk, double minSpin, double maxSpin)
    {
        this.disk = disk;
        this.minSpin = ((minSpin) * 0.017453292519943295);
        this.spinRange = ((maxSpin - minSpin) * 0.017453292519943295);
    }

    public virtual int size()
    {
        return this.count;
    }

    private void emit()
    {
        if (this.particles[this.count] == null) {
            this.particles[this.count] = new Particle();
        }
        Particle particle = this.particles[this.count++];
        double direction = ((this.angle + this.arc * this.random.nextDouble()) * 0.017453292519943295);
        double speed = this.force + this.forceRange * this.random.nextDouble();
        double distance = this.radius * Math.Sqrt(this.random.nextDouble());
        double bearing = this.random.nextDouble() * 2 * Math.PI;
        particle.x = distance * Math.Cos(bearing);
        particle.y = distance * Math.Sin(bearing);
        particle.vx = speed * Math.Cos(direction);
        particle.vy = speed * Math.Sin(direction);
        particle.age = 0;
        particle.spin = this.minSpin + this.spinRange * this.random.nextDouble();
        particle.bearing = direction;
        particle.life = Math.Max(0.001, this.lifetime + this.lifeRange * this.random.nextDouble());
        if (this.remaining > 0) {
            this.remaining--;
        }
    }

    public virtual bool step(long elapsed)
    {
        double seconds = ((double) elapsed) * 0.001;
        for (int i_swtLocal0 = this.count - 1; i_swtLocal0 >= 0; i_swtLocal0--) {
            Particle particle = this.particles[i_swtLocal0];
            JavaOps.addSet(ref particle.age, seconds);
            if (particle.age >= particle.life) {
                this.particles[i_swtLocal0] = this.particles[--this.count];
                this.particles[this.count] = particle;
                continue;
            }
            particle.x += (particle.vx + this.gravityX * seconds * 0.5) * seconds;
            particle.y += (particle.vy + this.gravityY * seconds * 0.5) * seconds;
            JavaOps.addSet(ref particle.vx, this.gravityX * seconds);
            JavaOps.addSet(ref particle.vy, this.gravityY * seconds);
        }
        this.credit += (this.flow < 0.0 ? this.particles.Length : this.flow * seconds);
        int requested = ((int) this.credit);
        this.credit -= requested;
        for (int i_swtLocal1 = 0; i_swtLocal1 < requested && this.remaining != 0 && this.count < this.particles.Length; i_swtLocal1++) {
            this.emit();
        }
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }

    private int channel(int index, double t)
    {
        return Math.Max(0, Math.Min(255, ((int) (((double) this.start[index]) + ((double) (this.end[index] - this.start[index])) * t))));
    }

    private void blend(int index, int alpha, int red, int green, int blue)
    {
        if (alpha == 0) {
            return;
        }
        int previous = this.pixels[index];
        int weight = (this.additive ? 255 : 255 - alpha);
        int a = Math.Min(255, alpha + (previous >>> 24) * weight / 255);
        int r = Math.Min(255, (red * alpha + ((previous >>> 16) & 255) * weight) / 255);
        int g = Math.Min(255, (green * alpha + ((previous >>> 8) & 255) * weight) / 255);
        int b = Math.Min(255, (blue * alpha + (previous & 255) * weight) / 255);
        this.pixels[index] = (a << 24) | (r << 16) | (g << 8) | b;
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        if (this.count == 0) {
            return;
        }
        int left = int.MaxValue;
        int top = int.MaxValue;
        int right = int.MinValue;
        int bottom = int.MinValue;
        int pad = 2 + ((int) Math.Ceiling((this.width + this.height) * Math.Max(this.initialSize, this.initialSize + this.sizeChange)));
        for (int i_swtLocal2 = 0; i_swtLocal2 < this.count; i_swtLocal2++) {
            Particle p_swtLocal5 = this.particles[i_swtLocal2];
            left = Math.Min(left, ((int) p_swtLocal5.x) - pad);
            right = Math.Max(right, ((int) p_swtLocal5.x) + pad);
            top = Math.Min(top, ((int) p_swtLocal5.y) - pad);
            bottom = Math.Max(bottom, ((int) p_swtLocal5.y) + pad);
        }
        left = Math.Max(left, graphics.getClipX() - x);
        top = Math.Max(top, graphics.getClipY() - y);
        right = Math.Min(right, graphics.getClipX() + graphics.getClipWidth() - x);
        bottom = Math.Min(bottom, graphics.getClipY() + graphics.getClipHeight() - y);
        int stride = right - left;
        int rows = bottom - top;
        if (stride <= 0 || rows <= 0) {
            return;
        }
        int length = stride * rows;
        if (this.pixels.Length < length) {
            this.pixels = new int[length + length / 4];
        }
        Arrays.fill(this.pixels, 0, length, 0);
        for (int i_swtLocal3 = 0; i_swtLocal3 < this.count; i_swtLocal3++) {
            Particle p_swtLocal6 = this.particles[i_swtLocal3];
            double t = JavaOps.div(p_swtLocal6.age, p_swtLocal6.life);
            int alpha_swtLocal7 = this.channel(3, t);
            int red = this.channel(0, t);
            int green = this.channel(1, t);
            int blue = this.channel(2, t);
            double scale = this.initialSize + t * this.sizeChange;
            int w = Math.Max(1, ((int) global::java.lang.JavaMath.round(this.width * scale)));
            int h = Math.Max(1, ((int) global::java.lang.JavaMath.round(this.height * scale)));
            int cx = ((int) global::java.lang.JavaMath.round(p_swtLocal6.x)) - left;
            int cy = ((int) global::java.lang.JavaMath.round(p_swtLocal6.y)) - top;
            if (this.disk) {
                for (int dy_swtLocal26 = Math.Max(-w, -cy); dy_swtLocal26 <= Math.Min(w, rows - 1 - cy); dy_swtLocal26++) {
                    int extent = ((int) Math.Sqrt(((double) w) * ((double) w) - ((double) dy_swtLocal26) * ((double) dy_swtLocal26)));
                    for (int dx_swtLocal24 = Math.Max(-extent, -cx); dx_swtLocal24 <= Math.Min(extent, stride - 1 - cx); dx_swtLocal24++) {
                        this.blend((cy + dy_swtLocal26) * stride + cx + dx_swtLocal24, alpha_swtLocal7, red, green, blue);
                    }
                }
            } else if (this.line) {
                double direction = (p_swtLocal6.spin == 0 && (p_swtLocal6.vx != 0 || p_swtLocal6.vy != 0) ? Math.Atan2(p_swtLocal6.vy, p_swtLocal6.vx) : JavaOps.plus(p_swtLocal6.bearing, p_swtLocal6.age * p_swtLocal6.spin));
                double cos_swtLocal20 = Math.Cos(direction);
                double sin_swtLocal22 = Math.Sin(direction);
                for (int j = -w / 2; j < w - w / 2; j++) {
                    for (int k = -h / 2; k < h - h / 2; k++) {
                        int px_swtLocal16 = cx + ((int) global::java.lang.JavaMath.round(cos_swtLocal20 * ((double) j) - sin_swtLocal22 * ((double) k)));
                        int py_swtLocal11 = cy + ((int) global::java.lang.JavaMath.round(sin_swtLocal22 * ((double) j) + cos_swtLocal20 * ((double) k)));
                        if (px_swtLocal16 >= 0 && py_swtLocal11 >= 0 && px_swtLocal16 < stride && py_swtLocal11 < rows) {
                            this.blend(py_swtLocal11 * stride + px_swtLocal16, alpha_swtLocal7, red, green, blue);
                        }
                    }
                }
            } else if (p_swtLocal6.spin != 0) {
                double cos_swtLocal19 = Math.Cos(p_swtLocal6.age * p_swtLocal6.spin);
                double sin_swtLocal21 = Math.Sin(p_swtLocal6.age * p_swtLocal6.spin);
                int radius = ((int) Math.Ceiling(global::java.lang.JavaMath.hypot(w, h) / 2));
                for (int py_swtLocal10 = Math.Max(0, cy - radius); py_swtLocal10 < Math.Min(rows, cy + radius); py_swtLocal10++) {
                    for (int px_swtLocal15 = Math.Max(0, cx - radius); px_swtLocal15 < Math.Min(stride, cx + radius); px_swtLocal15++) {
                        double dx_swtLocal23 = ((double) (px_swtLocal15 - cx)) + 0.5;
                        double dy_swtLocal25 = ((double) (py_swtLocal10 - cy)) + 0.5;
                        int sx = ((int) Math.Floor((0.5 + (dx_swtLocal23 * cos_swtLocal19 + dy_swtLocal25 * sin_swtLocal21) / ((double) w)) * ((double) this.textureWidth)));
                        int sy_swtLocal13 = ((int) Math.Floor((0.5 + (dy_swtLocal25 * cos_swtLocal19 - dx_swtLocal23 * sin_swtLocal21) / ((double) h)) * ((double) this.textureHeight)));
                        if (sx < 0 || sy_swtLocal13 < 0 || sx >= this.textureWidth || sy_swtLocal13 >= this.textureHeight) {
                            continue;
                        }
                        int sample_swtLocal18 = this.texture[sy_swtLocal13 * this.textureWidth + sx];
                        this.blend(py_swtLocal10 * stride + px_swtLocal15, alpha_swtLocal7 * (sample_swtLocal18 >>> 24) / 255, red * ((sample_swtLocal18 >>> 16) & 255) / 255, green * ((sample_swtLocal18 >>> 8) & 255) / 255, blue * (sample_swtLocal18 & 255) / 255);
                    }
                }
            } else {
                int ox = cx - w / 2;
                int oy = cy - h / 2;
                for (int py_swtLocal9 = Math.Max(0, oy); py_swtLocal9 < Math.Min(rows, oy + h); py_swtLocal9++) {
                    int sy_swtLocal12 = JavaOps.div((py_swtLocal9 - oy) * this.textureHeight, h);
                    for (int px_swtLocal14 = Math.Max(0, ox); px_swtLocal14 < Math.Min(stride, ox + w); px_swtLocal14++) {
                        int sample_swtLocal17 = this.texture[sy_swtLocal12 * this.textureWidth + JavaOps.div((px_swtLocal14 - ox) * this.textureWidth, w)];
                        this.blend(py_swtLocal9 * stride + px_swtLocal14, alpha_swtLocal7 * (sample_swtLocal17 >>> 24) / 255, red * ((sample_swtLocal17 >>> 16) & 255) / 255, green * ((sample_swtLocal17 >>> 8) & 255) / 255, blue * (sample_swtLocal17 & 255) / 255);
                    }
                }
            }
        }
        for (int i_swtLocal4 = 0; i_swtLocal4 < length; i_swtLocal4++) {
            int pixel = this.pixels[i_swtLocal4];
            int alpha_swtLocal8 = pixel >>> 24;
            if (alpha_swtLocal8 > 0 && alpha_swtLocal8 < 255) {
                this.pixels[i_swtLocal4] = (alpha_swtLocal8 << 24) | ((JavaOps.div(((pixel >>> 16) & 255) * 255, alpha_swtLocal8)) << 16) | ((JavaOps.div(((pixel >>> 8) & 255) * 255, alpha_swtLocal8)) << 8) | (JavaOps.div((pixel & 255) * 255, alpha_swtLocal8));
            }
        }
        graphics.drawRGB(this.pixels, 0, stride, x + left, y + top, stride, rows, true);
    }

}

