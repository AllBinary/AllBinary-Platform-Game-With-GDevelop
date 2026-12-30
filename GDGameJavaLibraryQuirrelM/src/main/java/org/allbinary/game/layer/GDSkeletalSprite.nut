// Generated Code Do Not Modify
// package org.allbinary.game.layer

// A single optional animation binding per live layer. 
::GDSkeletalSprite <- class(::JObject) {
    static jclassname = "GDSkeletalSprite";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSkeletalSprite"];
    fractionalMillis = 0.0;
    horizontalAnchor = 0.0;
    verticalAnchor = 0.0;

    function initFields_GDSkeletalSprite() {
        ;
        ;
        ;
    }

    function jinit_GDSkeletalSprite_0() {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) ::jclinit(::GDSkeletalSprite);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSkeletalSprite();
        return this;
    }
    function staticGet_EMPTY() {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) {
            ::jclinit(::GDSkeletalSprite);
            if (!("GDSkeletalSprite.EMPTY" in ::jstatic)) {
                ::jstatic["GDSkeletalSprite.EMPTY"] <- null;
                ::jstatic["GDSkeletalSprite.EMPTY"] <- ::GDSkeletalSprite().jinit_GDSkeletalSprite_0();
            }
        }
        return ::jstatic["GDSkeletalSprite.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) ::jclinit(::GDSkeletalSprite);
        ::jstatic["GDSkeletalSprite.EMPTY"] <- value;
        return value;
    };
    function staticGet_FACTORIES() {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) {
            ::jclinit(::GDSkeletalSprite);
            if (!("GDSkeletalSprite.FACTORIES" in ::jstatic)) {
                ::jstatic["GDSkeletalSprite.FACTORIES"] <- null;
                ::jstatic["GDSkeletalSprite.FACTORIES"] <- ::HashMap().jinit_HashMap_0();
            }
        }
        return ::jstatic["GDSkeletalSprite.FACTORIES"];
    }
    function staticSet_FACTORIES(value) {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) ::jclinit(::GDSkeletalSprite);
        ::jstatic["GDSkeletalSprite.FACTORIES"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSkeletalSprite, ["EMPTY", "FACTORIES"]);
    }
    

    function offsetX_1(width) {
        return ::Math.round_1(::jtofloat(::jtofloat(width) * this.horizontalAnchor));
    }
    

    function offsetY_1(height) {
        return ::Math.round_1(::jtofloat(::jtofloat(height) * this.verticalAnchor));
    }
    

    function scaledMillis_2(elapsed, speed) {
        if (((elapsed <= 0) || (speed == 0.0))) {
            return 0;
        }
        local scaled = (this.fractionalMillis + (elapsed * ::Math.abs_1(speed)));
        local whole = ::jd2l(scaled);
        this.fractionalMillis = (scaled - (whole).tofloat());
        return whole;
    }
    

    function register_2(key, factory) {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) ::jclinit(::GDSkeletalSprite);
        ::GDSkeletalSprite.staticGet_FACTORIES().put_2(key, factory);
    }
    

    function update_3(layer, key, millis) {
        if (::GDSkeletalSprite.jclinitstate[0] != 3) ::jclinit(::GDSkeletalSprite);
        if ((layer.skeleton == ::GDSkeletalSprite.staticGet_EMPTY())) {
            local factory = ::GDSkeletalSprite.staticGet_FACTORIES().get_1(key);
            if ((factory == null)) {
                throw ::IllegalStateException().jinit_IllegalStateException_1(("Missing skeletal sprite factory " + key));
            }
            local width = layer.gdObject.width;
            local height = layer.gdObject.height;
            if (((width <= 0) || (height <= 0))) {
                return;
            }
            layer.skeleton = factory.create_2(width, height);
        }
        local clip = layer.gdObject.getAnimationFromIndex_1(layer.gdObject.animation);
        layer.skeleton.setMixDuration_1(layer.gdObject.animationMixingDuration);
        local pixels = layer.skeleton.advance_2(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis_2(millis, layer.gdObject.timeScale)));
        if ((pixels.len() != 0)) {
            if ((layer.worldImage.len() == 0)) {
                local first = ::Image.createRGBImage_4(pixels, layer.gdObject.width, layer.gdObject.height, true);
                layer.worldImage = [::GDWorldImage().jinit_GDWorldImage_1(first)];
            }
            layer.worldImage[0].setFrame_1(pixels);
        }
    }
    

    function setMixDuration_1(seconds) {
    }
    

    function advance_2(clip, millis) {
        return ::jnewarray(0, 0);
    }
}

::GDSkeletalSprite_Factory <- class(::JObject) {
    static jclassname = "GDSkeletalSprite_Factory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_GDSkeletalSprite_Factory() {
    }

    function jinit_GDSkeletalSprite_Factory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSkeletalSprite_Factory();
        return this;
    }
        

        function create_2(width, height) {
            return ::GDSkeletalSprite.staticGet_EMPTY();
        }
}

::GDSkeletalSprite_Texture <- class(::JObject) {
    static jclassname = "GDSkeletalSprite_Texture";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    width = 0;
    height = 0;
    pixels = null;

    function initFields_GDSkeletalSprite_Texture() {
            ;
            ;
            ;
    }
        

        function jinit_GDSkeletalSprite_Texture_1(asset) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSkeletalSprite_Texture();
            local source = ::GDWorldImage.load_1(asset);
            this.width = source.getWidth_0();
            this.height = source.getHeight_0();
            this.pixels = ::jnewarray(::jint(this.width * this.height), 0);
            source.getRGB_7(this.pixels, 0, this.width, 0, 0, this.width, this.height);
            return this;
        }
}


