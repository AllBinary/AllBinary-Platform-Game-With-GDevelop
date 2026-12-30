// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
::GDFlock <- class(::JObject) {
    static jclassname = "GDFlock";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    flock = null;
    stepped = null;
    birds = null;

    function initFields_GDFlock() {
        this.flock = ::WeakHashMap().jinit_WeakHashMap_0();
        this.stepped = ::IdentityHashMap().jinit_IdentityHashMap_0();
        this.birds = ::jnewarray(0, null);
    }

    function jinit_GDFlock_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDFlock();
        return this;
    }
    

    function bird_1(layer) {
        if (!this.flock.containsKey_1(layer)) {
            local bird = ::GDFlock_Bird().jinit_GDFlock_Bird_0();
            bird.x = layer.getXP_0();
            bird.y = layer.getYP_0();
            this.flock.put_2(layer, bird);
        }
        return this.flock.get_1(layer);
    }
    

    function set_3(layer, key, value) {
        local bird = this.bird_1(layer);
        bird.changed = (bird.changed | ::GDFlock.settingMask_1(key));
        ::GDFlock.apply_3(bird, key, value);
    }
    

    function settingMask_1(key) {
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
    

    function needsConfiguration_1(layer) {
        return !this.bird_1(layer).configured;
    }
    

    function initial_3(layer, key, value) {
        local bird = this.bird_1(layer);
        if ((((bird.changed & ::GDFlock.settingMask_1(key))) == 0)) {
            ::GDFlock.apply_3(bird, key, value);
        }
    }
    

    function apply_3(bird, key, value) {
        switch (key) {
        case "MaxSpeed":
                bird.speed = ::Math.max_2(0, value);
                break;
        case "MaxAcceleration":
                bird.acceleration = ::Math.max_2(0, value);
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
                bird.alignmentRadius = ::Math.max_2(0, value);
                break;
        case "SeparationRadius":
                bird.separationRadius = ::Math.max_2(0, value);
                break;
        case "CohesionRadius":
                bird.cohesionRadius = ::Math.max_2(0, value);
                break;
        }
    }
    

    function seek_3(layer, target, weight) {
        this.seek_4(layer, target.gdObject.CenterX_0(), target.gdObject.CenterY_0(), weight);
    }
    

    function seek_4(layer, x, y, weight) {
        this.bird_1(layer).point_3((x - (layer.gdObject.CenterX_0()).tofloat()), (y - (layer.gdObject.CenterY_0()).tofloat()), weight);
    }
    

    function avoid_5(layer, x, y, radius, weight) {
        local bird = this.bird_1(layer);
        local speed = ::Math.hypot_2(bird.vx, bird.vy);
        if (((speed == 0.0) || (radius <= 0.0))) {
            return;
        }
        local dx = (x - (layer.gdObject.CenterX_0()).tofloat());
        local dy = (y - (layer.gdObject.CenterY_0()).tofloat());
        local distance = (speed != 0 ? (((bird.vy * dx) - (bird.vx * dy))) / speed : ::jfdiv((((bird.vy * dx) - (bird.vx * dy))), speed));
        if (((distance > 0.0) && (distance < radius))) {
            bird.point_3(-dy, dx, weight);
        } else if (((distance < 0.0) && (distance > -radius))) {
            bird.point_3(dy, -dx, weight);
        }
    }
    

    function step_4(layers, frame, elapsed, rotate) {
        if ((this.stepped.containsKey_1(layers) && (this.stepped.get_1(layers) == frame))) {
            return;
        }
        this.stepped.put_2(layers, frame);
        local size = layers.size_0();
        if ((this.birds.len() < size)) {
            this.birds = ::jnewarray(size, null);
        }
        for (local i = 0; (i < size); i++) {
            local layer = layers.get_1(i);
            local bird = this.bird_1(layer);
            if ((layer.getXP_0() != ::Math.round_1(bird.x))) {
                bird.x = layer.getXP_0();
            }
            if ((layer.getYP_0() != ::Math.round_1(bird.y))) {
                bird.y = layer.getYP_0();
            }
            bird.rotate = rotate;
            bird.configured = true;
            this.birds[i] = bird;
        }
        for (local i = 0; (i < size); i++) {
            this.birds[i].steer_2(this.birds, size);
        }
        local seconds = (::Math.max_2(0, elapsed) * 0.001);
        for (local i = 0; (i < size); i++) {
            this.birds[i].move_2(layers.get_1(i), seconds);
        }
    }
    

    function remove_1(layer) {
        this.flock.remove_1(layer);
    }
    

    function clear_0() {
        this.flock.clear_0();
        this.stepped.clear_0();
        this.birds = ::jnewarray(0, null);
    }
}

::GDFlock_Bird <- class(::JObject) {
    static jclassname = "GDFlock_Bird";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    x = 0.0;
    y = 0.0;
    vx = 0.0;
    vy = 0.0;
    ax = 0.0;
    ay = 0.0;
    requestX = 0.0;
    requestY = 0.0;
    speed = 0.0;
    acceleration = 0.0;
    cohesion = 0.0;
    separation = 0.0;
    alignment = 0.0;
    cohesionRadius = 0.0;
    separationRadius = 0.0;
    alignmentRadius = 0.0;
    rotate = false;
    configured = false;
    changed = 0;

    function initFields_GDFlock_Bird() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            this.speed = 360.0;
            this.acceleration = 360.0;
            this.cohesion = 1.0;
            this.separation = 10.0;
            this.alignment = 1.0;
            this.cohesionRadius = 64.0;
            this.separationRadius = 32.0;
            this.alignmentRadius = 48.0;
            this.rotate = true;
            ;
            ;
    }

    function jinit_GDFlock_Bird_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDFlock_Bird();
        return this;
    }
        

        function point_3(dx, dy, weight) {
            local length = ::Math.hypot_2(dx, dy);
            if ((length > 0.0)) {
                this.requestX = (this.requestX + (length != 0 ? (weight * dx) / length : ::jfdiv((weight * dx), length)));
                this.requestY = (this.requestY + (length != 0 ? (weight * dy) / length : ::jfdiv((weight * dy), length)));
            }
        }
        

        function steer_2(neighbors, size) {
            local separateX = 0.0;
            local separateY = 0.0;
            local alignX = 0.0;
            local alignY = 0.0;
            local gatherX = 0.0;
            local gatherY = 0.0;
            local close = (this.separationRadius * this.separationRadius);
            local parallel = (this.alignmentRadius * this.alignmentRadius);
            local gather = (this.cohesionRadius * this.cohesionRadius);
            for (local i = 0; (i < size); i++) {
                local other = neighbors[i];
                if ((other == this)) {
                    continue;
                }
                local dx = (other.x - this.x);
                local dy = (other.y - this.y);
                local distance = ((dx * dx) + (dy * dy));
                if (((distance < close) && (distance > 0.0))) {
                    separateX = (separateX - (distance != 0 ? dx / distance : ::jfdiv(dx, distance)));
                    separateY = (separateY - (distance != 0 ? dy / distance : ::jfdiv(dy, distance)));
                }
                if ((distance < parallel)) {
                    alignX = (alignX + other.vx);
                    alignY = (alignY + other.vy);
                }
                if ((distance < gather)) {
                    gatherX = (gatherX + dx);
                    gatherY = (gatherY + dy);
                }
            }
            this.point_3(separateX, separateY, this.separation);
            this.point_3(alignX, alignY, this.alignment);
            this.point_3(gatherX, gatherY, this.cohesion);
            local desired = ::Math.hypot_2(this.requestX, this.requestY);
            local factor = ((desired > 0.0) ? (desired != 0 ? this.speed / desired : ::jfdiv(this.speed, desired)) : 0);
            this.ax = ((this.requestX * factor) - this.vx);
            this.ay = ((this.requestY * factor) - this.vy);
            local length = ::Math.hypot_2(this.ax, this.ay);
            if ((length > this.acceleration)) {
                this.ax = (this.ax * (length != 0 ? this.acceleration / length : ::jfdiv(this.acceleration, length)));
                this.ay = (this.ay * (length != 0 ? this.acceleration / length : ::jfdiv(this.acceleration, length)));
            }
            this.requestX = 0.0;
            this.requestY = 0.0;
        }
        

        function move_2(layer, seconds) {
            local oldX = this.vx;
            local oldY = this.vy;
            this.vx = (this.vx + (this.ax * seconds));
            this.vy = (this.vy + (this.ay * seconds));
            local length = ::Math.hypot_2(this.vx, this.vy);
            if ((length > this.speed)) {
                this.vx = (this.vx * (length != 0 ? this.speed / length : ::jfdiv(this.speed, length)));
                this.vy = (this.vy * (length != 0 ? this.speed / length : ::jfdiv(this.speed, length)));
            }
            this.x = (this.x + ((((oldX + this.vx)) * seconds) * 0.5));
            this.y = (this.y + ((((oldY + this.vy)) * seconds) * 0.5));
            local anyType = layer.gdObject;
            anyType.setX_1(::jint(::Math.round_1(this.x)));
            anyType.setY_1(::jint(::Math.round_1(this.y)));
            if ((this.rotate && (length > 0.0))) {
                local heading = ::jshort(::Math.floorMod_2(::jint(::Math.round_1(::Math.toDegrees_1(::Math.atan2_2(this.vy, this.vx)))), 360));
                if ((layer.worldImage.len() > 0)) {
                    anyType.setAngle_1(heading);
                } else {
                    anyType.setAngle_2(heading, layer);
                }
            }
            layer.updatePosition_0();
        }
}


