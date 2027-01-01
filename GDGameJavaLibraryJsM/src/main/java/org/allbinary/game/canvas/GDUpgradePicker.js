/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$seqi(a, b) { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
export class GDUpgradePicker extends Object {
    static description(graphics, text, center, y, width) {
        let font = graphics.getFont();
        ;
        let start = 0;
        ;
        for (let row = 0; row < 3 && start < text.length; row = row + 1 | 0) {
            let end = text.length;
            ;
            while (end > (start + 1 | 0) && font.stringWidth(text.substring(start, end)) > width) {
                end = end - 1 | 0;
            }
            if (end < text.length) {
                let space = text.lastIndexOf(' ', end);
                ;
                if (space > start) {
                    end = space;
                }
            }
            GDSettingsDialog.center(graphics, text.substring(start, end), center, (y + jr$imul(row, font.getHeight()) | 0));
            start = end;
            while (start < text.length && text[start] == ' ') {
                start = start + 1 | 0;
            }
        }
    }
    constructor(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) {
        super();
        this.cards = new ArrayList();
        this.lastFrame = -1;
        this.pickedFrame = -1;
        this.rerollFrame = -1;
        this.picked_ = "";
        this.focused = 0;
        this.bounds = [];
        this.opened = false;
        this.previousScale = 1;
        this.rerolls = 0;
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        this.originalCount = Math.max(0, rerolls);
        this.spacing = Math.max(0, spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset();
    }
    reset() {
        this.clear();
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = -1;
        this.pickedFrame = -1;
        this.rerollFrame = -1;
        this.picked_ = "";
    }
    clear() {
        this.cards.clear();
        this.focused = 0;
        this.bounds = [];
    }
    add(id, title, description, icon, rarity, badge, stat) {
        this.cards.add(new GDUpgradePicker.Card(id, title, description, icon, rarity, badge, stat));
    }
    count() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.cards.length;
        ;
    }
    isOpen() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.opened;
    }
    rerolled(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.rerollFrame == frame;
    }
    wasPicked(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pickedFrame == frame;
    }
    picked(frame, id) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.wasPicked(frame) && (this.picked_ === id);
    }
    open(state) {
        if (!this.opened && this.pause) {
            this.previousScale = state.timeScale;
            state.timeScale = 0;
        }
        this.opened = true;
        this.lastFrame = state.frameIndex();
        this.focused = 0;
    }
    close(state) {
        if (this.opened && this.pause) {
            state.timeScale = this.previousScale;
        }
        this.opened = false;
    }
    layout(width, height) {
        let count = this.cards.length;
        ;
        let length = 2 + 4 * (count + 1) | 0;
        ;
        if (this.bounds.length == length && this.bounds[0] == width && this.bounds[1] == height) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.bounds = new Array(length).fill(0);
        this.bounds[0] = width;
        this.bounds[1] = height;
        let gap = Math.min(this.spacing, jr$div(width, (3 * (count + 1)) | 0));
        ;
        let cardWidth = jr$div((width - jr$imul((count + 1), gap)) | 0, Math.max(1, count));
        ;
        for (let i = 0; i < count; i++) {
            let start = 2 + 4 * i | 0;
            ;
            this.bounds[start] = gap + jr$imul(i, (cardWidth + gap)) | 0;
            this.bounds[start + 1] = (height / 5 | 0);
            this.bounds[start + 2] = cardWidth;
            this.bounds[start + 3] = ((height * 3 | 0) / 5 | 0);
        }
        this.bounds[length - 4] = (width / 3 | 0);
        this.bounds[length - 3] = ((height * 5 | 0) / 6 | 0);
        this.bounds[length - 2] = (width / 3 | 0);
        this.bounds[length - 1] = (height / 8 | 0);
    }
    input(state, layer) {
        let frame = state.frameIndex();
        ;
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.lastFrame = frame;
        this.layout(layer.gdObject.width, layer.gdObject.height);
        let hit = state.titleHit(layer, this.bounds);
        ;
        let count = this.cards.length;
        ;
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let selection = hit;
        ;
        if (selection < 0) {
            for (let i = 0; i < Math.min(4, count); i++) {
                if (state.justPressed("Num" + (i + 1 | 0))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))) {
            this.rerolls = this.rerolls - 1 | 0;
            this.rerollFrame = frame;
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused = jr$rem((this.focused + 1) | 0, count);
            }
            else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused = jr$rem((this.focused + count - 1) | 0, count);
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused;
            }
        }
        if (selection >= 0 && selection < count) {
            this.picked_ = this.cards.get(selection).id;
            this.pickedFrame = frame;
            this.close(state);
        }
    }
    paint(graphics, x, y, width, height) {
        var _a;
        if (!this.opened || width <= 0 || height <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.layout(width, height);
        let font = graphics.getFont();
        ;
        let color = graphics.getColor();
        ;
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, (height / 16 | 0))));
            GDSettingsDialog.center(graphics, this.title, (x + (width / 2 | 0) | 0), (y + (height / 15 | 0) | 0));
            let regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, (height / 30 | 0)));
            ;
            graphics.setFont(regular);
            GDSettingsDialog.center(graphics, this.subtitle, (x + (width / 2 | 0) | 0), (y + (height / 7 | 0) | 0));
            for (let i = 0; i < this.cards.length; i++) {
                let card = this.cards.get(i);
                ;
                let offset = 2 + 4 * i | 0;
                ;
                let left = x + this.bounds[offset] | 0;
                ;
                let top = y + this.bounds[offset + 1] | 0;
                ;
                let w = this.bounds[offset + 2];
                ;
                let h = this.bounds[offset + 3];
                ;
                let center = left + (w / 2 | 0) | 0;
                ;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused ? 0xffffff : card.color()));
                GDSettingsDialog.box(graphics, (left + 4 | 0), (top + 4 | 0), (w - 8 | 0), (h - 8 | 0), (i == this.focused ? 0x394575 : 0x283253));
                GDSettingsDialog.text(graphics, (i + 1 | 0) + "  " + card.rarity, (left + 14 | 0), (top + (h / 10 | 0) | 0), card.color());
                GDSettingsDialog.center(graphics, card.badge, center, (top + (h / 4 | 0) | 0));
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(11, Math.min((w / 10 | 0), (h / 13 | 0)))));
                GDSettingsDialog.center(graphics, card.title, center, (top + ((h * 2 | 0) / 5 | 0) | 0));
                graphics.setFont(regular);
                GDUpgradePicker.description(graphics, card.description, center, (top + ((h * 11 | 0) / 20 | 0) | 0), (w - 26 | 0));
                GDSettingsDialog.center(graphics, card.stat, center, (top + ((h * 7 | 0) / 8 | 0) | 0));
            }
            let button = this.bounds.length - 4;
            ;
            GDSettingsDialog.box(graphics, (x + this.bounds[button] | 0), (y + this.bounds[button + 1] | 0), this.bounds[button + 2], this.bounds[button + 3], (this.rerolls > 0 ? 0x395d90 : 0x3e4353));
            GDSettingsDialog.center(graphics, ((_a = this.rerollText) !== null && _a !== void 0 ? _a : null) + " (" + this.rerolls + ")", (x + (width / 2 | 0) | 0), (y + this.bounds[button + 1] + (this.bounds[button + 3] / 2 | 0) | 0));
        }
        finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }
}
//inner= member=true isStatic=static
GDUpgradePicker.Card = class Card extends Object {
    constructor(id, title, description, icon, rarity, badge, stat) {
        super();
        this.id = id;
        this.title = title;
        this.description = description;
        this.icon = icon;
        this.rarity = rarity;
        this.badge = badge;
        this.stat = stat;
    }
    color() {
        if (jr$seqi("Legendary", this.rarity)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0xffbd42;
        }
        if (jr$seqi("Epic", this.rarity)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0xc48aff;
        }
        if (jr$seqi("Rare", this.rarity)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0x61c9ff;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0x7be3b2;
    }
};
GDUpgradePicker.EMPTY = new GDUpgradePicker("", "", "", 0, 0, false, false, false);
