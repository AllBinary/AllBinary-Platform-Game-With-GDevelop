/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
import { IndexOutOfBoundsException } from '../../../../java/lang/IndexOutOfBoundsException.js';
import { Math } from '../../../../java/lang/Math.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const AbeClientInformationInterface
import { JSONObject } from '../../../../org/json/me/JSONObject.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Row } from './Row.js';
//sameFolderImports - not GWT import - same folder const Row
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$nfe(a) { const e = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null() { throw new TypeError('null'); }
function jr$pd(a) { if (a === null || a === undefined)
    jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m)
    return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$regex(a, flags, isWhole) { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0].length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a, b) { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$split(a, b, limit = 0) { const c = jr$regex(b, 'g'); const d = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) {
    if (m[0].length === 0) {
        c.lastIndex++;
        if (m.index === 0 || m.index >= a.length)
            continue;
    }
    d.push(a.substring(start, m.index));
    start = m.index + m[0].length;
} if (d.length === 0)
    return [a]; d.push(a.substring(start)); if (limit === 0)
    while (d.length > 0 && d[d.length - 1] === '')
        d.pop(); return d; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Original dialog bounds and labels, shared settings by storage name. 
export class GDSettingsDialog extends Object {
    static contains(bounds, offset, x, y) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < (bounds[offset] + bounds[offset + 2] | 0) && y < (bounds[offset + 1] + bounds[offset + 3] | 0);
    }
    static box(g, left, top, w, h, color) {
        if (w <= 0 || h <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        g.setColor(-16777216 | color);
        if (w < 12 || h < 12) {
            g.fillRect(left, top, w, h);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        g.fillRect(left, (top + 4 | 0), w, (h - 8 | 0));
        g.fillRect((left + 1 | 0), (top + 2 | 0), (w - 2 | 0), 2);
        g.fillRect((left + 1 | 0), (top + h - 4 | 0), (w - 2 | 0), 2);
        g.fillRect((left + 2 | 0), (top + 1 | 0), (w - 4 | 0), 1);
        g.fillRect((left + 2 | 0), (top + h - 2 | 0), (w - 4 | 0), 1);
        g.fillRect((left + 4 | 0), top, (w - 8 | 0), 1);
        g.fillRect((left + 4 | 0), (top + h - 1 | 0), (w - 8 | 0), 1);
    }
    static text(g, label, left, middle, color) {
        g.setColor(-16777216 | color);
        g.drawString(label, left, (middle - (g.getFont().getHeight() / 2 | 0) | 0), Graphics.TOP | Graphics.LEFT);
    }
    static center(g, label, x, middle) {
        GDSettingsDialog.text(g, label, (x - (g.getFont().stringWidth(label) / 2 | 0) | 0), middle, 0xffffff);
    }
    constructor(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons) {
        super();
        this.rows = new ArrayList();
        this.categories = new ArrayList();
        this.page_ = 0;
        this.selection = 0;
        this.first = 0;
        this.previousScale = 1;
        this.lastInput = -1;
        this.changed_ = -1;
        this.moved_ = -1;
        this.closed = -1;
        this.clicked_ = "";
        this.pause = pause;
        this.freeze = freeze;
        this.save = save;
        this.closeOnEscape = closeOnEscape;
        this.title = title;
        this.storage = storage;
        this.resetLabel = resetLabel;
        this.bounds = bounds;
        this.buttons = buttons;
    }
    //@Throws(Exception.constructor)
    add(state, item, caption, category) {
        for (const row of this.rows) {
            if ((row.item.id === item.id)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
        }
        let shared = state.dialogs.register(state, this, item);
        ;
        this.rows.add(new GDSettingsDialog.Row(shared, caption, category));
        if (!this.categories.contains(category)) {
            this.categories.add(category);
        }
    }
    //@Throws(Exception.constructor)
    slider(state, id, label, low, high, initial, step, suffix, group) {
        this.add(state, new GDSettingsDialog.Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, [], suffix), label, group);
    }
    //@Throws(Exception.constructor)
    toggle(state, id, label, on, group) {
        this.add(state, new GDSettingsDialog.Item(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (on ? 1 : 0), [], ""), label, group);
    }
    //@Throws(Exception.constructor)
    choice(state, id, label, values, initial, group) {
        let options = jr$split(values, ",");
        ;
        this.add(state, new GDSettingsDialog.Item(GDSettingsDialog.CHOICE, id, 0, options.length - 1, 1, initial, options, ""), label, group);
    }
    describe(id, text) {
        for (const row of this.rows) {
            if ((row.item.id === id)) {
                row.description = text;
            }
        }
    }
    reset(layer) {
        this.rows.clear();
        this.categories.clear();
        this.lastInput = -1;
        this.closed = -1;
        this.moved_ = -1;
        this.changed_ = -1;
        this.clicked_ = "";
        layer.setVisible(false);
    }
    open(state, layer) {
        if (!layer.isVisible() && this.freeze) {
            this.previousScale = state.timeScale;
            state.timeScale = 0;
        }
        if (!this.pause) {
            state.dialogs.active = this.storage;
        }
        this.page_ = 0;
        this.selection = 0;
        this.first = 0;
        this.lastInput = state.frameIndex();
        this.closed = -1;
        this.clicked_ = "";
        layer.setVisible(true);
    }
    close(state, layer) {
        if (this.freeze) {
            state.timeScale = this.previousScale;
        }
        this.closed = state.frameIndex();
        layer.setVisible(false);
    }
    page() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.page_;
    }
    rowCount() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.rows.length;
        ;
    }
    wasClosed(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.closed == frame;
    }
    moved(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.moved_ == frame;
    }
    changed(frame) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.changed_ == frame;
    }
    clicked(name) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return !(name.length === 0) && jr$seqi(this.clicked_, name);
    }
    count() {
        if (this.pause) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.buttons.length;
        }
        if (this.categories.isEmpty()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let count = 0;
        ;
        let category = this.categories.get(this.page_);
        ;
        for (const row of this.rows) {
            if ((row.category === category)) {
                count = count + 1 | 0;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return count;
    }
    row(index) {
        let category = this.categories.get(this.page_);
        ;
        let current = 0;
        ;
        for (const row of this.rows) {
            if ((row.category === category) && ((current = current + 1 | 0) - 1 | 0) == index) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return row;
            }
        }
        throw new IndexOutOfBoundsException("Settings row " + index);
    }
    capacity() {
        if (this.pause) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.buttons.length;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(1, jr$div((this.bounds[22] + this.bounds[2]) | 0, (this.bounds[6] + this.bounds[2]) | 0));
        ;
    }
    top(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.bounds[4] + jr$imul((index - this.first), (this.bounds[6] + this.bounds[2])) | 0;
    }
    //@Throws(Exception.constructor)
    adjust(state, item, desired) {
        let previous = item.value;
        ;
        item.assign(desired);
        if (previous != item.value) {
            this.changed_ = state.frameIndex();
            state.dialogs.write(state, this, item);
        }
    }
    select(state, index) {
        if (this.selection != index) {
            this.moved_ = state.frameIndex();
        }
        this.selection = index;
        this.first = Math.max(0, Math.min(this.first, index));
        if (index >= (this.first + this.capacity() | 0)) {
            this.first = index - this.capacity() + 1 | 0;
        }
    }
    //@Throws(Exception.constructor)
    input(state, layer) {
        let frame = state.frameIndex();
        ;
        if (this.lastInput == frame) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.lastInput = frame;
        this.clicked_ = "";
        if (!layer.isVisible()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let px = state.dialogCoordinate(layer, true);
        ;
        let py = state.dialogCoordinate(layer, false);
        ;
        if ((this.closeOnEscape && state.justPressed("Escape")) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) {
            this.close(state, layer);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {
                for (const row of this.rows) {
                    this.adjust(state, row.item, row.item.initial);
                }
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            if (this.categories.length > 1 && py >= this.bounds[8] && py < (this.bounds[8] + this.bounds[10] | 0) && px >= this.bounds[7]) {
                let requested = jr$div((px - this.bounds[7]) | 0, (this.bounds[9] + this.bounds[2]) | 0);
                ;
                if (requested < this.categories.length && requested != this.page_) {
                    this.page_ = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.moved_ = frame;
                }
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
        }
        let count = this.count();
        ;
        if (count == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, jr$rem((this.selection + count - 1) | 0, count));
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, jr$rem((this.selection + 1) | 0, count));
        }
        let left = this.bounds[3];
        ;
        let width = this.bounds[5];
        ;
        let hit = false;
        ;
        if (px >= left && px < (left + width | 0)) {
            for (let i = this.first; i < Math.min(count, (this.first + this.capacity() | 0)); i++) {
                if (py >= this.top(i) && py < (this.top(i) + this.bounds[6] | 0)) {
                    this.select(state, i);
                    hit = true;
                    break;
                }
            }
        }
        let confirm = state.justPressed("Return") || state.justPressed("Space");
        ;
        if (this.pause) {
            if (hit || confirm) {
                this.clicked_ = this.buttons[this.selection];
                this.close(state, layer);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let previous = state.justPressed("Left") || state.justPressed("a");
        ;
        let next = state.justPressed("Right") || state.justPressed("d");
        ;
        if (!hit && !previous && !next && !confirm) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let item = this.row(this.selection).item;
        ;
        if (item.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (item.value >= 0.5 ? 0 : 1));
        }
        else if (item.kind == GDSettingsDialog.CHOICE) {
            let step = (previous || hit && px < (left + ((width * 3 | 0) / 5 | 0) | 0) ? -1 : 1);
            ;
            let size = item.choices.length;
            ;
            if (size > 0) {
                this.adjust(state, item, jr$rem((jr$d2i(item.value) + size + step) | 0, size));
            }
        }
        else if (hit) {
            let sliderLeft = left + (width / 2 | 0) | 0;
            ;
            let fraction = (px - sliderLeft | 0) / Math.max(1, (width / 2 | 0) - 100);
            ;
            this.adjust(state, item, item.low + (item.high - item.low) * Math.max(0, Math.min(1, fraction)));
        }
        else if (!confirm) {
            this.adjust(state, item, item.value + ((previous ? -item.step : item.step)));
        }
    }
    paint(graphics, x, y) {
        let original = graphics.getFont();
        ;
        let color = graphics.getColor();
        ;
        let width = this.bounds[0];
        ;
        let height = this.bounds[1];
        ;
        let accent = (this.pause ? 0x9959ba : 0x316eaf);
        ;
        try {
            GDSettingsDialog.box(graphics, (x + 16 | 0), (y + 16 | 0), (width - 32 | 0), (height - 32 | 0), 0x172640);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.center(graphics, this.title, (x + (width / 2 | 0) | 0), (y + 58 | 0));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (!this.pause) {
                GDSettingsDialog.box(graphics, (x + this.bounds[11] | 0), (y + this.bounds[12] | 0), this.bounds[13], this.bounds[14], 0x953a64);
                GDSettingsDialog.center(graphics, "X", (x + this.bounds[11] + (this.bounds[13] / 2 | 0) | 0), (y + this.bounds[12] + (this.bounds[14] / 2 | 0) | 0));
                if (this.categories.length > 1) {
                    for (let i = 0; i < this.categories.length; i++) {
                        let left = x + this.bounds[7] + jr$imul(i, (this.bounds[9] + this.bounds[2])) | 0;
                        ;
                        GDSettingsDialog.box(graphics, left, (y + this.bounds[8] | 0), this.bounds[9], this.bounds[10], (i == this.page_ ? accent : 0x324763));
                        GDSettingsDialog.center(graphics, this.categories.get(i), (left + (this.bounds[9] / 2 | 0) | 0), (y + this.bounds[8] + (this.bounds[10] / 2 | 0) | 0));
                    }
                }
                GDSettingsDialog.box(graphics, (x + this.bounds[15] | 0), (y + this.bounds[16] | 0), this.bounds[17], this.bounds[18], 0x804666);
                GDSettingsDialog.center(graphics, this.resetLabel, (x + this.bounds[15] + (this.bounds[17] / 2 | 0) | 0), (y + this.bounds[16] + (this.bounds[18] / 2 | 0) | 0));
                if (this.count() > 0 && !(this.row(this.selection).description.length === 0) && width > 700) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18));
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, (x + this.bounds[15] + this.bounds[17] + 14 | 0), (y + this.bounds[16] + (this.bounds[18] / 2 | 0) | 0), 0xbbcde4);
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
                }
            }
            let left = x + this.bounds[3] | 0;
            ;
            let w = this.bounds[5];
            ;
            let h = this.bounds[6];
            ;
            for (let i = this.first; i < Math.min(this.count(), (this.first + this.capacity() | 0)); i++) {
                let top = y + this.top(i) | 0;
                ;
                let middle = top + (h / 2 | 0) | 0;
                ;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.selection ? accent : 0x2a415e));
                if (this.pause) {
                    GDSettingsDialog.center(graphics, this.buttons[i], (left + (w / 2 | 0) | 0), middle);
                }
                else {
                    let row = this.row(i);
                    ;
                    let item = row.item;
                    ;
                    GDSettingsDialog.text(graphics, row.caption, (left + 16 | 0), middle, 0xffffff);
                    if (item.kind == GDSettingsDialog.SLIDER) {
                        let track = left + (w / 2 | 0) | 0;
                        ;
                        let range = (w / 2 | 0) - 100;
                        ;
                        let fill = jr$l2i(jr$d2l(Math.round(range * (item.value - item.low) / Math.max(0.000001, item.high - item.low))));
                        ;
                        GDSettingsDialog.box(graphics, track, (middle - 4 | 0), range, 8, 0x101c2b);
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, (middle - 4 | 0), fill, 8, 0x88d9ed);
                        }
                        graphics.setColor(-1);
                        graphics.fillArc((track + fill - 8 | 0), (middle - 8 | 0), 16, 16, 0, 360);
                        GDSettingsDialog.center(graphics, item.label(), (left + w - 51 | 0), middle);
                    }
                    else if (item.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, (left + w - 108 | 0), (top + 14 | 0), 90, (h - 28 | 0), (item.value >= 0.5 ? 0x267958 : 0x536079));
                        GDSettingsDialog.center(graphics, item.label(), (left + w - 63 | 0), middle);
                    }
                    else {
                        GDSettingsDialog.center(graphics, "<  " + item.label() + "  >", (left + ((3 * w | 0) / 4 | 0) | 0), middle);
                    }
                }
            }
        }
        finally {
            graphics.setFont(original);
            graphics.setColor(color);
        }
    }
}
//inner= member=true isStatic=static
GDSettingsDialog.Values = class Values extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.settings = new HashMap();
        this.active = "";
    }
    bind(client) {
        this.client = client;
    }
    clear() {
        this.settings.clear();
        this.active = "";
    }
    //@Throws(Exception.constructor)
    register(state, dialog, item) {
        this.active = dialog.storage;
        let key = this.active + "/" + item.id;
        ;
        if (this.settings.containsKey(key)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.settings.get(key);
            ;
        }
        if (dialog.save && !(this.active.length === 0)) {
            let record = state.load(this.active, this.client, true);
            ;
            if (record.has(item.id)) {
                let entry = record.get(item.id);
                ;
                let number = (entry instanceof JSONObject ? entry.get("value") : entry);
                ;
                item.assign(jr$pd(number.toString()));
            }
        }
        this.settings.put(key, item);
        //if statement needs to be on the same line and ternary does not work the same way.
        return item;
    }
    //@Throws(Exception.constructor)
    write(state, dialog, item) {
        this.active = dialog.storage;
        if (dialog.save && !(this.active.length === 0)) {
            state.storeValue(this.active, state.load(this.active, this.client, false), item.id, item.value, this.client);
        }
    }
    number(id) {
        let key = this.active + "/" + id;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.settings.containsKey(key) ? this.settings.get(key).value : 0);
    }
    label(id) {
        let key = this.active + "/" + id;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.settings.containsKey(key) ? this.settings.get(key).label() : "");
    }
};
//inner= member=true isStatic=static
GDSettingsDialog.Item = class Item extends Object {
    constructor(kind, id, low, high, step, initial, choices, suffix) {
        super();
        this.value = 0.0;
        this.kind = kind;
        this.id = id;
        this.low = low;
        this.high = Math.max(low, high);
        this.step = (step > 0 ? step : 1);
        this.initial = initial;
        this.choices = choices;
        this.suffix = suffix;
        this.assign(initial);
    }
    assign(requested) {
        let snapped = this.low + Number(jr$d2l(Math.round((requested - this.low) / this.step))) * this.step;
        ;
        this.value = Math.max(this.low, Math.min(this.high, Number(jr$d2l(Math.round(snapped * 1000000.0))) / 1000000.0));
    }
    label() {
        if (this.kind == GDSettingsDialog.TOGGLE) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return (this.value >= 0.5 ? "On" : "Off");
        }
        if (this.kind == GDSettingsDialog.CHOICE && this.choices.length > 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.choices[jr$d2i(this.value)].trim();
            ;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return ((this.value == jr$d2l(this.value) ? (jr$d2l(this.value)).toString() : Double.toString(this.value))) + this.suffix;
    }
};
//inner= member=true isStatic=static
GDSettingsDialog.Row = class Row extends Object {
    constructor(item, caption, category) {
        super();
        this.description = "";
        this.item = item;
        this.caption = caption;
        this.category = category;
    }
};
GDSettingsDialog.EMPTY = new GDSettingsDialog(false, false, false, false, "", "", "", [], []);
GDSettingsDialog.SLIDER = 0;
GDSettingsDialog.TOGGLE = 1;
GDSettingsDialog.CHOICE = 2;
