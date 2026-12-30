// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Tracks the drag preview independently of the committed selection. 
::GDRtsSelection <- class(::JObject) {
    static jclassname = "GDRtsSelection";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    selected = null;
    preview = null;
    startX = 0;
    startY = 0;
    dragging = false;
    additive = false;
    subtractive = false;

    function initFields_GDRtsSelection() {
        this.selected = ::HashSet().jinit_HashSet_0();
        this.preview = ::HashSet().jinit_HashSet_0();
        ;
        ;
        ;
        ;
        ;
    }

    function jinit_GDRtsSelection_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRtsSelection();
        return this;
    }
    

    function reset_0() {
        this.selected.clear_0();
        this.preview.clear_0();
        this.dragging = false;
    }
    

    function contains_2(unit, pending) {
        return ::jcall(((pending ? this.preview : this.selected)), "contains_1", unit);
    }
    

    function update_9(state, units, painter, x, y, button, add, subtract, color) {
        painter.control_0().beginFrame_0();
        local pressed = state.pointerDown_1(button);
        if ((pressed && !this.dragging)) {
            this.dragging = true;
            this.startX = x;
            this.startY = y;
            this.additive = state.held_1(add);
            this.subtractive = state.held_1(subtract);
            if ((!this.additive && !this.subtractive)) {
                this.selected.clear_0();
            }
        }
        if (!this.dragging) {
            return;
        }
        local left = ::Math.min_2(this.startX, x);
        local right = ::Math.max_2(this.startX, x);
        local top = ::Math.min_2(this.startY, y);
        local bottom = ::Math.max_2(this.startY, y);
        local box = ((left != right) && (top != bottom));
        if ((pressed && box)) {
            painter.control_0().rectangle_5(left, top, right, bottom, color);
        }
        this.preview.clear_0();
        foreach (unit in ::jforeach(units)) {
            if (unit.isDestroyed_0()) {
                this.selected.remove_1(unit);
                continue;
            }
            local anyType = unit.gdObject;
            local centerX = ::jint(anyType.CenterX_0() - unit.spriteOriginX_0());
            local centerY = ::jint(anyType.CenterY_0() - unit.spriteOriginY_0());
            local contains = (box ? ((((centerX >= left) && (centerX <= right)) && (centerY >= top)) && (centerY <= bottom)) : unit.pathContains_2(x, y));
            if (contains) {
                this.preview.add_1(unit);
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll_1(this.preview);
            } else {
                this.selected.addAll_1(this.preview);
            }
            this.preview.clear_0();
            this.dragging = false;
        }
    }
}


