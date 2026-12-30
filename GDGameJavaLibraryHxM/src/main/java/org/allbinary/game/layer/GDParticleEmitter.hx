// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.Arrays;
import jre.util.Random;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
using StringTools;
using jre.lang.JavaStringMethods;

// Software particles in scene coordinates. Active particles occupy the start of the array. 
@:allow(org.allbinary.game.layer) class GDParticleEmitter {
    private final particles : haxe.ds.Vector<GDParticleEmitter_Particle>;
    private final random : Random = new Random();
    private var count : Int = 0;
    private var remaining : Int;
    private var credit : Float = 0.0;
    private final flow : Float;
    private final autoDestroy : Bool;
    private final radius : Float;
    private final angle : Float;
    private final arc : Float;
    private final force : Float;
    private final forceRange : Float;
    private final lifetime : Float;
    private final lifeRange : Float;
    private final gravityX : Float;
    private final gravityY : Float;
    private final start : haxe.ds.Vector<Int>;
    private final end : haxe.ds.Vector<Int>;
    private final additive : Bool;
    private final line : Bool;
    private final width : Float;
    private final height : Float;
    private final initialSize : Float;
    private final sizeChange : Float;
    private var texture : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy(([-1] : Array<Int>));
    private var textureWidth : Int = 1;
    private var textureHeight : Int = 1;
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function new(capacity : Int, tank : Int, flow : Float, autoDestroy : Bool, radius : Float, fromAngle : Float, toAngle : Float, minForce : Float, maxForce : Float, minLife : Float, maxLife : Float, gravityX : Float, gravityY : Float, start : haxe.ds.Vector<Int>, end : haxe.ds.Vector<Int>, additive : Bool, line : Bool, width : Float, height : Float, initialSize : Float, finalSize : Float, resource : String) {
        this.particles = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.toInt(jre.lang.JavaMath.imax(1, capacity))) null]);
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
        if (!line && !(resource.length == 0)) {
            final image : Image = GDWorldImage.load(resource);
            this.textureWidth = image.getWidth();
            this.textureHeight = image.getHeight();
            this.texture = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.textureWidth * this.textureHeight) 0]);
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
    }

    private var disk : Bool = false;
    private var minSpin : Float = 0.0;
    private var spinRange : Float = 0.0;
    public function configureRendering(disk : Bool, minSpin : Float, maxSpin : Float) : Void {
        this.disk = disk;
        this.minSpin = ((minSpin) * Math.PI / 180);
        this.spinRange = ((maxSpin - minSpin) * Math.PI / 180);
    }

    public function size() : Int {
        return this.count;
    }

    private function emit() : Void {
        if (this.particles[this.count] == null) {
            this.particles[this.count] = new GDParticleEmitter_Particle();
        }
        final particle : GDParticleEmitter_Particle = this.particles[this.count++];
        final direction : Float = ((this.angle + this.arc* jre.lang.JavaNumber.toFloat(this.random.nextDouble())) * Math.PI / 180);
        final speed : Float = this.force + this.forceRange* jre.lang.JavaNumber.toFloat(this.random.nextDouble());
        final distance : Float = this.radius * Math.sqrt(this.random.nextDouble());
        final bearing : Float = this.random.nextDouble() * 2 * Math.PI;
        particle.x = distance * Math.cos(bearing);
        particle.y = distance * Math.sin(bearing);
        particle.vx = speed * Math.cos(direction);
        particle.vy = speed * Math.sin(direction);
        particle.age = 0;
        particle.spin = this.minSpin + this.spinRange* jre.lang.JavaNumber.toFloat(this.random.nextDouble());
        particle.bearing = direction;
        particle.life = jre.lang.JavaMath.dmax(0.001, this.lifetime + this.lifeRange* jre.lang.JavaNumber.toFloat(this.random.nextDouble()));
        if (this.remaining > 0) {
            this.remaining--;
        }
    }

    public function step(elapsed : haxe.Int64) : Bool {
        final seconds : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) *0.001;
        {
            var i : Int = this.count - 1;
            while (i >= 0) {
                // continue skips the update below
            final particle : GDParticleEmitter_Particle = this.particles[i];
            jre.lang.JavaField.op(particle.age += seconds);
            if (particle.age >= particle.life) {
                { var jta_N69901 = this.particles; var jti_N69901 : Int = i; jta_N69901[jti_N69901] = this.particles[--this.count]; };
                this.particles[this.count] = particle;
                { i--; continue; }
            }
            jre.lang.JavaField.op(particle.x += (particle.vx + this.gravityX * seconds * 0.5) * seconds);
            jre.lang.JavaField.op(particle.y += (particle.vy + this.gravityY * seconds * 0.5) * seconds);
            jre.lang.JavaField.op(particle.vx += this.gravityX * seconds);
            jre.lang.JavaField.op(particle.vy += this.gravityY * seconds);
                i--;
            }
        }
        this.credit += (this.flow < 0.0 ? this.particles.length : this.flow * seconds);
        final requested : Int = jre.lang.JavaMath.d2i(this.credit);
        this.credit -= requested;
        {
            var i : Int = 0;
            while (i < requested && this.remaining != 0 && this.count < this.particles.length) {
            this.emit();
                i++;
            }
        }
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }

    private function channel(index : Int, t : Float) : Int {
        return jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, jre.lang.JavaMath.d2i((this.start[index] + (this.end[index] - this.start[index]) * t))));
    }

    private function blend(index : Int, alpha : Int, red : Int, green : Int, blue : Int) : Void {
        if (alpha == 0) {
            return;
        }
        final previous : Int = this.pixels[index];
        final weight : Int = (this.additive ? 255 : 255 - alpha);
        final a : Int = jre.lang.JavaMath.imin(255, alpha + Std.int((previous >>> 24) * weight / 255));
        final r : Int = jre.lang.JavaMath.imin(255, Std.int((red * alpha + ((previous >>> 16) & 255) * weight) / 255));
        final g : Int = jre.lang.JavaMath.imin(255, Std.int((green * alpha + ((previous >>> 8) & 255) * weight) / 255));
        final b : Int = jre.lang.JavaMath.imin(255, Std.int((blue * alpha + (previous & 255) * weight) / 255));
        this.pixels[index] = (a << 24) | (r << 16) | (g << 8) | b;
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        if (this.count == 0) {
            return;
        }
        var left : Int = Integer.MAX_VALUE;
        var top : Int = Integer.MAX_VALUE;
        var right : Int = Integer.MIN_VALUE;
        var bottom : Int = Integer.MIN_VALUE;
        final pad : Int = 2 + jre.lang.JavaMath.d2i(Math.fceil(cast ((this.width + this.height) * jre.lang.JavaMath.dmax(this.initialSize, this.initialSize + this.sizeChange))));
        for (i in 0...this.count) {
            final p : GDParticleEmitter_Particle = this.particles[i];
            left = jre.lang.JavaMath.imin(left, jre.lang.JavaNumber.toInt(p.x) - pad);
            right = jre.lang.JavaMath.imax(right, jre.lang.JavaNumber.toInt(p.x) + pad);
            top = jre.lang.JavaMath.imin(top, jre.lang.JavaNumber.toInt(p.y) - pad);
            bottom = jre.lang.JavaMath.imax(bottom, jre.lang.JavaNumber.toInt(p.y) + pad);
        }
        left = jre.lang.JavaMath.max(left, graphics.getClipX() - x);
        top = jre.lang.JavaMath.max(top, graphics.getClipY() - y);
        right = jre.lang.JavaMath.min(right, graphics.getClipX() + graphics.getClipWidth() - x);
        bottom = jre.lang.JavaMath.min(bottom, graphics.getClipY() + graphics.getClipHeight() - y);
        final stride : Int = right - left;
        final rows : Int = bottom - top;
        if (stride <= 0 || rows <= 0) {
            return;
        }
        final length : Int = stride * rows;
        if (this.pixels.length < length) {
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...length + Std.int(length / 4)) 0]);
        }
        Arrays.fill(this.pixels, 0, length, 0);
        for (i in 0...this.count) {
            final p : GDParticleEmitter_Particle = this.particles[i];
            final t : Float = jre.lang.JavaNumber.divide(p.age, p.life);
            final alpha : Int = this.channel(3, t);
            final red : Int = this.channel(0, t);
            final green : Int = this.channel(1, t);
            final blue : Int = this.channel(2, t);
            final scale : Float = this.initialSize + t * this.sizeChange;
            final w : Int = jre.lang.JavaMath.imax(1, (jre.lang.JavaMath.roundD(this.width * scale)).low);
            final h : Int = jre.lang.JavaMath.imax(1, (jre.lang.JavaMath.roundD(this.height * scale)).low);
            final cx : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(p.x)) - left;
            final cy : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(p.y)) - top;
            if (this.disk) {
                for (dy in jre.lang.JavaMath.imax(-w, -cy)...jre.lang.JavaMath.imin(w, rows - 1 - cy) + 1) {
                    final extent : Int = jre.lang.JavaMath.d2i(Math.sqrt(w * w - dy * dy));
                    for (dx in jre.lang.JavaMath.imax(-extent, -cx)...jre.lang.JavaMath.imin(extent, stride - 1 - cx) + 1) {
                        this.blend((cy + dy) * stride + cx + dx, alpha, red, green, blue);
                    }
                }
            } else if (this.line) {
                final direction : Float = (p.spin == 0 && (p.vx != 0 || p.vy != 0) ? Math.atan2(p.vy, p.vx) : p.bearing + p.age * p.spin);
                final cos : Float = Math.cos(direction);
                final sin : Float = Math.sin(direction);
                for (j in Std.int(-w / 2)...Std.int(w - Std.int(w / 2))) {
                    for (k in Std.int(-h / 2)...Std.int(h - Std.int(h / 2))) {
                        final px : Int = cx + (jre.lang.JavaMath.roundD(cos * j - sin * k)).low;
                        final py : Int = cy + (jre.lang.JavaMath.roundD(sin * j + cos * k)).low;
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend(py * stride + px, alpha, red, green, blue);
                        }
                    }
                }
            } else if (p.spin != 0) {
                final cos : Float = Math.cos(p.age * p.spin);
                final sin : Float = Math.sin(p.age * p.spin);
                final radius : Int = jre.lang.JavaMath.d2i(Math.fceil(jre.lang.JavaNumber.divide(jre.lang.JavaMath.hypot(w, h)
            , 2)));
                for (py in jre.lang.JavaMath.imax(0, cy - radius)...jre.lang.JavaMath.imin(rows, cy + radius)) {
                    for (px in jre.lang.JavaMath.imax(0, cx - radius)...jre.lang.JavaMath.imin(stride, cx + radius)) {
                        final dx : Float = px - cx + 0.5;
                        final dy : Float = py - cy + 0.5;
                        final sx : Int = jre.lang.JavaMath.d2i(Math.ffloor((0.5 + (dx * cos + dy * sin) / w) * this.textureWidth));
                        final sy : Int = jre.lang.JavaMath.d2i(Math.ffloor((0.5 + (dy * cos - dx * sin) / h) * this.textureHeight));
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth || sy >= this.textureHeight) {
                            continue;
                        }
                        final sample : Int = this.texture[sy * this.textureWidth + sx];
                        this.blend(py * stride + px, Std.int(alpha * (sample >>> 24) / 255), Std.int(red * ((sample >>> 16) & 255) / 255), Std.int(green * ((sample >>> 8) & 255) / 255), Std.int(blue * (sample & 255) / 255));
                    }
                }
            } else {
                final ox : Int = cx - Std.int(w / 2);
                final oy : Int = cy - Std.int(h / 2);
                for (py in jre.lang.JavaMath.imax(0, oy)...jre.lang.JavaMath.imin(rows, oy + h)) {
                    final sy : Int = jre.lang.JavaMath.idiv((py - oy) * this.textureHeight, h);
                    for (px in jre.lang.JavaMath.imax(0, ox)...jre.lang.JavaMath.imin(stride, ox + w)) {
                        final sample : Int = this.texture[sy * this.textureWidth + jre.lang.JavaMath.idiv((px - ox) * this.textureWidth, w)];
                        this.blend(py * stride + px, Std.int(alpha * (sample >>> 24) / 255), Std.int(red * ((sample >>> 16) & 255) / 255), Std.int(green * ((sample >>> 8) & 255) / 255), Std.int(blue * (sample & 255) / 255));
                    }
                }
            }
        }
        for (i in 0...length) {
            final pixel : Int = this.pixels[i];
            final alpha : Int = pixel >>> 24;
            if (alpha > 0 && alpha < 255) {
                this.pixels[i] = (alpha << 24) | ((jre.lang.JavaMath.idiv(((pixel >>> 16) & 255) * 255, alpha)) << 16) | ((jre.lang.JavaMath.idiv(((pixel >>> 8) & 255) * 255, alpha)) << 8) | (jre.lang.JavaMath.idiv((pixel & 255) * 255, alpha));
            }
        }
        graphics.drawRGB(this.pixels, 0, stride, x + left, y + top, stride, rows, true);
    }

}

