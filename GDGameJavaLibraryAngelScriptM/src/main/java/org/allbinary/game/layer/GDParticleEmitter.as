// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Software particles in scene coordinates. Active particles occupy the start of the array. 
class GDParticleEmitter : JObjectBase
{
    GDParticleEmitter_Particle@[]@ particles_GDParticleEmitter;
    Random@ random_GDParticleEmitter;
    int count_GDParticleEmitter;
    int remaining_GDParticleEmitter;
    double credit_GDParticleEmitter;
    double flow_GDParticleEmitter;
    bool autoDestroy_GDParticleEmitter;
    double radius_GDParticleEmitter;
    double angle_GDParticleEmitter;
    double arc_GDParticleEmitter;
    double force_GDParticleEmitter;
    double forceRange_GDParticleEmitter;
    double lifetime_GDParticleEmitter;
    double lifeRange_GDParticleEmitter;
    double gravityX_GDParticleEmitter;
    double gravityY_GDParticleEmitter;
    int[]@ start_GDParticleEmitter;
    int[]@ end_GDParticleEmitter;
    bool additive_GDParticleEmitter;
    bool line_GDParticleEmitter;
    double width_GDParticleEmitter;
    double height_GDParticleEmitter;
    double initialSize_GDParticleEmitter;
    double sizeChange_GDParticleEmitter;
    int[]@ texture_GDParticleEmitter;
    int textureWidth_GDParticleEmitter;
    int textureHeight_GDParticleEmitter;
    int[]@ pixels_GDParticleEmitter;
    bool disk_GDParticleEmitter;
    double minSpin_GDParticleEmitter;
    double spinRange_GDParticleEmitter;

    // Java field initializers run after the super constructor
    void jfields_GDParticleEmitter()
    {
    
    @this.random_GDParticleEmitter = Random().jinit_Random();
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    @this.texture_GDParticleEmitter = array<int> = {-1};
    this.textureWidth_GDParticleEmitter = 1;
    this.textureHeight_GDParticleEmitter = 1;
    @this.pixels_GDParticleEmitter = array<int>(0);
    
    
    
    }
    

    GDParticleEmitter@ jinit_GDParticleEmitter(int capacity, int tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int[]@ start, int[]@ end, bool additive, bool line, double width, double height, double initialSize, double finalSize, string resource)
    {
        this.jfields_GDParticleEmitter();
        @this.particles_GDParticleEmitter = array<GDParticleEmitter_Particle@>(Math::max(1, capacity));
        this.flow_GDParticleEmitter = flow;
        this.autoDestroy_GDParticleEmitter = autoDestroy;
        this.radius_GDParticleEmitter = radius;
        this.angle_GDParticleEmitter = fromAngle;
        this.arc_GDParticleEmitter = toAngle - fromAngle;
        this.force_GDParticleEmitter = minForce;
        this.forceRange_GDParticleEmitter = maxForce - minForce;
        this.lifetime_GDParticleEmitter = minLife;
        this.lifeRange_GDParticleEmitter = maxLife - minLife;
        this.gravityX_GDParticleEmitter = gravityX;
        this.gravityY_GDParticleEmitter = gravityY;
        @this.start_GDParticleEmitter = start;
        @this.end_GDParticleEmitter = end;
        this.additive_GDParticleEmitter = additive;
        this.line_GDParticleEmitter = line;
        this.width_GDParticleEmitter = width;
        this.height_GDParticleEmitter = height;
        this.initialSize_GDParticleEmitter = initialSize * (5764607523034235.0 / 1125899906842624.0 / 512.0);
        this.sizeChange_GDParticleEmitter = (finalSize - initialSize) * (5764607523034235.0 / 1125899906842624.0 / 512.0);
        if (!line && !resource.isEmpty()) {
            Image@ image = GDWorldImage::load(resource);
            this.textureWidth_GDParticleEmitter = image.getWidth();
            this.textureHeight_GDParticleEmitter = image.getHeight();
            @this.texture_GDParticleEmitter = array<int>(this.textureWidth_GDParticleEmitter * this.textureHeight_GDParticleEmitter);
            image.getRGB(this.texture_GDParticleEmitter, 0, this.textureWidth_GDParticleEmitter, 0, 0, this.textureWidth_GDParticleEmitter, this.textureHeight_GDParticleEmitter);
        }
        this.remaining_GDParticleEmitter = tank;
        return this;
    }
    

    void configureRendering(bool disk, double minSpin, double maxSpin)
    {
        this.disk_GDParticleEmitter = disk;
        this.minSpin_GDParticleEmitter = Math::toRadians(minSpin);
        this.spinRange_GDParticleEmitter = Math::toRadians(maxSpin - minSpin);
    }
    

    int size()
    {
        return this.count_GDParticleEmitter;
    }
    

    void emit()
    {
        if (this.particles_GDParticleEmitter[this.count_GDParticleEmitter] is null) {
            @this.particles_GDParticleEmitter[this.count_GDParticleEmitter] = GDParticleEmitter_Particle().jinit_GDParticleEmitter_Particle();
        }
        GDParticleEmitter_Particle@ particle = this.particles_GDParticleEmitter[this.count_GDParticleEmitter++];
        double direction = Math::toRadians(this.angle_GDParticleEmitter + this.arc_GDParticleEmitter * this.random_GDParticleEmitter.nextDouble());
        double speed = this.force_GDParticleEmitter + this.forceRange_GDParticleEmitter * this.random_GDParticleEmitter.nextDouble();
        double distance = this.radius_GDParticleEmitter * Math::sqrt(this.random_GDParticleEmitter.nextDouble());
        double bearing = this.random_GDParticleEmitter.nextDouble() * 2.0 * Math::PI;
        particle.x = distance * Math::cos(bearing);
        particle.y = distance * Math::sin(bearing);
        particle.vx = speed * Math::cos(direction);
        particle.vy = speed * Math::sin(direction);
        particle.age = 0;
        particle.spin = this.minSpin_GDParticleEmitter + this.spinRange_GDParticleEmitter * this.random_GDParticleEmitter.nextDouble();
        particle.bearing = direction;
        particle.life = Math::max((4611686018427388.0 / 1125899906842624.0 / 4096.0), this.lifetime_GDParticleEmitter + this.lifeRange_GDParticleEmitter * this.random_GDParticleEmitter.nextDouble());
        if (this.remaining_GDParticleEmitter > 0) {
            this.remaining_GDParticleEmitter--;
        }
    }
    

    bool step(int64 elapsed)
    {
        double seconds = double(elapsed) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
        for (int i = this.count_GDParticleEmitter - 1; i >= 0; i--) {
            GDParticleEmitter_Particle@ particle = this.particles_GDParticleEmitter[i];
            particle.age += seconds;
            if (particle.life <= particle.age) {
                @this.particles_GDParticleEmitter[i] = this.particles_GDParticleEmitter[--this.count_GDParticleEmitter];
                @this.particles_GDParticleEmitter[this.count_GDParticleEmitter] = particle;
                continue;
            }
            particle.x += (particle.vx + this.gravityX_GDParticleEmitter * seconds * 0.5) * seconds;
            particle.y += (particle.vy + this.gravityY_GDParticleEmitter * seconds * 0.5) * seconds;
            particle.vx += this.gravityX_GDParticleEmitter * seconds;
            particle.vy += this.gravityY_GDParticleEmitter * seconds;
        }
        this.credit_GDParticleEmitter += (this.flow_GDParticleEmitter < 0.0 ? int(this.particles_GDParticleEmitter.length()) : this.flow_GDParticleEmitter * seconds);
        int requested = int(jdoubleToInt(this.credit_GDParticleEmitter));
        this.credit_GDParticleEmitter -= double(requested);
        for (int i = 0; i < requested && this.remaining_GDParticleEmitter != 0 && this.count_GDParticleEmitter < int(this.particles_GDParticleEmitter.length()); i++) {
            this.emit();
        }
        return this.autoDestroy_GDParticleEmitter && this.remaining_GDParticleEmitter == 0 && this.count_GDParticleEmitter == 0;
    }
    

    int channel(int index, double t)
    {
        return Math::max(0, Math::min(255, int(jdoubleToInt((double(this.start_GDParticleEmitter[index]) + double((this.end_GDParticleEmitter[index] - this.start_GDParticleEmitter[index])) * t)))));
    }
    

    void blend(int index, int alpha, int red, int green, int blue)
    {
        if (alpha == 0) {
            return;
        }
        int previous = this.pixels_GDParticleEmitter[index];
        int weight = (this.additive_GDParticleEmitter ? 255 : 255 - alpha);
        int a = Math::min(255, alpha + (previous >> 24) * weight / 255);
        int r = Math::min(255, (red * alpha + ((previous >> 16) & 255) * weight) / 255);
        int g = Math::min(255, (green * alpha + ((previous >> 8) & 255) * weight) / 255);
        int b = Math::min(255, (blue * alpha + (previous & 255) * weight) / 255);
        this.pixels_GDParticleEmitter[index] = (a << 24) | (r << 16) | (g << 8) | b;
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        if (this.count_GDParticleEmitter == 0) {
            return;
        }
        int left = Integer::MAX_VALUE;
        int top = Integer::MAX_VALUE;
        int right = Integer::MIN_VALUE;
        int bottom = Integer::MIN_VALUE;
        int pad = 2 + int(jdoubleToInt(Math::ceil((this.width_GDParticleEmitter + this.height_GDParticleEmitter) * Math::max(this.initialSize_GDParticleEmitter, this.initialSize_GDParticleEmitter + this.sizeChange_GDParticleEmitter))));
        for (int i = 0; i < this.count_GDParticleEmitter; i++) {
            GDParticleEmitter_Particle@ p = this.particles_GDParticleEmitter[i];
            left = Math::min(left, int(jdoubleToInt(p.x)) - pad);
            right = Math::max(right, int(jdoubleToInt(p.x)) + pad);
            top = Math::min(top, int(jdoubleToInt(p.y)) - pad);
            bottom = Math::max(bottom, int(jdoubleToInt(p.y)) + pad);
        }
        left = Math::max(left, graphics.getClipX() - x);
        top = Math::max(top, graphics.getClipY() - y);
        right = Math::min(right, graphics.getClipX() + graphics.getClipWidth() - x);
        bottom = Math::min(bottom, graphics.getClipY() + graphics.getClipHeight() - y);
        int stride = right - left;
        int rows = bottom - top;
        if (stride <= 0 || rows <= 0) {
            return;
        }
        int length = stride * rows;
        if (int(this.pixels_GDParticleEmitter.length()) < length) {
            @this.pixels_GDParticleEmitter = array<int>(length + length / 4);
        }
        Arrays::fill(this.pixels_GDParticleEmitter, 0, length, 0);
        for (int i = 0; i < this.count_GDParticleEmitter; i++) {
            GDParticleEmitter_Particle@ p = this.particles_GDParticleEmitter[i];
            double t = jdiv(p.life, p.age);
            int alpha = this.channel(3, t);
            int red = this.channel(0, t);
            int green = this.channel(1, t);
            int blue = this.channel(2, t);
            double scale = this.initialSize_GDParticleEmitter + t * this.sizeChange_GDParticleEmitter;
            int w = Math::max(1, int(Math::round(this.width_GDParticleEmitter * scale)));
            int h = Math::max(1, int(Math::round(this.height_GDParticleEmitter * scale)));
            int cx = int(Math::round(p.x)) - left;
            int cy = int(Math::round(p.y)) - top;
            if (this.disk_GDParticleEmitter) {
                for (int dy = Math::max(-w, -cy); dy <= Math::min(w, rows - 1 - cy); dy++) {
                    int extent = int(jdoubleToInt(Math::sqrt(double(w) * double(w) - double(dy) * double(dy))));
                    for (int dx = Math::max(-extent, -cx); dx <= Math::min(extent, stride - 1 - cx); dx++) {
                        this.blend((cy + dy) * stride + cx + dx, alpha, red, green, blue);
                    }
                }
            } else if (this.line_GDParticleEmitter) {
                double direction = (p.spin == 0 && (p.vx != 0 || p.vy != 0) ? Math::atan2(p.vy, p.vx) : p.bearing + p.age * p.spin);
                double cos = Math::cos(direction);
                double sin = Math::sin(direction);
                for (int j = -w / 2; j < w - w / 2; j++) {
                    for (int k = -h / 2; k < h - h / 2; k++) {
                        int px = cx + int(Math::round(cos * double(j) - sin * double(k)));
                        int py = cy + int(Math::round(sin * double(j) + cos * double(k)));
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend(py * stride + px, alpha, red, green, blue);
                        }
                    }
                }
            } else if (p.spin != 0) {
                double cos = Math::cos(p.age * p.spin);
                double sin = Math::sin(p.age * p.spin);
                int radius = int(jdoubleToInt(Math::ceil(Math::hypot(w, h) / 2.0)));
                for (int py = Math::max(0, cy - radius); py < Math::min(rows, cy + radius); py++) {
                    for (int px = Math::max(0, cx - radius); px < Math::min(stride, cx + radius); px++) {
                        double dx = double(px - cx) + 0.5;
                        double dy = double(py - cy) + 0.5;
                        int sx = int(jdoubleToInt(Math::floor((0.5 + (double(w) == 0 ? jdiv(double(w), (dx * cos + dy * sin)) : (dx * cos + dy * sin) / double(w))) * double(this.textureWidth_GDParticleEmitter))));
                        int sy = int(jdoubleToInt(Math::floor((0.5 + (double(h) == 0 ? jdiv(double(h), (dy * cos - dx * sin)) : (dy * cos - dx * sin) / double(h))) * double(this.textureHeight_GDParticleEmitter))));
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth_GDParticleEmitter || sy >= this.textureHeight_GDParticleEmitter) {
                            continue;
                        }
                        int sample = this.texture_GDParticleEmitter[sy * this.textureWidth_GDParticleEmitter + sx];
                        this.blend(py * stride + px, alpha * (sample >> 24) / 255, red * ((sample >> 16) & 255) / 255, green * ((sample >> 8) & 255) / 255, blue * (sample & 255) / 255);
                    }
                }
            } else {
                int ox = cx - w / 2;
                int oy = cy - h / 2;
                for (int py = Math::max(0, oy); py < Math::min(rows, oy + h); py++) {
                    int sy = (h == -1 ? jdiv(h, (py - oy) * this.textureHeight_GDParticleEmitter) : (py - oy) * this.textureHeight_GDParticleEmitter / h);
                    for (int px = Math::max(0, ox); px < Math::min(stride, ox + w); px++) {
                        int sample = this.texture_GDParticleEmitter[sy * this.textureWidth_GDParticleEmitter + (w == -1 ? jdiv(w, (px - ox) * this.textureWidth_GDParticleEmitter) : (px - ox) * this.textureWidth_GDParticleEmitter / w)];
                        this.blend(py * stride + px, alpha * (sample >> 24) / 255, red * ((sample >> 16) & 255) / 255, green * ((sample >> 8) & 255) / 255, blue * (sample & 255) / 255);
                    }
                }
            }
        }
        for (int i = 0; i < length; i++) {
            int pixel = this.pixels_GDParticleEmitter[i];
            int alpha = pixel >> 24;
            if (alpha > 0 && alpha < 255) {
                this.pixels_GDParticleEmitter[i] = (alpha << 24) | (((alpha == -1 ? jdiv(alpha, ((pixel >> 16) & 255) * 255) : ((pixel >> 16) & 255) * 255 / alpha)) << 16) | (((alpha == -1 ? jdiv(alpha, ((pixel >> 8) & 255) * 255) : ((pixel >> 8) & 255) * 255 / alpha)) << 8) | ((alpha == -1 ? jdiv(alpha, (pixel & 255) * 255) : (pixel & 255) * 255 / alpha));
            }
        }
        graphics.drawRGB(this.pixels_GDParticleEmitter, 0, stride, x + left, y + top, stride, rows, true);
    }
}

class GDParticleEmitter_Particle : JObjectBase
{
    double x;
    double y;
    double vx;
    double vy;
    double age;
    double life;
    double spin;
    double bearing;

    GDParticleEmitter_Particle@ jinit_GDParticleEmitter_Particle()
    {
        return this;
    }
}

