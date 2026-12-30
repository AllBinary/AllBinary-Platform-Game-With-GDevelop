// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
::GDPlatformerTrajectory <- class(::JObject) {
    static jclassname = "GDPlatformerTrajectory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDPlatformerTrajectory() {
    }
    

    function jinit_GDPlatformerTrajectory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPlatformerTrajectory();
        return this;
    }
    

    function jumpY_5(time, sustain, speed, gravity, maxFall) {
        if ((gravity <= 0.0)) {
            return (-speed * time);
        }
        local fallTime = ::Math.min_2(time, (gravity != 0 ? maxFall / gravity : ::jfdiv(maxFall, gravity)));
        local falling = ((((gravity * fallTime) * fallTime) / (2.0).tofloat()) + (maxFall * ((time - fallTime))));
        local held = ::Math.min_2(time, sustain);
        local decay = ::Math.min_2((time - held), (gravity != 0 ? speed / gravity : ::jfdiv(speed, gravity)));
        return ((falling - (speed * ((held + decay)))) + (((gravity * decay) * decay) / (2.0).tofloat()));
    }
    

    function peakTime_4(sustain, speed, gravity, maxFall) {
        if ((gravity <= 0.0)) {
            return 0.0;
        }
        if ((speed <= ::Math.min_2(maxFall, (gravity * sustain)))) {
            return (gravity != 0 ? speed / gravity : ::jfdiv(speed, gravity));
        }
        local peak = (((sustain + (gravity != 0 ? speed / gravity : ::jfdiv(speed, gravity)))) / (2.0).tofloat());
        if ((peak <= (gravity != 0 ? maxFall / gravity : ::jfdiv(maxFall, gravity)))) {
            return peak;
        }
        return (sustain + (gravity != 0 ? ((speed - maxFall)) / gravity : ::jfdiv(((speed - maxFall)), gravity)));
    }
    

    function speedForHeight_4(height, sustain, gravity, maxFall) {
        if ((gravity <= 0.0)) {
            return 0.0;
        }
        local energy = ((2 * ::Math.abs_1(height)) * gravity);
        local heldSpeed = ::Math.sqrt_1(energy);
        local change = (gravity * sustain);
        if ((heldSpeed <= ::Math.min_2(change, maxFall))) {
            return heldSpeed;
        }
        local common = ::Math.sqrt_1((2.0 * (((change * change) + energy))));
        if ((common <= (2.0 * maxFall))) {
            return (common - change);
        }
        return ((maxFall - change) + ::Math.sqrt_1(::Math.max_2(0, (((change * change) + energy) - (maxFall * maxFall)))));
    }
    

    function crossingTime_6(y, descending, sustain, speed, gravity, maxFall) {
        if (((gravity <= 0.0) || (maxFall <= 0.0))) {
            return 0.0;
        }
        local peak = ::GDPlatformerTrajectory.peakTime_4(sustain, speed, gravity, maxFall);
        if ((y <= ::GDPlatformerTrajectory.jumpY_5(peak, sustain, speed, gravity, maxFall))) {
            return peak;
        }
        if ((!descending && (y >= 0.0))) {
            return 0.0;
        }
        local left = (descending ? peak : 0);
        local right = (descending ? ::Math.max_2((sustain + (gravity != 0 ? speed / gravity : ::jfdiv(speed, gravity))), (gravity != 0 ? maxFall / gravity : ::jfdiv(maxFall, gravity))) : peak);
        if (descending) {
            local terminalY = ::GDPlatformerTrajectory.jumpY_5(right, sustain, speed, gravity, maxFall);
            if ((y >= terminalY)) {
                return (right + (maxFall != 0 ? ((y - terminalY)) / maxFall : ::jfdiv(((y - terminalY)), maxFall)));
            }
        }
        for (local i = 0; (i < 48); i++) {
            local middle = (((left + right)) / (2.0).tofloat());
            if ((((::GDPlatformerTrajectory.jumpY_5(middle, sustain, speed, gravity, maxFall) < y)) == descending)) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (((left + right)) / (2.0).tofloat());
    }
}


