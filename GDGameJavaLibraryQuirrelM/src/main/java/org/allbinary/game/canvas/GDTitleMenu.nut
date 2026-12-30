// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Selection and hit areas for a sprite-backed GDevelop title menu. 
::GDTitleMenu <- class(::JObject) {
    static jclassname = "GDTitleMenu";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDTitleMenu"];
    horizontal = false;
    keyboard = false;
    names = null;
    disabled = null;
    bounds = null;
    selected = 0;
    clicked = null;
    lastFrame = 0;
    focused = false;
    initialized = false;
    initialVisibility = false;

    function initFields_GDTitleMenu() {
        ;
        ;
        ;
        ;
        ;
        ;
        this.clicked = "";
        this.lastFrame = ::jint(-1);
        ;
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDTitleMenu.jclinitstate[0] != 3) {
            ::jclinit(::GDTitleMenu);
            if (!("GDTitleMenu.EMPTY" in ::jstatic)) {
                ::jstatic["GDTitleMenu.EMPTY"] <- null;
                ::jstatic["GDTitleMenu.EMPTY"] <- ::GDTitleMenu().jinit_GDTitleMenu_4(false, false, ::jnewarray(0, null), ::jnewarray(0, 0));
            }
        }
        return ::jstatic["GDTitleMenu.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDTitleMenu.jclinitstate[0] != 3) ::jclinit(::GDTitleMenu);
        ::jstatic["GDTitleMenu.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDTitleMenu, ["EMPTY"]);
    }
    

    function jinit_GDTitleMenu_4(horizontal, keyboard, names, bounds) {
        if (::GDTitleMenu.jclinitstate[0] != 3) ::jclinit(::GDTitleMenu);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTitleMenu();
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = ::jnewarray(names.len(), false);
        this.bounds = bounds;
        return this;
    }
    

    function clicked_0() {
        return this.clicked;
    }
    

    function move_1(step) {
        for (local i = 0; (i < this.names.len()); i++) {
            this.selected = ((::jint(::jint(this.selected + step) + this.names.len())) % this.names.len());
            if (!this.disabled[this.selected]) {
                break;
            }
        }
    }
    

    function enable_2(name, enabled) {
        for (local i = 0; (i < this.names.len()); i++) {
            if (::jcall(this.names[i], "equals_1", name)) {
                this.disabled[i] = !enabled;
                if ((!enabled && (this.selected == i))) {
                    this.move_1(1);
                }
            }
        }
    }
    

    function show_2(layer, visible) {
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer.setVisible_1(visible);
        this.clicked = "";
        this.focused = false;
        this.selected = 0;
        if (((this.disabled.len() > 0) && this.disabled[0])) {
            this.move_1(1);
        }
    }
    

    function reset_1(layer) {
        this.lastFrame = ::jint(-1);
        for (local i = 0; (i < this.disabled.len()); i++) {
            this.disabled[i] = false;
        }
        this.show_2(layer, this.initialVisibility);
    }
    

    function input_2(state, layer) {
        if ((!layer.isVisible_0() || (this.names.len() == 0))) {
            return false;
        }
        if ((this.lastFrame == state.frameIndex_0())) {
            return !::jcall(this.clicked, "isEmpty_0");
        }
        this.lastFrame = state.frameIndex_0();
        this.clicked = "";
        local hit = state.titleHit_2(layer, this.bounds);
        if (((hit >= 0) && !this.disabled[hit])) {
            this.selected = hit;
            this.focused = true;
            this.clicked = this.names[hit];
        } else if (this.keyboard) {
            local next = (state.justPressed_1((this.horizontal ? "Right" : "Down")) || state.justPressed_1((this.horizontal ? "d" : "s")));
            local previous = (state.justPressed_1((this.horizontal ? "Left" : "Up")) || state.justPressed_1((this.horizontal ? "a" : "w")));
            if ((next || previous)) {
                this.move_1((next ? 1 : ::jint(-1)));
                this.focused = true;
            }
            if ((!this.disabled[this.selected] && ((state.justPressed_1("Return") || state.justPressed_1("Space"))))) {
                this.clicked = this.names[this.selected];
            }
        }
        return !::jcall(this.clicked, "isEmpty_0");
    }
    

    function paint_3(graphics, x, y) {
        for (local i = 0; (i < this.names.len()); i++) {
            local index = ::jint(2 + ::jint(4 * i));
            local left = ::jint(x + this.bounds[index]);
            local top = ::jint(y + this.bounds[::jint(index + 1)]);
            local width = this.bounds[::jint(index + 2)];
            local height = this.bounds[::jint(index + 3)];
            if (this.disabled[i]) {
                graphics.setColor_1(0x393939);
                for (local row = 0; (row < height); row += (row <= 2147483644 ? 3 : 3 - 4294967296)) {
                    graphics.fillRect_4(left, ::jint(top + row), width, 1);
                }
            } else if ((this.focused && (i == this.selected))) {
                graphics.setColor_1(0xffffff);
                graphics.drawRect_4(::jint(left - 2), ::jint(top - 2), ::jint(width + 3), ::jint(height + 3));
            }
        }
    }
}


