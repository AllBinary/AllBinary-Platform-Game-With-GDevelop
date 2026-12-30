// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Passive GamepadTester row. Only the local input adapter updates controller state. 
::GDGamepadTester <- class(::JObject) {
    static jclassname = "GDGamepadTester";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGamepadTester"];
    state = null;
    controls = null;
    sceneWidth = 0;
    sceneHeight = 0;
    width = 0;
    height = 0;
    player = 0;

    function initFields_GDGamepadTester() {
        ;
        this.controls = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_NONE() {
        if (::GDGamepadTester.jclinitstate[0] != 3) {
            ::jclinit(::GDGamepadTester);
            if (!("GDGamepadTester.NONE" in ::jstatic)) {
                ::jstatic["GDGamepadTester.NONE"] <- null;
                ::jstatic["GDGamepadTester.NONE"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDGamepadTester.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDGamepadTester.jclinitstate[0] != 3) ::jclinit(::GDGamepadTester);
        ::jstatic["GDGamepadTester.NONE"] <- value;
        return value;
    };
    function staticGet_CELL() {
        if (!("GDGamepadTester.CELL" in ::jstatic)) ::jstatic["GDGamepadTester.CELL"] <- 100;
        return ::jstatic["GDGamepadTester.CELL"];
    }
    function staticSet_CELL(value) {
        if (::GDGamepadTester.jclinitstate[0] != 3) ::jclinit(::GDGamepadTester);
        ::jstatic["GDGamepadTester.CELL"] <- value;
        return value;
    };
    function staticGet_MARKER() {
        if (!("GDGamepadTester.MARKER" in ::jstatic)) ::jstatic["GDGamepadTester.MARKER"] <- 16;
        return ::jstatic["GDGamepadTester.MARKER"];
    }
    function staticSet_MARKER(value) {
        if (::GDGamepadTester.jclinitstate[0] != 3) ::jclinit(::GDGamepadTester);
        ::jstatic["GDGamepadTester.MARKER"] <- value;
        return value;
    };
    function staticGet_TRAVEL() {
        if (!("GDGamepadTester.TRAVEL" in ::jstatic)) ::jstatic["GDGamepadTester.TRAVEL"] <- 34;
        return ::jstatic["GDGamepadTester.TRAVEL"];
    }
    function staticSet_TRAVEL(value) {
        if (::GDGamepadTester.jclinitstate[0] != 3) ::jclinit(::GDGamepadTester);
        ::jstatic["GDGamepadTester.TRAVEL"] <- value;
        return value;
    };
    function staticGet_WHITE() {
        if (!("GDGamepadTester.WHITE" in ::jstatic)) ::jstatic["GDGamepadTester.WHITE"] <- 0xffffff;
        return ::jstatic["GDGamepadTester.WHITE"];
    }
    function staticSet_WHITE(value) {
        if (::GDGamepadTester.jclinitstate[0] != 3) ::jclinit(::GDGamepadTester);
        ::jstatic["GDGamepadTester.WHITE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGamepadTester, ["NONE", "CELL", "MARKER", "TRAVEL", "WHITE"]);
    }
    

    function jinit_GDGamepadTester_7(state, player, specs, width, height, sceneWidth, sceneHeight) {
        if (::GDGamepadTester.jclinitstate[0] != 3) ::jclinit(::GDGamepadTester);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGamepadTester();
        this.state = state;
        this.player = player;
        this.width = width;
        this.height = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        foreach (spec in ::jforeach(specs)) {
            if (((spec.len() == 5) && !::jcall(spec[2], "isEmpty_0"))) {
                this.controls.add_1(::GDGamepadTester_Control().jinit_GDGamepadTester_Control_2(state, spec));
            }
        }
        return this;
    }
    

    function connected_0() {
        return !::jcall(this.state.gamepadType_1(this.player), "isEmpty_0");
    }
    

    function direction_0() {
        if (this.state.buttonHeld_2(this.player, "Right")) {
            return "Right";
        }
        if (this.state.buttonHeld_2(this.player, "Left")) {
            return "Left";
        }
        if (this.state.buttonHeld_2(this.player, "Down")) {
            return "Down";
        }
        if (this.state.buttonHeld_2(this.player, "Up")) {
            return "Up";
        }
        return "Default";
    }
    

    function offset_2(right, vertical) {
        return ::Math.round_1(::jtofloat(::jtofloat(::GDGamepadTester.staticGet_TRAVEL()) * this.state.axisValue_3(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal"))));
    }
    

    function draw_7(graphics, control, left, top, scale, alpha, direction) {
        if ((::jcall("Dpad", "equals_1", control.name) && !::jcall(direction, "equals_1", control.frame))) {
            return;
        }
        local down = this.state.buttonHeld_2(this.player, control.button);
        local x = control.x;
        local y = control.y;
        local w = ::GDGamepadTester.staticGet_CELL();
        local h = ::GDGamepadTester.staticGet_CELL();
        if (::jcall("Cursor", "equals_1", control.frame)) {
            local right = ::jcall("RightStick", "equals_1", control.name);
            w = ::GDGamepadTester.staticGet_MARKER();
            h = ::GDGamepadTester.staticGet_MARKER();
            x = ::jint(x + ::jint(((::jint(::GDGamepadTester.staticGet_CELL() - w)) / 2) + this.offset_2(right, false)));
            y = ::jint(y + ::jint(((::jint(::GDGamepadTester.staticGet_CELL() - h)) / 2) + this.offset_2(right, true)));
        } else if (::jcall("Bar", "equals_1", control.frame)) {
            if (!down) {
                return;
            }
            x += (x <= 2147483633 ? 14 : 14 - 4294967296);
            y += (y <= 2147483557 ? 90 : 90 - 4294967296);
            w = 72;
            h = 6;
        }
        local screenX = ::jint(left + ::jint(::Math.round_1(((x).tofloat() * scale))));
        local screenY = ::jint(top + ::jint(::Math.round_1(((y).tofloat() * scale))));
        local screenW = ::jint(::Math.round_1(((w).tofloat() * scale)));
        local screenH = ::jint(::Math.round_1(((h).tofloat() * scale)));
        if ((down && !::jcall("Bar", "equals_1", control.frame))) {
            graphics.setColor_1(::jint(0xfff7bd53));
            graphics.fillRect_4(screenX, screenY, screenW, screenH);
        }
        if ((((alpha == 255) && (screenW == control.image.getSource_0().getWidth_0())) && (screenH == control.image.getSource_0().getHeight_0()))) {
            graphics.drawImage_4(control.image.getSource_0(), screenX, screenY, (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
        } else {
            control.image.draw_7(graphics, screenX, screenY, 0, screenW, screenH, (::jint(alpha << (24 & 31)) | ::GDGamepadTester.staticGet_WHITE()));
        }
    }
    

    function paint_4(graphics, layer, x, y) {
        local alpha = ::jd2i(layer.gdObject.opacity);
        if ((alpha <= 0)) {
            return;
        }
        local availableWidth = graphics.getClipWidth_0();
        local availableHeight = graphics.getClipHeight_0();
        local scale = (((((this.sceneWidth > 0) && (this.sceneHeight > 0)) && (availableWidth > 0)) && (availableHeight > 0)) ? ::Math.min_2(1.0, ::Math.min_2(::jfdiv((availableWidth).tofloat(), ((this.sceneWidth).tofloat()).tofloat()), ::jfdiv((availableHeight).tofloat(), ((this.sceneHeight).tofloat()).tofloat()))) : 1);
        local left = ::jint(::Math.round_1(((x).tofloat() * scale)));
        local top = ::jint(::Math.round_1(((y).tofloat() * scale)));
        local oldColor = graphics.getColor_0();
        local oldFont = graphics.getFont_0();
        local jthrown0 = null;
        try {
            try {
            local online = this.connected_0();
            graphics.setColor_1((online ? ::jint(0xff404040) : ::jint(0xff292929)));
            graphics.fillRect_4(left, top, ::jint(::Math.round_1(((this.width).tofloat() * scale))), ::jint(::Math.round_1(((this.height).tofloat() * scale))));
            local direction = this.direction_0();
            foreach (control in ::jforeach(this.controls)) {
                this.draw_7(graphics, control, left, top, scale, alpha, direction);
            }
            local center = ::jint(left + ::jint(::Math.round_1((65.0 * scale))));
            graphics.setColor_1((online ? ::jint(0xffe4e4e4) : ::jint(0xff989898)));
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), ::Math.max_2(12, ::jd2i(((46.0 * scale))))));
            graphics.drawString_4(("P" + ::jstr(this.player)), center, ::jint(top + ::jd2i(((53.0 * scale)))), (::Graphics.staticGet_HCENTER() | ::Graphics.staticGet_TOP()));
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), ::Math.max_2(9, ::jd2i(((16.0 * scale))))));
            graphics.drawString_4((online ? "Connected" : "Disconnected"), center, ::jint(top + ::jd2i(((123.0 * scale)))), (::Graphics.staticGet_HCENTER() | ::Graphics.staticGet_TOP()));
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            graphics.setFont_1(oldFont);
            graphics.setColor_1(oldColor);
        if (jthrown0 != null) throw jthrown0;
    }
}

::GDGamepadTester_Control <- class(::JObject) {
    static jclassname = "GDGamepadTester_Control";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    name = null;
    frame = null;
    button = null;
    x = 0;
    y = 0;
    image = null;

    function initFields_GDGamepadTester_Control() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDGamepadTester_Control_2(state, spec) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDGamepadTester_Control();
            this.name = spec[0];
            this.frame = spec[1];
            this.image = state.worldImage_1(spec[2])[0];
            this.x = ::jint(::Double.parseDouble_1(spec[3]));
            this.y = ::jint(::Double.parseDouble_1(spec[4]));
            if (::jcall(this.name, "endsWith_1", "_Button")) {
                this.button = ::jcall(this.name, "substring_2", 0, ::jint(::jcall(this.name, "length_0") - 7));
            } else if (::jcall("LeftTrigger", "equals_1", this.name)) {
                this.button = "LT";
            } else if (::jcall("RightTrigger", "equals_1", this.name)) {
                this.button = "RT";
            } else {
                this.button = this.name;
            }
            return this;
        }
}


