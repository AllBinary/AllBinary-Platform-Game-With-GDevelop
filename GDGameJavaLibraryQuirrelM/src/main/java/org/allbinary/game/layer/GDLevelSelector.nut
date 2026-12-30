// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Grid and map buttons use the authored tile order, including snake layouts. 
::GDLevelSelector <- class(::JObject) {
    static jclassname = "GDLevelSelector";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDLevelSelector"];
    positions = null;
    total = 0;
    slots = 0;
    atlas = null;
    showStars = false;
    stars = null;
    unlocked = 0;
    chosen = 0;
    page = 0;

    function initFields_GDLevelSelector() {
        ;
        ;
        ;
        ;
        ;
        this.stars = ::jnewarray(0, null);
        ;
        ;
        ;
    }
    function staticGet_NONE() {
        if (::GDLevelSelector.jclinitstate[0] != 3) {
            ::jclinit(::GDLevelSelector);
            if (!("GDLevelSelector.NONE" in ::jstatic)) {
                ::jstatic["GDLevelSelector.NONE"] <- null;
                ::jstatic["GDLevelSelector.NONE"] <- ::GDLevelSelector().jinit_GDLevelSelector_0();
            }
        }
        return ::jstatic["GDLevelSelector.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDLevelSelector.jclinitstate[0] != 3) ::jclinit(::GDLevelSelector);
        ::jstatic["GDLevelSelector.NONE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDLevelSelector, ["NONE"]);
    }
    

    function jinit_GDLevelSelector_0() {
        if (::GDLevelSelector.jclinitstate[0] != 3) ::jclinit(::GDLevelSelector);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLevelSelector();
        this.positions = ::jnewarray(0, 0);
        this.total = 0;
        this.slots = 0;
        this.atlas = ::jnewarray(0, null);
        this.showStars = false;
        return this;
    }
    

    function jinit_GDLevelSelector_5(resource, count, available, showStars, positions) {
        if (::GDLevelSelector.jclinitstate[0] != 3) ::jclinit(::GDLevelSelector);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLevelSelector();
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = ::jint((positions.len() / 2) - 3);
        this.showStars = showStars;
        this.atlas = [::GDWorldImage.load_1(resource)];
        return this;
    }
    

    function setStars_1(values) {
        this.stars = values;
    }
    

    function goToLevel_1(level) {
        if ((this.slots > 0)) {
            this.page = (::Math.max_2(0, (::Math.min_2(level, this.total) - 1)) / this.slots);
        }
    }
    

    function click_2(x, y) {
        for (local i = 0; (i < ::jint(this.slots + 2)); i++) {
            local dx = ::jint(x - this.positions[::jint(i * 2)]);
            local dy = ::jint(y - this.positions[::jint(::jint(i * 2) + 1)]);
            local size = ((i < this.slots) ? 96 : 64);
            if (((((dx < 0) || (dy < 0)) || (dx >= size)) || (dy >= size))) {
                continue;
            }
            if ((i == this.slots)) {
                this.page = ::Math.max_2(0, ::jint(this.page - 1));
            } else if ((i > this.slots)) {
                if ((::jint((::jint(this.page + 1)) * this.slots) < this.total)) {
                    this.page += (this.page != 2147483647 ? 1 : -4294967295);
                }
            } else {
                local level = ::jint(::jint(::jint(this.page * this.slots) + i) + 1);
                if (((level <= this.unlocked) && (level <= this.total))) {
                    this.chosen = level;
                }
            }
            return;
        }
    }
    

    function region_6(graphics, index, width, height, x, y) {
        graphics.drawRegion_9(this.atlas[0], ::jint((index % 10) * 96), ::jint((index / 10) * 96), width, height, 0, x, y, (::Graphics.staticGet_TOP() | ::Graphics.staticGet_LEFT()));
    }
    

    function paint_3(graphics, x, y) {
        for (local i = 0; (i < this.slots); i++) {
            local level = ::jint(::jint(::jint(this.page * this.slots) + i) + 1);
            if ((level > this.total)) {
                break;
            }
            local left = ::jint(x + this.positions[::jint(2 * i)]);
            local top = ::jint(y + this.positions[::jint(::jint(2 * i) + 1)]);
            this.region_6(graphics, ((level <= this.unlocked) ? level : 0), 96, 96, left, top);
            if (this.showStars) {
                local score = (((level <= this.stars.len()) && ::jinstanceof(this.stars[::jint(level - 1)], "Number")) ? ::jcall((this.stars[::jint(level - 1)]), "intValue_0") : 0);
                this.region_6(graphics, (::jint(this.total + 1) + ::Math.max_2(0, ::Math.min_2(3, score))), 91, 35, ::jint(left + 2), ::jint(top + 98));
            }
        }
        if ((this.total > this.slots)) {
            this.region_6(graphics, ::jint(::jint(this.total + 7) + this.page), 96, 40, ::jint(x + this.positions[::jint(this.positions.len() - 2)]), ::jint(y + this.positions[::jint(this.positions.len() - 1)]));
            for (local i = 0; (i < 2); i++) {
                local offset = ::jint(2 * (::jint(this.slots + i)));
                this.region_6(graphics, ::jint(::jint(this.total + 5) + i), 64, 64, ::jint(x + this.positions[offset]), ::jint(y + this.positions[::jint(offset + 1)]));
            }
        }
    }
}


