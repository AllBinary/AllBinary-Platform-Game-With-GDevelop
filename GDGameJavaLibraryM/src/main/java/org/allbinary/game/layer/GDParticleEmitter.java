package org.allbinary.game.layer;

import java.util.Arrays;
import java.util.Random;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** Software particles in scene coordinates. Active particles occupy the start of the array. */
public final class GDParticleEmitter {
    private static final class Particle {
        double x;
        double y;
        double vx;
        double vy;
        double age;
        double life;
    }

    private final Particle[] particles;
    private final Random random = new Random();
    private int count;
    private int remaining;
    private double credit;
    private final double flow;
    private final boolean autoDestroy;
    private final double radius;
    private final double angle;
    private final double arc;
    private final double force;
    private final double forceRange;
    private final double lifetime;
    private final double lifeRange;
    private final double gravityX;
    private final double gravityY;
    private final int[] start;
    private final int[] end;
    private final boolean additive;
    private final boolean line;
    private final double width;
    private final double height;
    private final double initialSize;
    private final double sizeChange;
    private int[] texture = new int[]{-1};
    private int textureWidth = 1;
    private int textureHeight = 1;
    private int[] pixels = new int[0];

    public GDParticleEmitter(final int capacity, final int tank, final double flow, final boolean autoDestroy,
            final double radius, final double fromAngle, final double toAngle, final double minForce, final double maxForce,
            final double minLife, final double maxLife, final double gravityX, final double gravityY,
            final int[] start, final int[] end, final boolean additive, final boolean line, final double width,
            final double height, final double initialSize, final double finalSize, final String resource) throws Exception {
        this.particles = new Particle[Math.max(1, capacity)];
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
        if (!line && !resource.isEmpty()) {
            final Image image = Image.createImage("/" + resource);
            this.textureWidth = image.getWidth();
            this.textureHeight = image.getHeight();
            this.texture = new int[this.textureWidth * this.textureHeight];
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
    }

    public int size() { return this.count; }

    private void emit() {
        if (this.particles[this.count] == null) { this.particles[this.count] = new Particle(); }
        final Particle particle = this.particles[this.count++];
        final double direction = Math.toRadians(this.angle + this.arc * this.random.nextDouble());
        final double speed = this.force + this.forceRange * this.random.nextDouble();
        final double distance = this.radius * Math.sqrt(this.random.nextDouble());
        final double bearing = this.random.nextDouble() * 2 * Math.PI;
        particle.x = distance * Math.cos(bearing);
        particle.y = distance * Math.sin(bearing);
        particle.vx = speed * Math.cos(direction);
        particle.vy = speed * Math.sin(direction);
        particle.age = 0;
        particle.life = Math.max(0.001, this.lifetime + this.lifeRange * this.random.nextDouble());
        if (this.remaining > 0) { this.remaining--; }
    }

    public boolean step(final long elapsed) {
        final double seconds = elapsed * 0.001;
        for (int i = this.count - 1; i >= 0; i--) {
            final Particle particle = this.particles[i];
            particle.age += seconds;
            if (particle.age >= particle.life) {
                this.particles[i] = this.particles[--this.count];
                this.particles[this.count] = particle;
                continue;
            }
            particle.x += (particle.vx + this.gravityX * seconds * 0.5) * seconds;
            particle.y += (particle.vy + this.gravityY * seconds * 0.5) * seconds;
            particle.vx += this.gravityX * seconds;
            particle.vy += this.gravityY * seconds;
        }
        this.credit += this.flow < 0 ? this.particles.length : this.flow * seconds;
        final int requested = (int)this.credit;
        this.credit -= requested;
        for (int i = 0; i < requested && this.remaining != 0 && this.count < this.particles.length; i++) {
            this.emit();
        }
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }

    private int channel(final int index, final double t) {
        return Math.max(0,Math.min(255,(int)(this.start[index] + (this.end[index]-this.start[index])*t)));
    }

    private void blend(final int index, final int alpha, final int red, final int green, final int blue) {
        if (alpha == 0) { return; }
        final int previous = this.pixels[index];
        final int weight = this.additive ? 255 : 255-alpha;
        final int a = Math.min(255,alpha + (previous >>> 24)*weight/255);
        final int r = Math.min(255,(red*alpha + ((previous >>> 16)&255)*weight)/255);
        final int g = Math.min(255,(green*alpha + ((previous >>> 8)&255)*weight)/255);
        final int b = Math.min(255,(blue*alpha + (previous&255)*weight)/255);
        this.pixels[index] = (a<<24) | (r<<16) | (g<<8) | b;
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        if (this.count == 0) { return; }
        int left = Integer.MAX_VALUE;
        int top = Integer.MAX_VALUE;
        int right = Integer.MIN_VALUE;
        int bottom = Integer.MIN_VALUE;
        final int pad = 2 + (int)Math.ceil((this.width + this.height) * Math.max(this.initialSize,this.initialSize+this.sizeChange));
        for (int i = 0; i < this.count; i++) {
            final Particle p = this.particles[i];
            left = Math.min(left,(int)p.x - pad);
            right = Math.max(right,(int)p.x + pad);
            top = Math.min(top,(int)p.y - pad);
            bottom = Math.max(bottom,(int)p.y + pad);
        }
        left = Math.max(left,graphics.getClipX()-x);
        top = Math.max(top,graphics.getClipY()-y);
        right = Math.min(right,graphics.getClipX()+graphics.getClipWidth()-x);
        bottom = Math.min(bottom,graphics.getClipY()+graphics.getClipHeight()-y);
        final int stride = right-left;
        final int rows = bottom-top;
        if (stride <= 0 || rows <= 0) { return; }
        final int length = stride * rows;
        if (this.pixels.length < length) { this.pixels = new int[length + length/4]; }
        Arrays.fill(this.pixels,0,length,0);
        for (int i = 0; i < this.count; i++) {
            final Particle p = this.particles[i];
            final double t = p.age / p.life;
            final int alpha = this.channel(3,t);
            final int red = this.channel(0,t);
            final int green = this.channel(1,t);
            final int blue = this.channel(2,t);
            final double scale = this.initialSize + t * this.sizeChange;
            final int w = Math.max(1,(int)Math.round(this.width*scale));
            final int h = Math.max(1,(int)Math.round(this.height*scale));
            final int cx = (int)Math.round(p.x)-left;
            final int cy = (int)Math.round(p.y)-top;
            if (this.line) {
                final double speed = Math.max(0.001,Math.sqrt(p.vx*p.vx+p.vy*p.vy));
                for (int j = 0; j < h; j++) {
                    for (int k = -w/2; k < w-w/2; k++) {
                        final int px = cx - (int)Math.round((p.vx*j+p.vy*k)/speed);
                        final int py = cy - (int)Math.round((p.vy*j-p.vx*k)/speed);
                        if (px>=0 && py>=0 && px<stride && py<rows) { this.blend(py*stride+px,alpha,red,green,blue); }
                    }
                }
            } else {
                final int ox = cx-w/2;
                final int oy = cy-h/2;
                for (int py = Math.max(0,oy); py < Math.min(rows,oy+h); py++) {
                    final int sy = (py-oy)*this.textureHeight/h;
                    for (int px = Math.max(0,ox); px < Math.min(stride,ox+w); px++) {
                        final int sample = this.texture[sy*this.textureWidth + (px-ox)*this.textureWidth/w];
                        this.blend(py*stride+px,alpha*(sample>>>24)/255,red*((sample>>>16)&255)/255,
                                green*((sample>>>8)&255)/255,blue*(sample&255)/255);
                    }
                }
            }
        }
        for (int i = 0; i < length; i++) {
            final int pixel = this.pixels[i];
            final int alpha = pixel >>> 24;
            if (alpha > 0 && alpha < 255) {
                this.pixels[i] = (alpha<<24) | ((((pixel>>>16)&255)*255/alpha)<<16)
                        | ((((pixel>>>8)&255)*255/alpha)<<8) | ((pixel&255)*255/alpha);
            }
        }
        graphics.drawRGB(this.pixels,0,stride,x+left,y+top,stride,rows,true);
    }
}
