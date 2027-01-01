/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Selection and hit areas for a sprite-backed GDevelop title menu. 
export class GDTitleMenu extends Object {
    constructor(horizontal, keyboard, names, bounds) {
        super();
        this.selected = 0;
        this.clicked_ = "";
        this.lastFrame = -1;
        this.focused = false;
        this.initialized = false;
        this.initialVisibility = false;
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = new Array(names.length).fill(false);
        this.bounds = bounds;
    }
    clicked() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.clicked_;
    }
    move(step) {
        for (let i = 0; i < this.names.length; i++) {
            this.selected = jr$rem((this.selected + step + this.names.length) | 0, this.names.length);
            if (!this.disabled[this.selected]) {
                break;
            }
        }
    }
    enable(name, enabled) {
        for (let i = 0; i < this.names.length; i++) {
            if ((this.names[i] === name)) {
                this.disabled[i] = !enabled;
                if (!enabled && this.selected == i) {
                    this.move(1);
                }
            }
        }
    }
    show(layer, visible) {
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer.setVisible(visible);
        this.clicked_ = "";
        this.focused = false;
        this.selected = 0;
        if (this.disabled.length > 0 && this.disabled[0]) {
            this.move(1);
        }
    }
    reset(layer) {
        this.lastFrame = -1;
        for (let i = 0; i < this.disabled.length; i++) {
            this.disabled[i] = false;
        }
        this.show(layer, this.initialVisibility);
    }
    input(state, layer) {
        if (!layer.isVisible() || this.names.length == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        if (this.lastFrame == state.frameIndex()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return !(this.clicked_.length === 0);
        }
        this.lastFrame = state.frameIndex();
        this.clicked_ = "";
        let hit = state.titleHit(layer, this.bounds);
        ;
        if (hit >= 0 && !this.disabled[hit]) {
            this.selected = hit;
            this.focused = true;
            this.clicked_ = this.names[hit];
        }
        else if (this.keyboard) {
            let next = state.justPressed((this.horizontal ? "Right" : "Down")) || state.justPressed((this.horizontal ? "d" : "s"));
            ;
            let previous = state.justPressed((this.horizontal ? "Left" : "Up")) || state.justPressed((this.horizontal ? "a" : "w"));
            ;
            if (next || previous) {
                this.move((next ? 1 : -1));
                this.focused = true;
            }
            if (!this.disabled[this.selected] && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clicked_ = this.names[this.selected];
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return !(this.clicked_.length === 0);
    }
    paint(graphics, x, y) {
        for (let i = 0; i < this.names.length; i++) {
            let index = 2 + 4 * i | 0;
            ;
            let left = x + this.bounds[index] | 0;
            ;
            let top = y + this.bounds[index + 1] | 0;
            ;
            let width = this.bounds[index + 2];
            ;
            let height = this.bounds[index + 3];
            ;
            if (this.disabled[i]) {
                graphics.setColor(0x393939);
                for (let row = 0; row < height; row = row + 3 | 0) {
                    graphics.fillRect(left, (top + row | 0), width, 1);
                }
            }
            else if (this.focused && i == this.selected) {
                graphics.setColor(0xffffff);
                graphics.drawRect((left - 2 | 0), (top - 2 | 0), (width + 3 | 0), (height + 3 | 0));
            }
        }
    }
}
GDTitleMenu.EMPTY = new GDTitleMenu(false, false, [], []);
