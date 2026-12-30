// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Score and retry controls for the GameOverDialog extension. 
::GDGameOverDialog <- class(::JObject) {
    static jclassname = "GDGameOverDialog";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameOverDialog"];
    header = null;
    highScore = null;
    retry = null;
    maximum = 0;
    bounds = null;
    ready = false;
    scoreLabel = null;
    challenge = null;

    function initFields_GDGameOverDialog() {
        ;
        ;
        ;
        ;
        ;
        ;
        this.scoreLabel = "";
        this.challenge = "";
    }
    function staticGet_EMPTY() {
        if (::GDGameOverDialog.jclinitstate[0] != 3) {
            ::jclinit(::GDGameOverDialog);
            if (!("GDGameOverDialog.EMPTY" in ::jstatic)) {
                ::jstatic["GDGameOverDialog.EMPTY"] <- null;
                ::jstatic["GDGameOverDialog.EMPTY"] <- ::GDGameOverDialog().jinit_GDGameOverDialog_5("", "", "", 0, ::jnewarray(0, 0));
            }
        }
        return ::jstatic["GDGameOverDialog.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDGameOverDialog.jclinitstate[0] != 3) ::jclinit(::GDGameOverDialog);
        ::jstatic["GDGameOverDialog.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameOverDialog, ["EMPTY"]);
    }
    

    function jinit_GDGameOverDialog_5(header, highScore, retry, maximum, bounds) {
        if (::GDGameOverDialog.jclinitstate[0] != 3) ::jclinit(::GDGameOverDialog);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameOverDialog();
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
        return this;
    }
    

    function reset_0() {
        this.ready = false;
    }
    

    function setScore_1(score) {
        this.scoreLabel = (("You got " + ::jstr(score)) + " points!");
        this.challenge = ((score < this.maximum) ? (("Can you get " + ::jstr(this.maximum)) + " points?") : this.highScore);
        this.ready = true;
    }
    

    function retryClicked_2(state, layer) {
        return ((this.ready && layer.isVisible_0()) && (state.titleHit_2(layer, this.bounds) == 0));
    }
    

    function paint_5(graphics, x, y, width, height) {
        if (((((!this.ready || (width <= 0)) || (height <= 0)) || (this.bounds[0] <= 0)) || (this.bounds[1] <= 0))) {
            return;
        }
        local font = graphics.getFont_0();
        local color = graphics.getColor_0();
        local jthrown0 = null;
        try {
            try {
            local center = ::jint(x + (width / 2));
            ::GDSettingsDialog.box_6(graphics, x, y, width, height, 0x20213b);
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), ::Math.max_2(12, (height / 11))));
            ::GDSettingsDialog.center_4(graphics, this.header, center, ::jint(y + (height / 4)));
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), ::Math.max_2(10, (height / 16))));
            ::GDSettingsDialog.center_4(graphics, this.scoreLabel, center, ::jint(y + (::jint(height * 2) / 5)));
            ::GDSettingsDialog.center_4(graphics, this.challenge, center, ::jint(y + (::jint(height * 3) / 5)));
            local left = ::jint(x + ::jint(::jint(this.bounds[2] * width) / this.bounds[0]));
            local top = ::jint(y + ::jint(::jint(this.bounds[3] * height) / this.bounds[1]));
            local w = ::jint(::jint(this.bounds[4] * width) / this.bounds[0]);
            local h = ::jint(::jint(this.bounds[5] * height) / this.bounds[1]);
            ::GDSettingsDialog.box_6(graphics, left, top, w, h, 0x783ac2);
            ::GDSettingsDialog.center_4(graphics, this.retry, ::jint(left + (w / 2)), ::jint(top + (h / 2)));
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            graphics.setFont_1(font);
            graphics.setColor_1(color);
        if (jthrown0 != null) throw jthrown0;
    }
}


