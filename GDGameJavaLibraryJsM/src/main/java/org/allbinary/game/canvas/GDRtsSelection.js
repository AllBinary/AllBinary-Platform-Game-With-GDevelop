/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const ArrayList
import { HashSet } from '../../../../java/util/HashSet.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
// Tracks the drag preview independently of the committed selection. 
export class GDRtsSelection extends Object {
    constructor() {
        super(...arguments);
        this.selected = new HashSet();
        this.preview = new HashSet();
        this.startX = 0;
        this.startY = 0;
        this.dragging = false;
        this.additive = false;
        this.subtractive = false;
    }
    reset() {
        this.selected.clear();
        this.preview.clear();
        this.dragging = false;
    }
    contains(unit, pending) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (pending ? this.preview : this.selected).contains(unit);
        ;
    }
    //@Throws(Exception.constructor)
    update(state, units, painter, x, y, button, add, subtract, color) {
        painter.control().beginFrame();
        let pressed = state.pointerDown$overload1(button);
        ;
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
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let left = Math.min(this.startX, x);
        ;
        let right = Math.max(this.startX, x);
        ;
        let top = Math.min(this.startY, y);
        ;
        let bottom = Math.max(this.startY, y);
        ;
        let box = left != right && top != bottom;
        ;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview.clear();
        for (const unit of units) {
            if (unit.isDestroyed()) {
                this.selected.remove(unit);
                continue;
            }
            let anyType = unit.gdObject;
            ;
            let centerX = anyType.CenterX() - unit.spriteOriginX() | 0;
            ;
            let centerY = anyType.CenterY() - unit.spriteOriginY() | 0;
            ;
            let contains = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y));
            ;
            if (contains) {
                this.preview.add(unit);
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview);
            }
            else {
                this.selected.addAll(this.preview);
            }
            this.preview.clear();
            this.dragging = false;
        }
    }
}
