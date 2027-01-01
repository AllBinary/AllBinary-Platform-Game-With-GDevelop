/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$ldiv(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a, b) { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
export class GDCharacterSelector extends Object {
    static button(g, bounds, index, x, y, label) {
        let start = 2 + index * 4 | 0;
        ;
        let left = x + bounds[start] | 0;
        ;
        let top = y + bounds[start + 1] | 0;
        ;
        let width = bounds[start + 2];
        ;
        let height = bounds[start + 3];
        ;
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
        GDSettingsDialog.center(g, label, (left + (width / 2 | 0) | 0), (top + (height / 2 | 0) | 0));
    }
    constructor(labels, bounds, animations) {
        super();
        this.cards = new ArrayList();
        this.focused_ = 0;
        this.selected_ = "";
        this.lockedChoice_ = "";
        this.selectedFrame = -1;
        this.lockedFrame = -1;
        this.inputFrame = -1;
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
    }
    reset() {
        this.cards.clear();
        this.focused_ = 0;
        this.selected_ = "";
        this.lockedChoice_ = "";
        this.selectedFrame = -1;
        this.lockedFrame = -1;
        this.inputFrame = -1;
    }
    find(id) {
        for (let index = 0; index < this.cards.length; index++) {
            if ((id === this.cards.get(index).id)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return index;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return -1;
    }
    //@Throws(Exception.constructor)
    add(state, card) {
        for (const frames of this.animations) {
            if (frames.length > 1 && (frames[0] === card.animation)) {
                card.images = new Array(frames.length - 1).fill(null);
                for (let i = 1; i < frames.length; i++) {
                    card.images[i - 1] = state.worldImage(frames[i])[0];
                }
                break;
            }
        }
        let index = this.find(card.id);
        ;
        if (index < 0) {
            this.cards.add(card);
        }
        else {
            this.cards.set(index, card);
        }
    }
    confirm(card, frame) {
        if (card.locked) {
            this.lockedChoice_ = card.id;
            this.lockedFrame = frame;
        }
        else {
            this.selected_ = card.id;
            this.selectedFrame = frame;
        }
    }
    input(state, layer) {
        let frame = state.frameIndex();
        ;
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.inputFrame = frame;
        let hit = state.titleHit(layer, this.bounds);
        ;
        if (hit == 0 || state.justPressed("Left") || state.justPressed("a")) {
            this.focused_ = jr$rem((this.focused_ + this.cards.length - 1) | 0, this.cards.length);
        }
        else if (hit == 1 || state.justPressed("Right") || state.justPressed("d")) {
            this.focused_ = jr$rem((this.focused_ + 1) | 0, this.cards.length);
        }
        if (hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")) {
            this.confirm(this.cards.get(this.focused_), frame);
        }
    }
    //@Throws(Exception.constructor)
    process(data, layer, operation) {
        let frame = data.state.frameIndex();
        ;
        if (("WasItemSelected" === operation) || ("WasLockedItemChosen" === operation)) {
            this.input(data.state, layer);
            //if statement needs to be on the same line and ternary does not work the same way.
            return (("WasItemSelected" === operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
        }
        let id = data.text(data.p(1));
        ;
        if (("AddItem" === operation)) {
            this.add(data.state, new GDCharacterSelector.Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        let index = this.find(id);
        ;
        if (index < 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let card = this.cards.get(index);
        ;
        switch (operation) {
            case "SetItemStats": {
                for (let i = 0; i < card.stats.length; i++) {
                    card.stats[i] = Math.max(0, Math.min(100, jr$l2i(jr$d2l(Math.round(data.n((i + 2 | 0)))))));
                }
                break;
            }
            case "LockItem": {
                card.locked = jr$seqi("yes", data.p(2)) || jr$seqi("true", data.p(2));
                card.price = jr$d2i(data.n(3));
                break;
            }
            case "SelectItem": {
                this.selected_ = id;
                this.focused_ = index;
                break;
            }
            case "FocusItem": {
                this.focused_ = index;
                break;
            }
            case "ChooseItem": {
                this.confirm(card, frame);
                break;
            }
            case "IsItemLocked": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return card.locked;
            }
            default: {
                //if statement needs to be on the same line and ternary does not work the same way.
                return false;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    selected() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.selected_;
    }
    lockedChoice() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.lockedChoice_;
    }
    focused() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.cards.isEmpty() ? "" : this.cards.get(this.focused_).id);
    }
    paint(g, x, y) {
        if (this.cards.isEmpty()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let original = g.getFont();
        ;
        let color = g.getColor();
        ;
        try {
            let center = x + (this.bounds[0] / 2 | 0) | 0;
            ;
            GDSettingsDialog.box(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
            GDSettingsDialog.center(g, this.labels[0], center, (y + 66 | 0));
            for (let delta = -1; delta <= 1; delta++) {
                if ((Math.abs(delta) | 0) >= this.cards.length) {
                    continue;
                }
                let card = this.cards.get(Math.floorMod((this.focused_ + delta | 0), this.cards.length));
                ;
                let mid = center + delta * 258 | 0;
                ;
                let top = y + 128 + 28 * Math.abs(delta) | 0;
                ;
                let width = (delta == 0 ? 268 : 190);
                ;
                let height = (delta == 0 ? 362 : 304);
                ;
                GDSettingsDialog.box(g, (mid - (width / 2 | 0) - 3 | 0), (top - 3 | 0), (width + 6 | 0), (height + 6 | 0), (delta == 0 ? 0xe9c064 : 0x344869));
                GDSettingsDialog.box(g, (mid - (width / 2 | 0) | 0), top, width, height, 0x223957);
                if (card.images.length > 0) {
                    let image = card.images[jr$l2i(jr$lrem((jr$ldiv(Date.now(), 120)), card.images.length))];
                    ;
                    let size = (delta == 0 ? 128 : 92);
                    ;
                    let imageWidth = image.getSource().getWidth();
                    ;
                    let imageHeight = image.getSource().getHeight();
                    ;
                    let largest = Math.max(1, Math.max(imageWidth, imageHeight));
                    ;
                    let w = jr$div(jr$imul(imageWidth, size), largest);
                    ;
                    let h = jr$div(jr$imul(imageHeight, size), largest);
                    ;
                    image.draw$overload1(g, (mid - (w / 2 | 0) | 0), (top + 20 + ((size - h | 0) / 2 | 0) | 0), 0, w, h);
                }
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
                GDSettingsDialog.center(g, card.name, mid, (top + height - 176 | 0));
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
                GDSettingsDialog.center(g, card.description, mid, (top + height - 148 | 0));
                for (let i = 0; i < card.stats.length; i++) {
                    let row = top + height - 112 + 27 * i | 0;
                    ;
                    let start = mid - (width / 2 | 0) + 82 | 0;
                    ;
                    GDSettingsDialog.center(g, this.labels[i + 1], (mid - (width / 2 | 0) + 44 | 0), row);
                    GDSettingsDialog.box(g, start, (row - 5 | 0), (width - 100 | 0), 10, 0x14263e);
                    GDSettingsDialog.box(g, start, (row - 5 | 0), (jr$imul((width - 100), card.stats[i]) / 100 | 0), 10, 0x50d6bc);
                }
                if (card.locked || (this.selected_ === card.id)) {
                    GDSettingsDialog.center(g, (card.locked ? this.labels[6] + " " + card.price : this.labels[5]), mid, (top + height - 24 | 0));
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<");
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">");
            GDCharacterSelector.button(g, this.bounds, 2, x, y, (this.cards.get(this.focused_).locked ? this.labels[6] : this.labels[4]));
        }
        finally {
            g.setFont(original);
            g.setColor(color);
        }
    }
}
//inner= member=true isStatic=static
GDCharacterSelector.Card = class Card extends Object {
    constructor(id, name, description, animation) {
        super();
        this.stats = new Array(3).fill(0);
        this.images = [];
        this.locked = false;
        this.price = 0;
        this.id = id;
        this.name = name;
        this.description = description;
        this.animation = animation;
    }
};
GDCharacterSelector.EMPTY = new GDCharacterSelector([], [], new Array(0).fill(null));
