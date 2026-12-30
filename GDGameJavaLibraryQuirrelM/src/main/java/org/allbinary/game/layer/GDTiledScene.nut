// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Projects the imported Tiled layers and per-cell animation sequences. 
::GDTiledScene <- class(::JObject) {
    static jclassname = "GDTiledScene";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDTiledScene"];
    maps = null;
    atlas = null;
    frame = null;
    stride = 0;
    width = 0;
    height = 0;
    fps = 0.0;
    elapsed = 0.0;
    lastIndex = 0;
    lastMode = null;
    lastFile = null;
    lastFrame = 0;
    tick = 0;
    file = null;
    mode = null;
    index = 0;
    speed = 0.0;

    function initFields_GDTiledScene() {
        this.maps = ::HashMap().jinit_HashMap_0();
        this.atlas = ::jnewarray(0, 0);
        this.frame = ::jnewarray(0, 0);
        ;
        ;
        ;
        ;
        ;
        this.lastIndex = ::jint(-1);
        this.lastMode = "";
        this.lastFile = "";
        this.lastFrame = ::jint(-1);
        ;
        this.file = "";
        this.mode = "";
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDTiledScene.jclinitstate[0] != 3) {
            ::jclinit(::GDTiledScene);
            if (!("GDTiledScene.EMPTY" in ::jstatic)) {
                ::jstatic["GDTiledScene.EMPTY"] <- null;
                ::jstatic["GDTiledScene.EMPTY"] <- ::GDTiledScene().jinit_GDTiledScene_0();
            }
        }
        return ::jstatic["GDTiledScene.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDTiledScene.jclinitstate[0] != 3) ::jclinit(::GDTiledScene);
        ::jstatic["GDTiledScene.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDTiledScene, ["EMPTY"]);
    }
    

    function jinit_GDTiledScene_0() {
        if (::GDTiledScene.jclinitstate[0] != 3) ::jclinit(::GDTiledScene);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTiledScene();
        return this;
    }
    

    function jinit_GDTiledScene_5(file, mode, index, fps, speed) {
        if (::GDTiledScene.jclinitstate[0] != 3) ::jclinit(::GDTiledScene);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTiledScene();
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
        return this;
    }
    

    function add_7(file, texture, w, h, tileSize, animated, layers) {
        if ((this.atlas.len() == 0)) {
            local source = ::GDWorldImage.load_1(texture);
            this.stride = source.getWidth_0();
            this.atlas = ::jnewarray((this.stride * source.getHeight_0()), 0);
            source.getRGB_7(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight_0());
            this.width = w;
            this.height = h;
            this.frame = ::jnewarray(::jint(w * h), 0);
        }
        if (((this.width != w) || (this.height != h))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Inconsistent map size " + file));
        }
        this.maps.put_2(file, ::GDTiledScene_MapData().jinit_GDTiledScene_MapData_3(tileSize, animated, layers));
    }
    

    function update_2(image, milliseconds) {
        local map = this.maps.get_1(this.file);
        if ((map == null)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unknown Tiled map " + this.file));
        }
        if (((map.animated && (this.speed > 0.0)) && (this.fps > 0.0))) {
            this.elapsed = (this.elapsed + ((((milliseconds).tofloat() * 0.001) * this.fps) * this.speed));
            local frames = ::jd2i(this.elapsed);
            this.tick = ::jint(this.tick + frames);
            this.elapsed = (this.elapsed - (frames).tofloat());
        }
        if (((((this.tick == this.lastFrame) && (this.index == this.lastIndex)) && ::jcall(this.mode, "equals_1", this.lastMode)) && ::jcall(this.file, "equals_1", this.lastFile))) {
            return;
        }
        ::Arrays.fill_2(this.frame, 0);
        for (local i = 0; (i < map.layers.len()); i++) {
            local layer = map.layers[i];
            if ((::jcall("index", "equals_1", this.mode) ? (i != this.index) : (::jcall("visible", "equals_1", this.mode) && (layer[0] == 0)))) {
                continue;
            }
            local size = map.tileSize;
            local offset = 1;
            while ((offset < layer.len())) {
                local x = layer[offset++];
                local y = layer[offset++];
                local flags = layer[offset++];
                local count = layer[offset++];
                local sample = (offset + (::Math.floorMod_2(this.tick, count) * 2));
                local u = layer[sample];
                local v = layer[::jint(sample + 1)];
                offset = ::jint(offset + ::jint(count * 2));
                for (local dy = 0; (dy < size); dy++) {
                    if (((::jint(y + dy) < 0) || (::jint(y + dy) >= this.height))) {
                        continue;
                    }
                    local iy = ((((flags & 2)) == 0) ? dy : ::jint(::jint(size - 1) - dy));
                    for (local dx = 0; (dx < size); dx++) {
                        if (((::jint(x + dx) < 0) || (::jint(x + dx) >= this.width))) {
                            continue;
                        }
                        local ix = ((((flags & 4)) == 0) ? dx : ::jint(::jint(size - 1) - dx));
                        local pixel = ((((flags & 1)) == 0) ? this.atlas[::jint(::jint(::jint((::jint(v + iy)) * this.stride) + u) + ix)] : this.atlas[::jint(::jint(::jint((::jint(v + ix)) * this.stride) + u) + iy)]);
                        if ((::jint((pixel & 0xFFFFFFFF) >>> (24 & 31)) != 0)) {
                            this.frame[::jint(::jint(::jint((::jint(y + dy)) * this.width) + x) + dx)] = pixel;
                        }
                    }
                }
            }
        }
        this.lastFrame = this.tick;
        this.lastIndex = this.index;
        this.lastMode = this.mode;
        this.lastFile = this.file;
        image.setFrame_1(this.frame);
    }
}

::GDTiledScene_MapData <- class(::JObject) {
    static jclassname = "GDTiledScene_MapData";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    layers = null;
    animated = false;
    tileSize = 0;

    function initFields_GDTiledScene_MapData() {
            ;
            ;
            ;
    }
        

        function jinit_GDTiledScene_MapData_3(tileSize, animated, layers) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDTiledScene_MapData();
            this.tileSize = tileSize;
            this.animated = animated;
            this.layers = ::jnewarray(layers.len(), null);
            for (local i = 0; (i < layers.len()); i++) {
                local tokens = ::jcall(layers[i], "split_1", ",");
                this.layers[i] = ::jnewarray(tokens.len(), 0);
                for (local k = 0; (k < tokens.len()); k++) {
                    this.layers[i][k] = ::Integer.parseInt_1(tokens[k]);
                }
            }
            return this;
        }
}


