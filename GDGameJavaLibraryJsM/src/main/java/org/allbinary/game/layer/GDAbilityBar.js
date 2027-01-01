/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
//import { Slot } from './Slot.js';
//sameFolderImports - not GWT import - same folder const Slot
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmax(a, b) { return a >= b ? a : b; }
function jr$lmin(a, b) { return a <= b ? a : b; }
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$regex(a, flags, isWhole) { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0].length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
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
// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
export class GDAbilityBar extends Object {
    constructor(...args) {
        super();
        this.slots = new ArrayList();
        this.icons = new ArrayList();
        this.startX = 0;
        this.startY = 0;
        this.stepX = 0;
        this.stepY = 0;
        this.size = 0;
        this.width = 0;
        this.height = 0;
        this.stride = 0;
        this.pixels = [];
        this.useKeys = false;
        this.time = 0;
        if (args.length === 0) {
            this.constructor$GDAbilityBar$0();
        }
        else if (args.length === 10) {
            this.constructor$GDAbilityBar$1(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9]);
        }
    }
    constructor$GDAbilityBar$0() {
    }
    constructor$GDAbilityBar$1(atlas, names, width, height, x, y, size, spacing, vertical, keys) {
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : (size + spacing | 0));
        this.stepY = (vertical ? (size + spacing | 0) : 0);
        this.useKeys = keys;
        for (const icon of jr$split(names, ",")) {
            this.icons.add(icon);
        }
        let image = GDWorldImage.load(atlas);
        ;
        this.stride = image.getWidth();
        this.pixels = new Array(jr$imul(this.stride, image.getHeight())).fill(0);
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    }
    slot(id) {
        for (const slot of this.slots) {
            if ((slot.id === id)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return slot;
            }
        }
        throw new IllegalArgumentException("Unknown ability " + id);
    }
    add(id, name, icon, key, seconds, maximum) {
        if (this == GDAbilityBar.EMPTY) {
            throw new IllegalStateException("Uninitialized ability bar");
        }
        let found = false;
        ;
        for (const existing of this.slots) {
            if ((existing.id === id)) {
                found = true;
                break;
            }
        }
        let slot = (found ? this.slot(id) : new GDAbilityBar.Slot());
        ;
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = this.icons.indexOf(icon);
        if (slot.icon < 0) {
            throw new IllegalArgumentException("Missing ability icon " + icon);
        }
        slot.interval = jr$lmax(0, jr$d2l(Math.round(seconds * 1000)));
        slot.maximum = Math.max(0, maximum);
        slot.reset();
        if (!found) {
            this.slots.add(slot);
        }
    }
    reset() {
        for (const item of this.slots) {
            item.reset();
        }
    }
    lock(id, locked) {
        this.slot(id).locked = locked;
    }
    highlight(id, active) {
        this.slot(id).highlighted = active;
    }
    triggered(id) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.slot(id).triggered;
    }
    locked(id) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.slot(id).locked;
    }
    charges(id) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.slot(id).charges;
    }
    count() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.slots.length;
        ;
    }
    key(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.slots.get(index).key;
    }
    keys() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.useKeys;
    }
    remaining(id) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$lmax(0, jr$lsub(this.slot(id).deadline, this.time));
    }
    begin(now) {
        this.time = now;
        for (const item of this.slots) {
            item.advance(now);
        }
    }
    input(index, held, pressed) {
        let slot = this.slots.get(index);
        ;
        if (pressed || (held && !slot.held)) {
            slot.trigger(this.time);
        }
        slot.held = held;
    }
    at(x, y) {
        for (let index = 0; index < this.slots.length; index++) {
            let dx = x - this.startX - jr$imul(index, this.stepX) | 0;
            ;
            let dy = y - this.startY - jr$imul(index, this.stepY) | 0;
            ;
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return index;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return -1;
    }
    click(x1, y1, x2, y2) {
        let index = this.at(x1, y1);
        ;
        if (index >= 0 && index == this.at(x2, y2)) {
            this.slots.get(index).trigger(this.time);
        }
    }
    draw(graphics, index, x, y, rows) {
        let start = this.size - rows | 0;
        ;
        if (rows > 0) {
            let offset = jr$imul((this.height + jr$imul((index / 4 | 0), this.size) + start), this.stride) + index % 4 * this.size | 0;
            ;
            graphics.drawRGB(this.pixels, offset, this.stride, x, (y + start | 0), this.size, rows, true);
        }
    }
    label(graphics, value, kind, x, y) {
        let first = this.height + jr$imul(this.size, (((this.icons.length + 6 | 0) / 4 | 0))) | 0;
        ;
        for (let i = 0; i < value.length; i++) {
            let glyph = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".indexOf((value[i]).toUpperCase());
            ;
            if (glyph < 0) {
                continue;
            }
            let offset = jr$imul((first + (kind + (glyph / 10 | 0)) * 30), this.stride) + glyph % 10 * 28 | 0;
            ;
            graphics.drawRGB(this.pixels, offset, this.stride, (x + i * 16 | 0), y, 28, 30, true);
        }
    }
    paint(graphics, x, y) {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (let index = 0; index < this.slots.length; index++) {
            let slot = this.slots.get(index);
            ;
            let left = x + this.startX + jr$imul(index, this.stepX) | 0;
            ;
            let top = y + this.startY + jr$imul(index, this.stepY) | 0;
            ;
            this.draw(graphics, slot.icon, left, top, this.size);
            if (slot.highlighted) {
                this.draw(graphics, (this.icons.length + 1 | 0), left, top, this.size);
            }
            if (slot.locked) {
                this.draw(graphics, this.icons.length, left, top, this.size);
            }
            let remaining = jr$lmax(0, jr$lsub(slot.deadline, this.time));
            ;
            if (remaining > 0 && slot.interval > 0) {
                this.draw(graphics, (this.icons.length + 2 | 0), left, top, jr$l2i(jr$lmin(this.size, jr$ldiv(jr$lmul(remaining, this.size), slot.interval))));
                this.label(graphics, (jr$ldiv((jr$ladd(remaining, 999)), 1000)).toString(), 5, (left + (this.size / 2 | 0) - 14 | 0), (top + (this.size / 2 | 0) - 12 | 0));
            }
            if (this.useKeys) {
                this.label(graphics, slot.key, 0, left, (top - 3 | 0));
            }
            if (slot.maximum > 0) {
                this.label(graphics, slot.charges.toString(), 4, (left + this.size - 29 | 0), (top + this.size - 31 | 0));
            }
        }
    }
}
//inner= member=true isStatic=static
GDAbilityBar.Slot = class Slot extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.id = "";
        this.name = "";
        this.key = "";
        this.icon = 0;
        this.interval = 0;
        this.deadline = 0;
        this.maximum = 0;
        this.charges = 0;
        this.locked = false;
        this.highlighted = false;
        this.triggered = false;
        this.held = false;
    }
    reset() {
        this.deadline = 0;
        this.charges = this.maximum;
    }
    advance(now) {
        this.triggered = false;
        if (this.deadline == 0 || this.deadline > now) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.maximum > 0 && this.charges < this.maximum) {
            this.charges = this.charges + 1 | 0;
        }
        this.deadline = (this.charges < this.maximum ? jr$ladd(now, this.interval) : 0);
    }
    trigger(now) {
        if (this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0))) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.maximum > 0) {
            this.charges = this.charges - 1 | 0;
        }
        if (this.interval > 0 && this.deadline == 0) {
            this.deadline = jr$ladd(now, this.interval);
        }
        this.triggered = true;
    }
};
GDAbilityBar.EMPTY = new GDAbilityBar();
