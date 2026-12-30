// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
::GDDialogueBox <- class(::JObject) {
    static jclassname = "GDDialogueBox";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDDialogueBox"];
    lines = null;
    ids = null;
    labels = null;
    starts = null;
    ends = null;
    initialSpeed = 0.0;
    openOnAdd = false;
    anywhere = false;
    initialPause = false;
    escape = false;
    initialPortrait = false;
    closeAtEnd = false;
    controls = false;
    widthMode = null;
    spacing = 0;
    style = null;
    bounds = null;
    current = 0;
    focused = 0;
    speed = 0.0;
    revealed = 0.0;
    priorScale = 0.0;
    open = false;
    pause = false;
    portrait = false;
    pendingClose = false;
    layoutDirty = false;
    picked = null;
    inputFrame = 0;
    openedFrame = 0;
    pickedFrame = 0;
    advancedFrame = 0;
    typedFrame = 0;
    finishedFrame = 0;

    function initFields_GDDialogueBox() {
        this.lines = ::ArrayList().jinit_ArrayList_0();
        this.ids = ::ArrayList().jinit_ArrayList_0();
        this.labels = ::ArrayList().jinit_ArrayList_0();
        this.starts = ::ArrayList().jinit_ArrayList_0();
        this.ends = ::ArrayList().jinit_ArrayList_0();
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
        this.bounds = ::jnewarray(0, 0);
        ;
        ;
        ;
        ;
        this.priorScale = 1.0;
        ;
        ;
        ;
        ;
        ;
        this.picked = "";
        this.inputFrame = ::jint(-1);
        this.openedFrame = ::jint(-1);
        this.pickedFrame = ::jint(-1);
        this.advancedFrame = ::jint(-1);
        this.typedFrame = ::jint(-1);
        this.finishedFrame = ::jint(-1);
    }
    function staticGet_EMPTY() {
        if (::GDDialogueBox.jclinitstate[0] != 3) {
            ::jclinit(::GDDialogueBox);
            if (!("GDDialogueBox.EMPTY" in ::jstatic)) {
                ::jstatic["GDDialogueBox.EMPTY"] <- null;
                ::jstatic["GDDialogueBox.EMPTY"] <- ::GDDialogueBox().jinit_GDDialogueBox_11(0, false, false, false, false, false, false, false, "", 0, ::jnewarray(0, 0));
            }
        }
        return ::jstatic["GDDialogueBox.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.EMPTY"] <- value;
        return value;
    };
    function staticGet_WIDTH() {
        if (!("GDDialogueBox.WIDTH" in ::jstatic)) ::jstatic["GDDialogueBox.WIDTH"] <- 0;
        return ::jstatic["GDDialogueBox.WIDTH"];
    }
    function staticSet_WIDTH(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.WIDTH"] <- value;
        return value;
    };
    function staticGet_HEIGHT() {
        if (!("GDDialogueBox.HEIGHT" in ::jstatic)) ::jstatic["GDDialogueBox.HEIGHT"] <- 1;
        return ::jstatic["GDDialogueBox.HEIGHT"];
    }
    function staticSet_HEIGHT(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.HEIGHT"] <- value;
        return value;
    };
    function staticGet_BODY_LEFT() {
        if (!("GDDialogueBox.BODY_LEFT" in ::jstatic)) ::jstatic["GDDialogueBox.BODY_LEFT"] <- 2;
        return ::jstatic["GDDialogueBox.BODY_LEFT"];
    }
    function staticSet_BODY_LEFT(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.BODY_LEFT"] <- value;
        return value;
    };
    function staticGet_BODY_TOP() {
        if (!("GDDialogueBox.BODY_TOP" in ::jstatic)) ::jstatic["GDDialogueBox.BODY_TOP"] <- 3;
        return ::jstatic["GDDialogueBox.BODY_TOP"];
    }
    function staticSet_BODY_TOP(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.BODY_TOP"] <- value;
        return value;
    };
    function staticGet_BODY_WIDTH() {
        if (!("GDDialogueBox.BODY_WIDTH" in ::jstatic)) ::jstatic["GDDialogueBox.BODY_WIDTH"] <- 4;
        return ::jstatic["GDDialogueBox.BODY_WIDTH"];
    }
    function staticSet_BODY_WIDTH(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.BODY_WIDTH"] <- value;
        return value;
    };
    function staticGet_FULL_LEFT() {
        if (!("GDDialogueBox.FULL_LEFT" in ::jstatic)) ::jstatic["GDDialogueBox.FULL_LEFT"] <- 5;
        return ::jstatic["GDDialogueBox.FULL_LEFT"];
    }
    function staticSet_FULL_LEFT(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.FULL_LEFT"] <- value;
        return value;
    };
    function staticGet_BUTTON_WIDTH() {
        if (!("GDDialogueBox.BUTTON_WIDTH" in ::jstatic)) ::jstatic["GDDialogueBox.BUTTON_WIDTH"] <- 6;
        return ::jstatic["GDDialogueBox.BUTTON_WIDTH"];
    }
    function staticSet_BUTTON_WIDTH(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.BUTTON_WIDTH"] <- value;
        return value;
    };
    function staticGet_BUTTON_HEIGHT() {
        if (!("GDDialogueBox.BUTTON_HEIGHT" in ::jstatic)) ::jstatic["GDDialogueBox.BUTTON_HEIGHT"] <- 7;
        return ::jstatic["GDDialogueBox.BUTTON_HEIGHT"];
    }
    function staticSet_BUTTON_HEIGHT(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.BUTTON_HEIGHT"] <- value;
        return value;
    };
    function staticGet_SIDE_MARGIN() {
        if (!("GDDialogueBox.SIDE_MARGIN" in ::jstatic)) ::jstatic["GDDialogueBox.SIDE_MARGIN"] <- 8;
        return ::jstatic["GDDialogueBox.SIDE_MARGIN"];
    }
    function staticSet_SIDE_MARGIN(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.SIDE_MARGIN"] <- value;
        return value;
    };
    function staticGet_MINIMUM_WIDTH() {
        if (!("GDDialogueBox.MINIMUM_WIDTH" in ::jstatic)) ::jstatic["GDDialogueBox.MINIMUM_WIDTH"] <- 9;
        return ::jstatic["GDDialogueBox.MINIMUM_WIDTH"];
    }
    function staticSet_MINIMUM_WIDTH(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.MINIMUM_WIDTH"] <- value;
        return value;
    };
    function staticGet_GAP() {
        if (!("GDDialogueBox.GAP" in ::jstatic)) ::jstatic["GDDialogueBox.GAP"] <- 10;
        return ::jstatic["GDDialogueBox.GAP"];
    }
    function staticSet_GAP(value) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::jstatic["GDDialogueBox.GAP"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDDialogueBox, ["EMPTY", "WIDTH", "HEIGHT", "BODY_LEFT", "BODY_TOP", "BODY_WIDTH", "FULL_LEFT", "BUTTON_WIDTH", "BUTTON_HEIGHT", "SIDE_MARGIN", "MINIMUM_WIDTH", "GAP"]);
    }
    

    function jinit_GDDialogueBox_11(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style) {
        if (::GDDialogueBox.jclinitstate[0] != 3) ::jclinit(::GDDialogueBox);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDDialogueBox();
        this.initialSpeed = speed;
        this.openOnAdd = openOnAdd;
        this.anywhere = anywhere;
        this.initialPause = pause;
        this.escape = escape;
        this.initialPortrait = portrait;
        this.closeAtEnd = closeAtEnd;
        this.controls = controls;
        this.widthMode = widthMode;
        this.spacing = spacing;
        this.style = style;
        this.reset_0();
        return this;
    }
    

    function reset_0() {
        this.clear_0();
        this.open = false;
        this.pause = this.initialPause;
        this.portrait = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = ::jint(-1);
        this.openedFrame = ::jint(-1);
        this.pickedFrame = ::jint(-1);
        this.finishedFrame = ::jint(-1);
        this.advancedFrame = ::jint(-1);
        this.typedFrame = ::jint(-1);
        this.picked = "";
    }
    

    function clear_0() {
        this.lines.clear_0();
        this.ids.clear_0();
        this.labels.clear_0();
        this.current = 0;
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        this.bounds = ::jnewarray(0, 0);
    }
    

    function setPause_2(state, pause) {
        if ((this.open && (this.pause != pause))) {
            if (pause) {
                this.priorScale = state.timeScale;
                state.timeScale = 0.0;
            } else {
                state.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }
    

    function setPortrait_1(portrait) {
        this.portrait = portrait;
        this.layoutDirty = true;
    }
    

    function setSpeed_1(speed) {
        this.speed = speed;
        if ((speed <= 0.0)) {
            this.skip_0();
        }
    }
    

    function open_1(state) {
        if ((!this.open && this.pause)) {
            this.priorScale = state.timeScale;
            state.timeScale = 0.0;
        }
        this.open = true;
        this.openedFrame = state.frameIndex_0();
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine_0();
    }
    

    function close_1(state) {
        if ((this.open && this.pause)) {
            state.timeScale = this.priorScale;
        }
        this.open = false;
        this.pendingClose = false;
    }
    

    function addLine_5(state, speaker, body, portrait, replace) {
        if (replace) {
            this.clear_0();
        }
        this.lines.add_1(::GDDialogueBox_Line().jinit_GDDialogueBox_Line_3(speaker, body, portrait));
        this.pendingClose = false;
        if ((!this.open && ((this.openOnAdd || replace)))) {
            this.open_1(state);
        } else if ((this.lines.size_0() == 1)) {
            this.loadLine_0();
        }
    }
    

    function addChoice_2(id, label) {
        this.ids.add_1(id);
        this.labels.add_1(label);
        this.layoutDirty = true;
    }
    

    function loadLine_0() {
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        if ((this.speed <= 0.0)) {
            this.skip_0();
        }
    }
    

    function skip_0() {
        if ((this.current < this.lines.size_0())) {
            this.revealed = (::jcall(this.lines.get_1(this.current).body, "length_0")).tofloat();
        }
    }
    

    function typing_0() {
        return ((this.open && (this.current < this.lines.size_0())) && (this.revealed < (::jcall(this.lines.get_1(this.current).body, "length_0")).tofloat()));
    }
    

    function waiting_0() {
        return (((this.open && !this.typing_0()) && (::jint(this.current + 1) == this.lines.size_0())) && !::jcall(this.ids, "isEmpty_0"));
    }
    

    function isOpen_0() {
        return this.open;
    }
    

    function finished_1(frame) {
        return (this.finishedFrame == frame);
    }
    

    function advanced_1(frame) {
        return (this.advancedFrame == frame);
    }
    

    function typed_1(frame) {
        return (this.typedFrame == frame);
    }
    

    function chose_1(frame) {
        return (this.pickedFrame == frame);
    }
    

    function picked_1(frame) {
        return (this.chose_1(frame) ? this.picked : "");
    }
    

    function focusedChoice_0() {
        return (this.waiting_0() ? this.ids.get_1(this.focused) : "");
    }
    

    function speaker_0() {
        return (::jcall(this.lines, "isEmpty_0") ? "" : this.lines.get_1(this.current).speaker);
    }
    

    function portrait_0() {
        return (::jcall(this.lines, "isEmpty_0") ? "" : this.lines.get_1(this.current).portrait);
    }
    

    function lineIndex_0() {
        return this.current;
    }
    

    function lineCount_0() {
        return this.lines.size_0();
    }
    

    function advance_1(state) {
        if ((!this.open || ::jcall(this.lines, "isEmpty_0"))) {
            return;
        }
        if (this.typing_0()) {
            this.skip_0();
        } else if (this.waiting_0()) {
            this.picked = this.ids.get_1(this.focused);
            this.pickedFrame = state.frameIndex_0();
            this.clear_0();
            this.pendingClose = this.closeAtEnd;
        } else if ((::jint(this.current + 1) < this.lines.size_0())) {
            this.current += (this.current != 2147483647 ? 1 : -4294967295);
            this.advancedFrame = state.frameIndex_0();
            this.loadLine_0();
        } else {
            this.finishedFrame = state.frameIndex_0();
            this.clear_0();
            if (this.closeAtEnd) {
                this.close_1(state);
            }
        }
    }
    

    function input_2(state, layer) {
        local frame = state.frameIndex_0();
        if ((!this.open || (this.inputFrame == frame))) {
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close_1(state);
            return;
        }
        if (this.typing_0()) {
            local before = ::jd2i(this.revealed);
            this.revealed = ::Math.min_2(::jcall(this.lines.get_1(this.current).body, "length_0"), (this.revealed + (this.speed * state.dialogueDelta)));
            if ((::jd2i(this.revealed) > before)) {
                this.typedFrame = frame;
            }
        }
        if ((((!this.controls || !layer.isVisible_0()) || !state.layerVisible_1(layer.gdObject.gdLayerName)) || ((frame - this.openedFrame) < 2))) {
            return;
        }
        if ((this.escape && state.justPressed_1("Escape"))) {
            this.close_1(state);
            return;
        }
        if (this.waiting_0()) {
            if ((this.bounds.len() != ::jint(2 + ::jint(4 * this.ids.size_0())))) {
                this.choiceBounds_2(layer.getYP_0(), ::jnewarray(0, 0));
            }
            local hit = state.titleHit_2(layer, this.bounds);
            if ((hit >= 0)) {
                this.focused = hit;
                this.advance_1(state);
                return;
            }
            if ((state.justPressed_1("Up") || state.justPressed_1("w"))) {
                this.focused = ((::jint(::jint(this.focused + this.ids.size_0()) - 1)) % this.ids.size_0());
            } else if ((state.justPressed_1("Down") || state.justPressed_1("s"))) {
                this.focused = ((::jint(this.focused + 1)) % this.ids.size_0());
            }
        } else if ((this.anywhere ? state.hasDialogueClick_0() : state.clicked_1(layer))) {
            this.advance_1(state);
            return;
        }
        if ((state.justPressed_1("Space") || state.justPressed_1("Return"))) {
            this.advance_1(state);
        }
    }
    

    function choiceBounds_2(originY, measured) {
        local width = this.style[::GDDialogueBox.staticGet_WIDTH()];
        local height = this.style[::GDDialogueBox.staticGet_HEIGHT()];
        local margin = this.style[::GDDialogueBox.staticGet_SIDE_MARGIN()];
        local h = this.style[::GDDialogueBox.staticGet_BUTTON_HEIGHT()];
        local stack = ::jint(::jint(this.ids.size_0() * (::jint(h + this.spacing))) - this.spacing);
        local gap = this.style[::GDDialogueBox.staticGet_GAP()];
        local top = ((originY >= ::jint(::jint(stack + gap) + 8)) ? ::jint(::jint(-stack) - gap) : ::jint(height + gap));
        local shape = ::jnewarray(::jint(2 + ::jint(4 * this.ids.size_0())), 0);
        shape[0] = width;
        shape[1] = height;
        local widest = 0;
        foreach (label in ::jforeach(measured)) {
            widest = ::Math.max_2(widest, label);
        }
        for (local i = 0; (i < this.ids.size_0()); i++) {
            local w = this.style[::GDDialogueBox.staticGet_BUTTON_WIDTH()];
            if (((i < measured.len()) && ::jcall(this.widthMode, "startsWith_1", "Fit to"))) {
                local text = (::jcall(this.widthMode, "equals_1", "Fit to each label") ? measured[i] : widest);
                w = ::Math.min_2(::jint(width - ::jint(2 * margin)), ::Math.max_2(this.style[::GDDialogueBox.staticGet_MINIMUM_WIDTH()], ::jint(text + h)));
            }
            local start = ::jint(2 + ::jint(i * 4));
            shape[start] = ::jint(::jint(width - margin) - w);
            shape[::jint(start + 1)] = ::jint(top + ::jint(i * (::jint(h + this.spacing))));
            shape[::jint(start + 2)] = w;
            shape[::jint(start + 3)] = h;
        }
        this.bounds = shape;
    }
    

    function layoutBodyText_3(text, font, width) {
        this.starts.clear_0();
        this.ends.clear_0();
        local first = 0;
        while ((first < ::jcall(text, "length_0"))) {
            local end = first;
            local space = ::jint(-1);
            while (((end < ::jcall(text, "length_0")) && (::jcall(text, "charAt_1", end) != '\n'))) {
                if (((end > first) && (font.stringWidth_1(::jcall(text, "substring_2", first, ::jint(end + 1))) > width))) {
                    break;
                }
                if ((::jcall(text, "charAt_1", end) == ' ')) {
                    space = end;
                }
                end += (end != 2147483647 ? 1 : -4294967295);
            }
            if ((((end < ::jcall(text, "length_0")) && (::jcall(text, "charAt_1", end) != '\n')) && (space > first))) {
                end = space;
            }
            this.starts.add_1(first);
            this.ends.add_1(end);
            first = end;
            while (((first < ::jcall(text, "length_0")) && (::jcall(text, "charAt_1", first) == ' '))) {
                first += (first != 2147483647 ? 1 : -4294967295);
            }
            if (((first < ::jcall(text, "length_0")) && (::jcall(text, "charAt_1", first) == '\n'))) {
                first += (first != 2147483647 ? 1 : -4294967295);
            }
        }
    }
    

    function paint_5(graphics, x, y, width, height) {
        if ((((!this.open || ::jcall(this.lines, "isEmpty_0")) || (width <= 0)) || (height <= 0))) {
            return;
        }
        local line = this.lines.get_1(this.current);
        local previous = graphics.getFont_0();
        local color = graphics.getColor_0();
        local sx = ::jfdiv((width).tofloat(), ((this.style[::GDDialogueBox.staticGet_WIDTH()]).tofloat()).tofloat());
        local sy = ::jfdiv((height).tofloat(), ((this.style[::GDDialogueBox.staticGet_HEIGHT()]).tofloat()).tofloat());
        local hasPortrait = ((this.portrait && !::jcall(line.portrait, "isEmpty_0")) && (this.style[::GDDialogueBox.staticGet_FULL_LEFT()] < this.style[::GDDialogueBox.staticGet_BODY_LEFT()]));
        local left = (hasPortrait ? this.style[::GDDialogueBox.staticGet_BODY_LEFT()] : this.style[::GDDialogueBox.staticGet_FULL_LEFT()]);
        local textWidth = ::Math.max_2(1, ::jd2i(((((::jint(::jint(this.style[::GDDialogueBox.staticGet_BODY_WIDTH()] + this.style[::GDDialogueBox.staticGet_BODY_LEFT()]) - left))).tofloat() * sx))));
        local top = ::jint(y + ::jd2i((((this.style[::GDDialogueBox.staticGet_BODY_TOP()]).tofloat() * sy))));
        local accent = ((this.style[::GDDialogueBox.staticGet_WIDTH()] > 800) ? 0x296451 : 0x246181);
        local jthrown0 = null;
        try {
            try {
            local normal = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), ::Math.max_2(10, (height / 11)));
            local bold = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), ::Math.max_2(10, (height / 11)));
            if (this.layoutDirty) {
                this.layoutBodyText_3(line.body, normal, textWidth);
                local widths = ::jnewarray(this.labels.size_0(), 0);
                for (local i = 0; (i < widths.len()); i++) {
                    widths[i] = ::jd2i(::Math.ceil_1((sx != 0 ? bold.stringWidth_1(this.labels.get_1(i)) / sx : ::jfdiv(bold.stringWidth_1(this.labels.get_1(i)), sx))));
                }
                this.choiceBounds_2(::jd2i(((sy != 0 ? ((y).tofloat()).tofloat() / sy : ::jfdiv(((y).tofloat()).tofloat(), sy)))), widths);
                this.layoutDirty = false;
            }
            ::GDSettingsDialog.box_6(graphics, x, ::jint(y + (height / 8)), width, (::jint(height * 7) / 8), accent);
            ::GDSettingsDialog.box_6(graphics, ::jint(x + 4), ::jint(::jint(y + (height / 8)) + 4), ::jint(width - 8), ::jint((::jint(height * 7) / 8) - 8), 0x162338);
            graphics.setFont_1(bold);
            if (!::jcall(line.speaker, "isEmpty_0")) {
                local plate = ::Math.min_2((::jint(width * 4) / 5), ::Math.max_2((width / 4), (bold.stringWidth_1(line.speaker) + 40)));
                ::GDSettingsDialog.box_6(graphics, ::jint(x + (width / 16)), y, plate, (height / 4), accent);
                ::GDSettingsDialog.center_4(graphics, line.speaker, ::jint(::jint(x + (width / 16)) + (plate / 2)), ::jint(y + (height / 8)));
            }
            if (hasPortrait) {
                local inset = ::jint(x + ::jd2i((((this.style[::GDDialogueBox.staticGet_FULL_LEFT()]).tofloat() * sx))));
                local size = ::jint(::jd2i(((((::jint(left - this.style[::GDDialogueBox.staticGet_FULL_LEFT()]))).tofloat() * sx))) - 14);
                ::GDSettingsDialog.box_6(graphics, inset, top, size, size, accent);
                ::GDSettingsDialog.center_4(graphics, line.portrait, ::jint(inset + (size / 2)), ::jint(top + (size / 2)));
            }
            graphics.setFont_1(normal);
            for (local i = 0; (i < this.starts.size_0()); i++) {
                local start = this.starts.get_1(i);
                local end = ::Math.min_2(this.ends.get_1(i), ::jd2i(this.revealed));
                if ((end <= start)) {
                    continue;
                }
                ::GDSettingsDialog.text_5(graphics, ::jcall(line.body, "substring_2", start, end), ::jint(x + ::jd2i((((left).tofloat() * sx)))), ::jint(::jint(top + ::jint(i * normal.getHeight_0())) + (normal.getHeight_0() / 2)), 0xffffff);
            }
            if (this.waiting_0()) {
                graphics.setFont_1(bold);
                for (local i = 0; (i < this.ids.size_0()); i++) {
                    local start = ::jint(2 + ::jint(4 * i));
                    local bx = ::jint(x + ::jd2i((((this.bounds[start]).tofloat() * sx))));
                    local by = ::jint(y + ::jd2i((((this.bounds[::jint(start + 1)]).tofloat() * sy))));
                    local w = ::jd2i((((this.bounds[::jint(start + 2)]).tofloat() * sx)));
                    local h = ::jd2i((((this.bounds[::jint(start + 3)]).tofloat() * sy)));
                    ::GDSettingsDialog.box_6(graphics, bx, by, w, h, ((i == this.focused) ? 0x8c5b26 : accent));
                    ::GDSettingsDialog.center_4(graphics, this.labels.get_1(i), ::jint(bx + (w / 2)), ::jint(by + (h / 2)));
                }
            } else if (!this.typing_0()) {
                ::GDSettingsDialog.text_5(graphics, ">", ::jint(::jint(x + width) - 46), ::jint(::jint(y + height) - 34), 0xffdc84);
            }
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            graphics.setFont_1(previous);
            graphics.setColor_1(color);
        if (jthrown0 != null) throw jthrown0;
    }
}

::GDDialogueBox_Line <- class(::JObject) {
    static jclassname = "GDDialogueBox_Line";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    speaker = null;
    body = null;
    portrait = null;

    function initFields_GDDialogueBox_Line() {
            ;
            ;
            ;
    }
        

        function jinit_GDDialogueBox_Line_3(speaker, body, portrait) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDDialogueBox_Line();
            this.speaker = speaker;
            this.body = body;
            this.portrait = portrait;
            return this;
        }
}


