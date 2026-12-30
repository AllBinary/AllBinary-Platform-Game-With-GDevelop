// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashSet;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Tracks the drag preview independently of the committed selection. 
class GDRtsSelection {
    private final selected : HashSet<GDGameLayer> = new HashSet();
    private final preview : HashSet<GDGameLayer> = new HashSet();
    private var startX : Int = 0;
    private var startY : Int = 0;
    private var dragging : Bool = false;
    private var additive : Bool = false;
    private var subtractive : Bool = false;
    public function reset() : Void {
        this.selected.clear();
        this.preview.clear();
        this.dragging = false;
    }

    public function contains(unit : GDGameLayer, pending : Bool) : Bool {
        return ((pending ? this.preview : this.selected)).contains(unit);
    }

    // throws Exception
    public function update(state : GDInstructionState, units : ArrayList<GDGameLayer>, painter : GDGameLayer, x : Int, y : Int, button : String, add : String, subtract : String, color : Int) : Void {
        painter.control().beginFrame();
        final pressed : Bool = state.pointerDown_String(button);
        if (pressed && !this.dragging) {
            this.dragging = true;
            this.startX = x;
            this.startY = y;
            this.additive = state.held(add);
            this.subtractive = state.held(subtract);
            if (!this.additive && !this.subtractive) {
                this.selected.clear();
            }
        }
        if (!this.dragging) {
            return;
        }
        final left : Int = jre.lang.JavaMath.imin(this.startX, x);
        final right : Int = jre.lang.JavaMath.imax(this.startX, x);
        final top : Int = jre.lang.JavaMath.imin(this.startY, y);
        final bottom : Int = jre.lang.JavaMath.imax(this.startY, y);
        final box : Bool = left != right && top != bottom;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview.clear();
        for (jforeachN67029 in jre.lang.JavaIterable.of(units)) {
            var unit : GDGameLayer = jforeachN67029;
            if (unit.isDestroyed()) {
                this.selected.remove(unit);
                continue;
            }
            final anyType : GDObject = unit.gdObject;
            final centerX : Int = jre.lang.JavaNumber.toInt(anyType.CenterX() - unit.spriteOriginX());
            final centerY : Int = jre.lang.JavaNumber.toInt(anyType.CenterY() - unit.spriteOriginY());
            final contains : Bool = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y));
            if (contains) {
                this.preview.add(unit);
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview);
            } else {
                this.selected.addAll(this.preview);
            }
            this.preview.clear();
            this.dragging = false;
        }
    }

    public function new() {
    }
}

