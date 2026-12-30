// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Additive colored lights with a polar depth buffer for polygon shadows. 
::GDLightMap <- class(::JObject) {
    static jclassname = "GDLightMap";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDLightMap"];
    lights = null;
    obstacles = null;
    pixels = null;
    colors = null;
    width = 0;
    height = 0;
    ambient = 0;
    ready = false;

    function initFields_GDLightMap() {
        this.lights = ::ArrayList().jinit_ArrayList_0();
        this.obstacles = ::ArrayList().jinit_ArrayList_0();
        this.pixels = ::jnewarray(0, 0);
        this.colors = ::jnewarray(0, 0);
        ;
        ;
        ;
        ;
    }

    function jinit_GDLightMap_0() {
        if (::GDLightMap.jclinitstate[0] != 3) ::jclinit(::GDLightMap);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLightMap();
        return this;
    }
    function staticGet_NONE() {
        if (::GDLightMap.jclinitstate[0] != 3) {
            ::jclinit(::GDLightMap);
            if (!("GDLightMap.NONE" in ::jstatic)) {
                ::jstatic["GDLightMap.NONE"] <- null;
                ::jstatic["GDLightMap.NONE"] <- ::GDLightMap().jinit_GDLightMap_0();
            }
        }
        return ::jstatic["GDLightMap.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDLightMap.jclinitstate[0] != 3) ::jclinit(::GDLightMap);
        ::jstatic["GDLightMap.NONE"] <- value;
        return value;
    };
    function staticGet_RAYS() {
        if (!("GDLightMap.RAYS" in ::jstatic)) ::jstatic["GDLightMap.RAYS"] <- 1024;
        return ::jstatic["GDLightMap.RAYS"];
    }
    function staticSet_RAYS(value) {
        if (::GDLightMap.jclinitstate[0] != 3) ::jclinit(::GDLightMap);
        ::jstatic["GDLightMap.RAYS"] <- value;
        return value;
    };
    function staticGet_ANGLE() {
        if (::GDLightMap.jclinitstate[0] != 3) {
            ::jclinit(::GDLightMap);
            if (!("GDLightMap.ANGLE" in ::jstatic)) {
                ::jstatic["GDLightMap.ANGLE"] <- 0.0;
                ::jstatic["GDLightMap.ANGLE"] <- ::jfdiv((2.0 * ::Math.staticGet_PI()), ((::GDLightMap.staticGet_RAYS()).tofloat()).tofloat());
            }
        }
        return ::jstatic["GDLightMap.ANGLE"];
    }
    function staticSet_ANGLE(value) {
        if (::GDLightMap.jclinitstate[0] != 3) ::jclinit(::GDLightMap);
        ::jstatic["GDLightMap.ANGLE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDLightMap, ["NONE", "RAYS", "ANGLE"]);
    }
    

    function reset_0() {
        this.ready = false;
        this.lights.clear_0();
        this.obstacles.clear_0();
        this.width = 0;
    }
    

    function initialized_0() {
        return (this.width > 0);
    }
    

    function begin_5(width, height, red, green, blue) {
        this.width = width;
        this.height = height;
        this.ambient = (((::jint(red << (16 & 31))) | (::jint(green << (8 & 31)))) | blue);
        this.pixels = ::jnewarray(::jint(width * height), 0);
        this.colors = ::jnewarray(::jint(width * height), 0);
    }
    

    function addLight_6(layers, radius, red, green, blue, texture) {
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if (::jcall(this.lights, "isEmpty_0")) {
                layer.lightMap = this;
            }
            this.lights.add_1(::GDLightMap_Light().jinit_GDLightMap_Light_6(layer, radius, red, green, blue, texture));
        }
    }
    

    function addObstacle_4(layers, width, height, points) {
        for (local i = 0; (i < layers.size_0()); i++) {
            this.obstacles.add_1(::GDLightMap_Obstacle().jinit_GDLightMap_Obstacle_4(layers.get_1(i), width, height, points));
        }
    }
    

    function finish_0() {
        this.ready = true;
    }
    

    function paint_1(graphics) {
        if (((!this.ready || (this.width == 0)) || !::GDCameraProjection.getInstance_0().readFrame_4(graphics, this.pixels, this.width, this.height))) {
            return;
        }
        ::Arrays.fill_2(this.colors, this.ambient);
        foreach (obstacle in ::jforeach(this.obstacles)) {
            obstacle.update_0();
        }
        foreach (light in ::jforeach(this.lights)) {
            if ((!light.layer.isVisible_0() || !light.layer.sceneLayerVisible)) {
                continue;
            }
            local radius = light.radius;
            ::Arrays.fill_2(light.reach, ::jint(radius * radius));
            foreach (obstacle in ::jforeach(this.obstacles)) {
                if ((obstacle.layer.isVisible_0() && obstacle.layer.sceneLayerVisible)) {
                    light.shadow_1(obstacle.world);
                }
            }
            local cx = light.layer.getXP_0();
            local cy = light.layer.getYP_0();
            local angle = (light.textured ? light.layer.gdObject.Angle_0() : 0);
            local cos = ::Math.cos_1(::Math.toRadians_1(angle));
            local sin = ::Math.sin_1(::Math.toRadians_1(angle));
            local right = ::Math.min_2(::jint(cx + radius), this.width);
            local bottom = ::Math.min_2(::jint(cy + radius), this.height);
            local left = ::Math.max_2(0, ::jint(cx - radius));
            for (local y = ::Math.max_2(0, ::jint(cy - radius)); (y < bottom); y++) {
                local dy = ::jint(y - cy);
                local index = ((y * this.width) + left);
                local sample = ::jint(::jint(::jint(::jint(::jint((::jint(dy + radius)) * radius) * 2) + left) - cx) + radius);
                for (local x = left; (x < right); x++, index += (index != 2147483647 ? 1 : -4294967295), sample += (sample != 2147483647 ? 1 : -4294967295)) {
                    local dx = ::jint(x - cx);
                    local rgb = 0;
                    if ((angle == 0)) {
                        rgb = light.tint[sample];
                    } else {
                        local u = ::jint(radius + ::jint(::Math.round_1((((dx).tofloat() * cos) + ((dy).tofloat() * sin)))));
                        local v = ::jint(radius + ::jint(::Math.round_1((((dy).tofloat() * cos) - ((dx).tofloat() * sin)))));
                        if (((((u < 0) || (v < 0)) || (u >= ::jint(radius * 2))) || (v >= ::jint(radius * 2)))) {
                            continue;
                        }
                        rgb = light.tint[::jint(::jint(::jint(v * radius) * 2) + u)];
                    }
                    if (((rgb == 0) || ((::jint(::jint(dx * dx) + ::jint(dy * dy))).tofloat() > light.reach[light.ray[sample]]))) {
                        continue;
                    }
                    local old = this.colors[index];
                    this.colors[index] = ((((::Math.min_2(255, ::jint(((old >> (16 & 31))) + ((rgb >> (16 & 31))))) << 16)) | ((::Math.min_2(255, ::jint(((((old >> (8 & 31))) & 255)) + ((((rgb >> (8 & 31))) & 255)))) << 8))) | ::Math.min_2(255, ::jint(((old & 255)) + ((rgb & 255)))));
                }
            }
        }
        for (local index = 0; (index < this.pixels.len()); index++) {
            local pixel = this.pixels[index];
            local color = this.colors[index];
            this.pixels[index] = (((::jint(0xff000000) | (::jint(((::jint((((pixel >> (16 & 31)) & 255)) * ((color >> (16 & 31)))) / 255)) << (16 & 31)))) | (::jint(((::jint((((pixel >> (8 & 31)) & 255)) * (((color >> (8 & 31)) & 255))) / 255)) << (8 & 31)))) | (::jint(((pixel & 255)) * ((color & 255))) / 255));
        }
        graphics.drawRGB_8(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    }
}

::GDLightMap_Light <- class(::JObject) {
    static jclassname = "GDLightMap_Light";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    layer = null;
    textured = false;
    radius = 0;
    tint = null;
    ray = null;
    reach = null;
    dx = null;
    dy = null;

    function initFields_GDLightMap_Light() {
            ;
            ;
            ;
            ;
            ;
            this.reach = ::jnewarray(::GDLightMap.staticGet_RAYS(), 0.0);
            this.dx = ::jnewarray(::GDLightMap.staticGet_RAYS(), 0.0);
            this.dy = ::jnewarray(::GDLightMap.staticGet_RAYS(), 0.0);
    }
        

        function jinit_GDLightMap_Light_6(layer, radius, red, green, blue, texture) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDLightMap_Light();
            this.layer = layer;
            this.textured = !::jcall(texture, "isEmpty_0");
            this.radius = radius;
            local side = ::jint(radius * 2);
            this.tint = ::jnewarray(::jint(side * side), 0);
            this.ray = ::jnewarray(::jint(side * side), 0);
            local width = 1;
            local height = 1;
            local source = [::jint(-1)];
            if (!::jcall(texture, "isEmpty_0")) {
                local image = ::GDWorldImage.load_1(texture);
                width = image.getWidth_0();
                height = image.getHeight_0();
                source = ::jnewarray(::jint(width * height), 0);
                image.getRGB_7(source, 0, width, 0, 0, width, height);
            }
            for (local i = 0; (i < ::GDLightMap.staticGet_RAYS()); i++) {
                this.dx[i] = ::Math.cos_1(((i).tofloat() * ::GDLightMap.staticGet_ANGLE()));
                this.dy[i] = ::Math.sin_1(((i).tofloat() * ::GDLightMap.staticGet_ANGLE()));
            }
            for (local y = 0; (y < side); y++) {
                for (local x = 0; (x < side); x++) {
                    local index = ::jint(::jint(y * side) + x);
                    local distance = ::Math.hypot_2(::jint(x - radius), ::jint(y - radius));
                    if ((distance >= (radius).tofloat())) {
                        continue;
                    }
                    local angle = ::Math.atan2_2(::jint(y - radius), ::jint(x - radius));
                    this.ray[index] = ::jshort(((::jint(::Math.round_1(::jfdiv(angle, ::GDLightMap.staticGet_ANGLE()))) & (::jint(::GDLightMap.staticGet_RAYS() - 1)))));
                    local pixel = source[::jint(::jint((::jint(::jint(y * height) / side)) * width) + ::jint(::jint(x * width) / side))];
                    local strength = (((((1.0 - ::jfdiv(distance, ((radius).tofloat()).tofloat()))) * ((::jint((pixel & 0xFFFFFFFF) >>> (24 & 31)))).tofloat()) * (((pixel & 255))).tofloat()) / 65025.0);
                    this.tint[index] = (((::jint(::jd2i((((red).tofloat() * strength))) << (16 & 31))) | (::jint(::jd2i((((green).tofloat() * strength))) << (8 & 31)))) | ::jd2i((((blue).tofloat() * strength))));
                }
            }
            return this;
        }
        

        function shadow_1(points) {
            local x = this.layer.getXP_0();
            local y = this.layer.getYP_0();
            for (local i = 0; (i < points.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
                local j = ((::jint(i + 2)) % points.len());
                local ax = (points[i] - (x).tofloat());
                local ay = (points[::jint(i + 1)] - (y).tofloat());
                local ex = (points[j] - points[i]);
                local ey = (points[::jint(j + 1)] - points[::jint(i + 1)]);
                local cross = ((ax * ey) - (ay * ex));
                for (local rayIndex = 0; (rayIndex < ::GDLightMap.staticGet_RAYS()); rayIndex++) {
                    local determinant = ((this.dx[rayIndex] * ey) - (this.dy[rayIndex] * ex));
                    if ((::Math.abs_1(determinant) < 0.000001)) {
                        continue;
                    }
                    local distance = (determinant != 0 ? cross / determinant : ::jfdiv(cross, determinant));
                    if (((distance < 0.0) || ((distance * distance) >= this.reach[rayIndex]))) {
                        continue;
                    }
                    local position = (determinant != 0 ? (((ax * this.dy[rayIndex]) - (ay * this.dx[rayIndex]))) / determinant : ::jfdiv((((ax * this.dy[rayIndex]) - (ay * this.dx[rayIndex]))), determinant));
                    if (((position >= 0.0) && (position <= 1.0))) {
                        this.reach[rayIndex] = (distance * distance);
                    }
                }
            }
        }
}

::GDLightMap_Obstacle <- class(::JObject) {
    static jclassname = "GDLightMap_Obstacle";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    layer = null;
    vertices = null;
    world = null;
    width = 0.0;
    height = 0.0;

    function initFields_GDLightMap_Obstacle() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDLightMap_Obstacle_4(layer, width, height, vertices) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDLightMap_Obstacle();
            this.layer = layer;
            this.width = width;
            this.height = height;
            this.vertices = vertices;
            this.world = ::jnewarray(vertices.len(), 0.0);
            return this;
        }
        

        function update_0() {
            local angle = ::Math.toRadians_1(this.layer.gdObject.Angle_0());
            local cos = ::Math.cos_1(angle);
            local sin = ::Math.sin_1(angle);
            local w = this.layer.gdObject.width;
            local h = this.layer.gdObject.height;
            for (local i = 0; (i < this.vertices.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
                local x = ((((this.width != 0 ? this.vertices[i] / this.width : ::jfdiv(this.vertices[i], this.width)) - 0.5)) * w);
                local y = ((((this.height != 0 ? this.vertices[::jint(i + 1)] / this.height : ::jfdiv(this.vertices[::jint(i + 1)], this.height)) - 0.5)) * h);
                this.world[i] = ((((this.layer.getXP_0()).tofloat() + ((w).tofloat() * 0.5)) + (cos * x)) - (sin * y));
                this.world[::jint(i + 1)] = ((((this.layer.getYP_0()).tofloat() + ((h).tofloat() * 0.5)) + (sin * x)) + (cos * y));
            }
        }
}


