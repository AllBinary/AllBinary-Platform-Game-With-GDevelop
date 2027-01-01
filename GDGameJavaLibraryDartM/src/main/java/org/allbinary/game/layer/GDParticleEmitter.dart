// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/java/util/Random.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Software particles in scene coordinates. Active particles occupy the start of the array. 
class GDParticleEmitter {
    late List<Particle?> particles;
    late Random random;
    int count = 0;
    int remaining = 0;
    double credit = 0.0;
    double flow = 0.0;
    bool autoDestroy = false;
    double radius = 0.0;
    double angle = 0.0;
    double arc = 0.0;
    double force = 0.0;
    double forceRange = 0.0;
    double lifetime = 0.0;
    double lifeRange = 0.0;
    double gravityX = 0.0;
    double gravityY = 0.0;
    late List<int> start;
    late List<int> end;
    bool additive = false;
    bool line = false;
    double width = 0.0;
    double height = 0.0;
    double initialSize = 0.0;
    double sizeChange = 0.0;
    late List<int> texture;
    int textureWidth = 0;
    int textureHeight = 0;
    dynamic pixels;
    bool disk = false;
    double minSpin = 0.0;
    double spinRange = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDParticleEmitter() {
    
    this.random = Random();
    this.count = 0;
    
    this.credit = 0.0;
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.texture = jTagJavaArray('INT', <int>[-1]);
    this.textureWidth = 1;
    this.textureHeight = 1;
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.disk = false;
    this.minSpin = 0.0;
    this.spinRange = 0.0;
    }
    

    GDParticleEmitter(int capacity, int tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, List<int> start, List<int> end, bool additive, bool line, double width, double height, double initialSize, double finalSize, String resource) {
        this.initFieldsGDParticleEmitter();
        this.particles = List<Particle?>.filled((1 > capacity ? 1 : capacity), null);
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
        if (!line && !resource.isEmpty) {
            final Image image = GDWorldImage.load(resource);
            this.textureWidth = image.getWidth();
            this.textureHeight = image.getHeight();
            this.texture = jTagJavaArray('INT', List<int>.filled(jint(this.textureWidth * this.textureHeight), 0));
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
    }
    

    void configureRendering(bool disk, double minSpin, double maxSpin) {
        this.disk = disk;
        this.minSpin = JMath.toRadians(minSpin);
        this.spinRange = JMath.toRadians(maxSpin - minSpin);
    }
    

    int size() {
        return this.count;
    }
    

    void emit() {
        if (this.particles[this.count] == null) {
            this.particles[this.count] = Particle();
        }
        final Particle particle = this.particles[this.count++]!;
        final double direction = JMath.toRadians(this.angle + this.arc * this.random.nextDouble());
        final double speed = this.force + this.forceRange * this.random.nextDouble();
        final double distance = this.radius * JMath.sqrt(this.random.nextDouble());
        final double bearing = this.random.nextDouble() * 2.0 * JMath.PI;
        particle.x = distance * JMath.cos(bearing);
        particle.y = distance * JMath.sin(bearing);
        particle.vx = speed * JMath.cos(direction);
        particle.vy = speed * JMath.sin(direction);
        particle.age = 0.0;
        particle.spin = this.minSpin + this.spinRange * this.random.nextDouble();
        particle.bearing = direction;
        particle.life = JMath.maxDouble(0.001, this.lifetime + this.lifeRange * this.random.nextDouble());
        if (this.remaining > 0) {
            this.remaining = jint(this.remaining - 1);
        }
    }
    

    bool step(int elapsed) {
        final double seconds = (elapsed).toDouble() * 0.001;
        for (int i = jint(this.count - 1); i >= 0; i--) {
            final dynamic particle = this.particles[i];
            particle.age += seconds;
            if (particle.age >= particle.life) {
                this.particles[i] = (this.particles[(this.count = jint(this.count - 1))] as dynamic);
                this.particles[this.count] = particle;
                continue;
            }
            particle.x += (particle.vx + this.gravityX * seconds * 0.5) * seconds;
            particle.y += (particle.vy + this.gravityY * seconds * 0.5) * seconds;
            particle.vx += this.gravityX * seconds;
            particle.vy += this.gravityY * seconds;
        }
        this.credit += (this.flow < 0.0 ? (this.particles.length).toDouble() : this.flow * seconds);
        final int requested = JMath.toInt32(this.credit);
        this.credit -= (requested).toDouble();
        for (int i = 0; i < requested && this.remaining != 0 && this.count < this.particles.length; i = jint(i + 1)) {
            this.emit();
        }
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }
    

    int channel(int index, double t) {
        return JMath.maxInt(0, JMath.minInt(255, JMath.toInt32(((this.start[index]).toDouble() + (jint((this.end[index] - (this.start[index] as int)))).toDouble() * t))));
    }
    

    void blend(int index, int alpha, int red, int green, int blue) {
        if (alpha == 0) {
            return;
        }
        final int previous = this.pixels[index];
        final int weight = (this.additive ? 255 : jint(255 - alpha));
        final int a = JMath.minInt(255, jint(alpha + jint((((previous) & 0xFFFFFFFF) >> 24) * weight) ~/ 255));
        final int r = JMath.minInt(255, jint((red * alpha + ((((previous) & 0xFFFFFFFF) >> 16) & 255) * weight)) ~/ 255);
        final int g = JMath.minInt(255, jint((green * alpha + ((((previous) & 0xFFFFFFFF) >> 8) & 255) * weight)) ~/ 255);
        final int b = JMath.minInt(255, jint((blue * alpha + (previous & 255) * weight)) ~/ 255);
        this.pixels[index] = jint((a << 24) | (r << 16) | (g << 8) | b);
    }
    

    void paint(dynamic graphics, int x, int y) {
        if (this.count == 0) {
            return;
        }
        int left = Integer.MAX_VALUE;
        int top = Integer.MAX_VALUE;
        int right = Integer.MIN_VALUE;
        int bottom = Integer.MIN_VALUE;
        final int pad = jint(2 + JMath.toInt32(JMath.ceil((this.width + this.height) * JMath.maxDouble(this.initialSize, this.initialSize + this.sizeChange))));
        for (int i = 0; i < this.count; i++) {
            final Particle p = this.particles[i]!;
            left = JMath.minInt(left, jint(JMath.toInt32(p.x) - pad));
            right = JMath.maxInt(right, jint(JMath.toInt32(p.x) + pad));
            top = JMath.minInt(top, jint(JMath.toInt32(p.y) - pad));
            bottom = JMath.maxInt(bottom, jint(JMath.toInt32(p.y) + pad));
        }
        left = JMath.maxInt(left, jint(graphics.getClipX() - x));
        top = JMath.maxInt(top, jint(graphics.getClipY() - y));
        right = JMath.minInt(right, jint(graphics.getClipX() + (graphics.getClipWidth() as int) - x));
        bottom = JMath.minInt(bottom, jint(graphics.getClipY() + (graphics.getClipHeight() as int) - y));
        final int stride = jint(right - left);
        final int rows = jint(bottom - top);
        if (stride <= 0 || rows <= 0) {
            return;
        }
        final int length = jint(stride * rows);
        if (this.pixels.length < length) {
            this.pixels = jTagJavaArray('INT', List<int>.filled(jint(length + length ~/ 4), 0));
        }
        Arrays.fill(this.pixels, 0, length, 0);
        for (int i = 0; i < this.count; i++) {
            final Particle p = this.particles[i]!;
            final double t = p.age / p.life;
            final int alpha = this.channel(3, t);
            final int red = this.channel(0, t);
            final int green = this.channel(1, t);
            final int blue = this.channel(2, t);
            final double scale = this.initialSize + t * this.sizeChange;
            final int w = JMath.maxInt(1, jint(JMath.round(this.width * scale)));
            final int h = JMath.maxInt(1, jint(JMath.round(this.height * scale)));
            final int cx = jint(jint(JMath.round(p.x)) - left);
            final int cy = jint(jint(JMath.round(p.y)) - top);
            if (this.disk) {
                for (int dy = JMath.maxInt(-w, jint(-cy)); dy <= JMath.minInt(w, jint(rows - 1 - cy)); dy = jint(dy + 1)) {
                    final int extent = JMath.toInt32(JMath.sqrt((w).toDouble() * (w).toDouble() - (dy).toDouble() * (dy).toDouble()));
                    for (int dx = JMath.maxInt(jint(-extent), jint(-cx)); dx <= JMath.minInt(extent, jint(stride - 1 - cx)); dx = jint(dx + 1)) {
                        this.blend(jint((cy + dy) * stride + cx + dx), alpha, red, green, blue);
                    }
                }
            } else if (this.line) {
                final double direction = (p.spin == 0.0 && (p.vx != 0.0 || p.vy != 0.0) ? JMath.atan2(p.vy, p.vx) : p.bearing + p.age * p.spin);
                final double cos = JMath.cos(direction);
                final double sin = JMath.sin(direction);
                for (int j = -w ~/ 2; j < w - w ~/ 2; j++) {
                    for (int k = -h ~/ 2; k < h - h ~/ 2; k++) {
                        final int px = jint(cx + jint(JMath.round(cos * (j).toDouble() - sin * (k).toDouble())));
                        final int py = jint(cy + jint(JMath.round(sin * (j).toDouble() + cos * (k).toDouble())));
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend(jint(py * stride + px), alpha, red, green, blue);
                        }
                    }
                }
            } else if (p.spin != 0.0) {
                final double cos = JMath.cos(p.age * p.spin);
                final double sin = JMath.sin(p.age * p.spin);
                final int radius = JMath.toInt32(JMath.ceil(JMath.hypot((w).toDouble(), (h).toDouble()) / 2.0));
                for (int py = JMath.maxInt(0, jint(cy - radius)); py < JMath.minInt(rows, jint(cy + radius)); py++) {
                    for (int px = JMath.maxInt(0, jint(cx - radius)); px < JMath.minInt(stride, jint(cx + radius)); px++) {
                        final double dx = (jint(px - cx)).toDouble() + 0.5;
                        final double dy = (jint(py - cy)).toDouble() + 0.5;
                        final int sx = JMath.toInt32(JMath.floor((0.5 + (dx * cos + dy * sin) / (w).toDouble()) * (this.textureWidth).toDouble()));
                        final int sy = JMath.toInt32(JMath.floor((0.5 + (dy * cos - dx * sin) / (h).toDouble()) * (this.textureHeight).toDouble()));
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth || sy >= this.textureHeight) {
                            continue;
                        }
                        final int sample = this.texture[sy * this.textureWidth + sx];
                        this.blend(jint(py * stride + px), jint(alpha * (((sample) & 0xFFFFFFFF) >> 24)) ~/ 255, jint(red * ((((sample) & 0xFFFFFFFF) >> 16) & 255)) ~/ 255, jint(green * ((((sample) & 0xFFFFFFFF) >> 8) & 255)) ~/ 255, jint(blue * (sample & 255)) ~/ 255);
                    }
                }
            } else {
                final int ox = jint(cx - w ~/ 2);
                final int oy = jint(cy - h ~/ 2);
                for (int py = (0 > oy ? 0 : oy); py < JMath.minInt(rows, jint(oy + h)); py++) {
                    final int sy = jint((py - oy) * this.textureHeight) ~/ h;
                    for (int px = (0 > ox ? 0 : ox); px < JMath.minInt(stride, jint(ox + w)); px++) {
                        final int sample = this.texture[sy * this.textureWidth + jint((px - ox) * this.textureWidth) ~/ w];
                        this.blend(jint(py * stride + px), jint(alpha * (((sample) & 0xFFFFFFFF) >> 24)) ~/ 255, jint(red * ((((sample) & 0xFFFFFFFF) >> 16) & 255)) ~/ 255, jint(green * ((((sample) & 0xFFFFFFFF) >> 8) & 255)) ~/ 255, jint(blue * (sample & 255)) ~/ 255);
                    }
                }
            }
        }
        for (int i = 0; i < length; i++) {
            final int pixel = this.pixels[i];
            final int alpha = ((pixel) & 0xFFFFFFFF) >> 24;
            if (alpha > 0 && alpha < 255) {
                this.pixels[i] = jint((alpha << 24) | ((((((pixel) & 0xFFFFFFFF) >> 16) & 255) * 255 ~/ alpha) << 16) | ((((((pixel) & 0xFFFFFFFF) >> 8) & 255) * 255 ~/ alpha) << 8) | ((pixel & 255) * 255 ~/ alpha));
            }
        }
        graphics.drawRGB(this.pixels, 0, stride, jint(x + left), jint(y + top), stride, rows, true);
    }
}

class Particle {
    double x = 0.0;
    double y = 0.0;
    double vx = 0.0;
    double vy = 0.0;
    double age = 0.0;
    double life = 0.0;
    double spin = 0.0;
    double bearing = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsParticle() {
        this.x = 0.0;
        this.y = 0.0;
        this.vx = 0.0;
        this.vy = 0.0;
        this.age = 0.0;
        this.life = 0.0;
        this.spin = 0.0;
        this.bearing = 0.0;
    }

    Particle() {
        this.initFieldsParticle();
    }
}

