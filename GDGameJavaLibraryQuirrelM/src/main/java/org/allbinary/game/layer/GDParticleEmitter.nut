// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Software particles in scene coordinates. Active particles occupy the start of the array. 
::GDParticleEmitter <- class(::JObject) {
    static jclassname = "GDParticleEmitter";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    particles = null;
    random = null;
    count = 0;
    remaining = 0;
    credit = 0.0;
    flow = 0.0;
    autoDestroy = false;
    radius = 0.0;
    angle = 0.0;
    arc = 0.0;
    force = 0.0;
    forceRange = 0.0;
    lifetime = 0.0;
    lifeRange = 0.0;
    gravityX = 0.0;
    gravityY = 0.0;
    start = null;
    end = null;
    additive = false;
    line = false;
    width = 0.0;
    height = 0.0;
    initialSize = 0.0;
    sizeChange = 0.0;
    texture = null;
    textureWidth = 0;
    textureHeight = 0;
    pixels = null;
    disk = false;
    minSpin = 0.0;
    spinRange = 0.0;

    function initFields_GDParticleEmitter() {
        ;
        this.random = ::Random().jinit_Random_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.texture = [::jint(-1)];
        this.textureWidth = 1;
        this.textureHeight = 1;
        this.pixels = ::jnewarray(0, 0);
        ;
        ;
        ;
    }
    

    function jinit_GDParticleEmitter_22(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDParticleEmitter();
        this.particles = ::jnewarray(::Math.max_2(1, capacity), null);
        this.flow = flow;
        this.autoDestroy = autoDestroy;
        this.radius = radius;
        this.angle = fromAngle;
        this.arc = (toAngle - fromAngle);
        this.force = minForce;
        this.forceRange = (maxForce - minForce);
        this.lifetime = minLife;
        this.lifeRange = (maxLife - minLife);
        this.gravityX = gravityX;
        this.gravityY = gravityY;
        this.start = start;
        this.end = end;
        this.additive = additive;
        this.line = line;
        this.width = width;
        this.height = height;
        this.initialSize = (initialSize * 0.01);
        this.sizeChange = (((finalSize - initialSize)) * 0.01);
        if ((!line && !::jcall(resource, "isEmpty_0"))) {
            local image = ::GDWorldImage.load_1(resource);
            this.textureWidth = image.getWidth_0();
            this.textureHeight = image.getHeight_0();
            this.texture = ::jnewarray(::jint(this.textureWidth * this.textureHeight), 0);
            image.getRGB_7(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
        return this;
    }
    

    function configureRendering_3(disk, minSpin, maxSpin) {
        this.disk = disk;
        this.minSpin = ::Math.toRadians_1(minSpin);
        this.spinRange = ::Math.toRadians_1((maxSpin - minSpin));
    }
    

    function size_0() {
        return this.count;
    }
    

    function emit_0() {
        if ((this.particles[this.count] == null)) {
            { let jix1 = this.count; this.particles[jix1] = ::GDParticleEmitter_Particle().jinit_GDParticleEmitter_Particle_0() };
        }
        local particle = this.particles[this.count++];
        local direction = ::Math.toRadians_1((this.angle + (this.arc * this.random.nextDouble_0())));
        local speed = (this.force + (this.forceRange * this.random.nextDouble_0()));
        local distance = (this.radius * ::Math.sqrt_1(this.random.nextDouble_0()));
        local bearing = ((this.random.nextDouble_0() * 2.0) * ::Math.staticGet_PI());
        particle.x = (distance * ::Math.cos_1(bearing));
        particle.y = (distance * ::Math.sin_1(bearing));
        particle.vx = (speed * ::Math.cos_1(direction));
        particle.vy = (speed * ::Math.sin_1(direction));
        particle.age = 0;
        particle.spin = (this.minSpin + (this.spinRange * this.random.nextDouble_0()));
        particle.bearing = direction;
        particle.life = ::Math.max_2(0.001, (this.lifetime + (this.lifeRange * this.random.nextDouble_0())));
        if ((this.remaining > 0)) {
            this.remaining -= (this.remaining != -2147483648 ? 1 : -4294967295);
        }
    }
    

    function step_1(elapsed) {
        local seconds = ((elapsed).tofloat() * 0.001);
        for (local i = ::jint(this.count - 1); (i >= 0); i--) {
            local particle = this.particles[i];
            particle.age = (particle.age + seconds);
            if ((particle.age >= particle.life)) {
                { let jix1 = i; this.particles[jix1] = this.particles[--this.count] };
                this.particles[this.count] = particle;
                continue;
            }
            particle.x = (particle.x + (((particle.vx + ((this.gravityX * seconds) * 0.5))) * seconds));
            particle.y = (particle.y + (((particle.vy + ((this.gravityY * seconds) * 0.5))) * seconds));
            particle.vx = (particle.vx + (this.gravityX * seconds));
            particle.vy = (particle.vy + (this.gravityY * seconds));
        }
        this.credit = (this.credit + ((this.flow < 0.0) ? this.particles.len() : (this.flow * seconds)));
        local requested = ::jd2i(this.credit);
        this.credit = (this.credit - (requested).tofloat());
        for (local i = 0; (((i < requested) && (this.remaining != 0)) && (this.count < this.particles.len())); i += (i != 2147483647 ? 1 : -4294967295)) {
            this.emit_0();
        }
        return ((this.autoDestroy && (this.remaining == 0)) && (this.count == 0));
    }
    

    function channel_2(index, t) {
        return ::Math.max_2(0, ::Math.min_2(255, ::jd2i((((this.start[index]).tofloat() + (((::jint(this.end[index] - this.start[index]))).tofloat() * t))))));
    }
    

    function blend_5(index, alpha, red, green, blue) {
        if ((alpha == 0)) {
            return;
        }
        local previous = this.pixels[index];
        local weight = (this.additive ? 255 : ::jint(255 - alpha));
        local a = ::Math.min_2(255, ::jint(alpha + (::jint((::jint((previous & 0xFFFFFFFF) >>> (24 & 31))) * weight) / 255)));
        local r = ::Math.min_2(255, ((::jint(::jint(red * alpha) + ::jint((((::jint((previous & 0xFFFFFFFF) >>> (16 & 31))) & 255)) * weight))) / 255));
        local g = ::Math.min_2(255, ((::jint(::jint(green * alpha) + ::jint((((::jint((previous & 0xFFFFFFFF) >>> (8 & 31))) & 255)) * weight))) / 255));
        local b = ::Math.min_2(255, ((::jint(::jint(blue * alpha) + ::jint(((previous & 255)) * weight))) / 255));
        this.pixels[index] = ((((::jint(a << (24 & 31))) | (::jint(r << (16 & 31)))) | (::jint(g << (8 & 31)))) | b);
    }
    

    function paint_3(graphics, x, y) {
        if ((this.count == 0)) {
            return;
        }
        local left = ::Integer.staticGet_MAX_VALUE();
        local top = ::Integer.staticGet_MAX_VALUE();
        local right = ::Integer.staticGet_MIN_VALUE();
        local bottom = ::Integer.staticGet_MIN_VALUE();
        local pad = ::jint(2 + ::jd2i(::Math.ceil_1((((this.width + this.height)) * ::Math.max_2(this.initialSize, (this.initialSize + this.sizeChange))))));
        for (local i = 0; (i < this.count); i++) {
            local p = this.particles[i];
            left = ::Math.min_2(left, ::jint(::jint(p.x) - pad));
            right = ::Math.max_2(right, ::jint(::jint(p.x) + pad));
            top = ::Math.min_2(top, ::jint(::jint(p.y) - pad));
            bottom = ::Math.max_2(bottom, ::jint(::jint(p.y) + pad));
        }
        left = ::Math.max_2(left, (graphics.getClipX_0() - x));
        top = ::Math.max_2(top, (graphics.getClipY_0() - y));
        right = ::Math.min_2(right, ((graphics.getClipX_0() + graphics.getClipWidth_0()) - x));
        bottom = ::Math.min_2(bottom, ((graphics.getClipY_0() + graphics.getClipHeight_0()) - y));
        local stride = ::jint(right - left);
        local rows = ::jint(bottom - top);
        if (((stride <= 0) || (rows <= 0))) {
            return;
        }
        local length = ::jint(stride * rows);
        if ((this.pixels.len() < length)) {
            this.pixels = ::jnewarray(::jint(length + (length / 4)), 0);
        }
        ::Arrays.fill_4(this.pixels, 0, length, 0);
        for (local i = 0; (i < this.count); i++) {
            local p = this.particles[i];
            local t = (p.age / p.life);
            local alpha = this.channel_2(3, t);
            local red = this.channel_2(0, t);
            local green = this.channel_2(1, t);
            local blue = this.channel_2(2, t);
            local scale = (this.initialSize + (t * this.sizeChange));
            local w = ::Math.max_2(1, ::jint(::Math.round_1((this.width * scale))));
            local h = ::Math.max_2(1, ::jint(::Math.round_1((this.height * scale))));
            local cx = ::jint(::jint(::Math.round_1(p.x)) - left);
            local cy = ::jint(::jint(::Math.round_1(p.y)) - top);
            if (this.disk) {
                for (local dy = ::Math.max_2(::jint(-w), ::jint(-cy)); (dy <= ::Math.min_2(w, ::jint(::jint(rows - 1) - cy))); dy++) {
                    local extent = ::jd2i(::Math.sqrt_1((((w).tofloat() * (w).tofloat()) - (dy * dy))));
                    for (local dx = ::Math.max_2(::jint(-extent), ::jint(-cx)); (dx <= ::Math.min_2(extent, ::jint(::jint(stride - 1) - cx))); dx++) {
                        this.blend_5(((((((cy).tofloat() + dy)) * (stride).tofloat()) + (cx).tofloat()) + dx), alpha, red, green, blue);
                    }
                }
            } else if (this.line) {
                local direction = (((p.spin == 0) && (((p.vx != 0) || (p.vy != 0)))) ? ::Math.atan2_2(p.vy, p.vx) : (p.bearing + (p.age * p.spin)));
                local cos = ::Math.cos_1(direction);
                local sin = ::Math.sin_1(direction);
                for (local j = (::jint(-w) / 2); (j < ::jint(w - (w / 2))); j++) {
                    for (local k = (::jint(-h) / 2); (k < ::jint(h - (h / 2))); k++) {
                        local px = ::jint(cx + ::jint(::Math.round_1(((cos * (j).tofloat()) - (sin * (k).tofloat())))));
                        local py = ::jint(cy + ::jint(::Math.round_1(((sin * (j).tofloat()) + (cos * (k).tofloat())))));
                        if (((((px >= 0) && (py >= 0)) && (px < stride)) && (py < rows))) {
                            this.blend_5(::jint(::jint(py * stride) + px), alpha, red, green, blue);
                        }
                    }
                }
            } else if ((p.spin != 0)) {
                local cos = ::Math.cos_1((p.age * p.spin));
                local sin = ::Math.sin_1((p.age * p.spin));
                local radius = ::jd2i(::Math.ceil_1((::Math.hypot_2(w, h) / 2)));
                for (local py = ::Math.max_2(0, ::jint(cy - radius)); (py < ::Math.min_2(rows, ::jint(cy + radius))); py++) {
                    for (local px = ::Math.max_2(0, ::jint(cx - radius)); (px < ::Math.min_2(stride, ::jint(cx + radius))); px++) {
                        local dx = ((::jint(px - cx)).tofloat() + 0.5);
                        local dy = ((::jint(py - cy)).tofloat() + 0.5);
                        local sx = ::jd2i(::Math.floor_1((((0.5 + ::jfdiv((((dx * cos) + (dy * sin))), ((w).tofloat()).tofloat()))) * (this.textureWidth).tofloat())));
                        local sy = ::jd2i(::Math.floor_1((((0.5 + ::jfdiv((((dy * cos) - (dx * sin))), ((h).tofloat()).tofloat()))) * (this.textureHeight).tofloat())));
                        if (((((sx < 0) || (sy < 0)) || (sx >= this.textureWidth)) || (sy >= this.textureHeight))) {
                            continue;
                        }
                        local sample = this.texture[::jint(::jint(sy * this.textureWidth) + sx)];
                        this.blend_5(::jint(::jint(py * stride) + px), (::jint(alpha * (::jint((sample & 0xFFFFFFFF) >>> (24 & 31)))) / 255), (::jint(red * (((::jint((sample & 0xFFFFFFFF) >>> (16 & 31))) & 255))) / 255), (::jint(green * (((::jint((sample & 0xFFFFFFFF) >>> (8 & 31))) & 255))) / 255), (::jint(blue * ((sample & 255))) / 255));
                    }
                }
            } else {
                local ox = ::jint(cx - (w / 2));
                local oy = ::jint(cy - (h / 2));
                for (local py = ::Math.max_2(0, oy); (py < ::Math.min_2(rows, ::jint(oy + h))); py++) {
                    local sy = ::jint(::jint((::jint(py - oy)) * this.textureHeight) / h);
                    for (local px = ::Math.max_2(0, ox); (px < ::Math.min_2(stride, ::jint(ox + w))); px++) {
                        local sample = this.texture[::jint(::jint(sy * this.textureWidth) + ::jint(::jint((::jint(px - ox)) * this.textureWidth) / w))];
                        this.blend_5(::jint(::jint(py * stride) + px), (::jint(alpha * (::jint((sample & 0xFFFFFFFF) >>> (24 & 31)))) / 255), (::jint(red * (((::jint((sample & 0xFFFFFFFF) >>> (16 & 31))) & 255))) / 255), (::jint(green * (((::jint((sample & 0xFFFFFFFF) >>> (8 & 31))) & 255))) / 255), (::jint(blue * ((sample & 255))) / 255));
                    }
                }
            }
        }
        for (local i = 0; (i < length); i++) {
            local pixel = this.pixels[i];
            local alpha = ::jint((pixel & 0xFFFFFFFF) >>> (24 & 31));
            if (((alpha > 0) && (alpha < 255))) {
                this.pixels[i] = ((((::jint(alpha << (24 & 31))) | (::jint((::jint(::jint((((::jint((pixel & 0xFFFFFFFF) >>> (16 & 31))) & 255)) * 255) / alpha)) << (16 & 31)))) | (::jint((::jint(::jint((((::jint((pixel & 0xFFFFFFFF) >>> (8 & 31))) & 255)) * 255) / alpha)) << (8 & 31)))) | (::jint(::jint(((pixel & 255)) * 255) / alpha)));
            }
        }
        graphics.drawRGB_8(this.pixels, 0, stride, ::jint(x + left), ::jint(y + top), stride, rows, true);
    }
}

::GDParticleEmitter_Particle <- class(::JObject) {
    static jclassname = "GDParticleEmitter_Particle";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    x = 0.0;
    y = 0.0;
    vx = 0.0;
    vy = 0.0;
    age = 0.0;
    life = 0.0;
    spin = 0.0;
    bearing = 0.0;

    function initFields_GDParticleEmitter_Particle() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }

    function jinit_GDParticleEmitter_Particle_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDParticleEmitter_Particle();
        return this;
    }
}


