/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
export class GDWeaponHud extends Object {
    static ammo(...args) {
        if (args.length === 4 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number')
            return this.ammo$overload1(args[0], args[1], args[2], args[3]);
        throw new TypeError('No matching overload: ammo');
    }
    static ammo$overload1(slot, magazine, capacity, reserve) {
        slot.capacity = Math.max(1, capacity);
        slot.magazine = Math.min(slot.capacity, magazine);
        slot.reserve = reserve;
    }
    constructor(width, height, hotkeys) {
        super();
        this.slots = new ArrayList();
        this.bounds = new Array(2).fill(0);
        this.selected_ = 0;
        this.changedFrame = -1;
        this.lastInput = -1;
        this.flashUntil = 0;
        this.flashColor = 0;
        this.remaining = 0.0;
        this.duration = 0.0;
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
    }
    setSlot(index, name, magazine, capacity, reserve, locked) {
        if (index < 1 || index > 64) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        while (this.slots.length < index) {
            this.slots.add(new GDWeaponHud.Slot());
        }
        let slot = this.slots.get((index - 1 | 0));
        ;
        slot.name = name;
        slot.locked = locked;
        GDWeaponHud.ammo$overload1(slot, magazine, capacity, reserve);
        if (this.selected_ == 0 && !locked) {
            this.selected_ = index;
        }
        this.bounds = new Array((2 + this.slots.length * 4 | 0)).fill(0);
        let step = jr$div(this.width, this.slots.length);
        ;
        for (let i = 0; i < this.slots.length; i++) {
            let at = 2 + 4 * i | 0;
            ;
            this.bounds[at] = jr$imul(step, i);
            this.bounds[at + 1] = ((this.height * 2 | 0) / 3 | 0);
            this.bounds[at + 2] = step - 2 | 0;
            this.bounds[at + 3] = (this.height / 3 | 0);
        }
    }
    select(index, frame) {
        if (index < 1 || index > this.slots.length || this.selected_ == index || this.slots.get((index - 1 | 0)).locked) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.selected_ = index;
        this.changedFrame = frame;
    }
    selected() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.selected_;
    }
    changed(state, layer) {
        let frame = state.frameIndex();
        ;
        if (this.lastInput != frame && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput = frame;
            let hit = state.titleHit(layer, this.bounds);
            ;
            if (hit >= 0) {
                this.select((hit + 1 | 0), frame);
            }
            else if (this.hotkeys) {
                if (state.justPressed("q") && !this.slots.isEmpty()) {
                    this.select((jr$rem(this.selected_, this.slots.length) + 1 | 0), frame);
                }
                for (let i = 1; i <= this.slots.length; i = i + 1 | 0) {
                    if (state.justPressed("Num" + i)) {
                        this.select(i, frame);
                    }
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.changedFrame == frame;
    }
    ammo(...args) {
        if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number')
            return this.ammo$overload2(args[0], args[1], args[2]);
        throw new TypeError('No matching overload: ammo');
    }
    ammo$overload2(magazine, capacity, reserve) {
        if (this.selected_ > 0) {
            GDWeaponHud.ammo$overload1(this.slots.get((this.selected_ - 1 | 0)), magazine, capacity, reserve);
        }
    }
    reload(remaining, duration) {
        this.remaining = Math.max(0, remaining);
        this.duration = Math.max(0, duration);
    }
    flash(now, empty) {
        this.flashUntil = jr$ladd(now, GDWeaponHud.FLASH_MILLIS);
        this.flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT);
    }
    paint(graphics, x, y, now) {
        if (this.selected_ == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let slot = this.slots.get((this.selected_ - 1 | 0));
        ;
        let color = graphics.getColor();
        ;
        let accent = (now < this.flashUntil ? this.flashColor : (slot.magazine >= 0 && (slot.magazine * 4 | 0) <= slot.capacity ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE));
        ;
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL);
        let label = (slot.magazine < 0 ? "Unlimited" : slot.magazine + " / " + ((slot.reserve < 0 ? "Unlimited" : slot.reserve)));
        ;
        GDSettingsDialog.text(graphics, slot.name, (x + 8 | 0), (y + (this.height / 6 | 0) | 0), GDWeaponHud.TEXT);
        GDSettingsDialog.text(graphics, label, (x + 8 | 0), (y + ((this.height * 2 | 0) / 5 | 0) | 0), accent);
        let fill = (this.remaining > 0 && this.duration > 0 ? Math.max(0, 1 - this.remaining / this.duration) : (slot.magazine < 0 ? 1 : slot.magazine / slot.capacity));
        ;
        graphics.setColor(-16777216 | accent);
        graphics.fillRect((x + 8 | 0), (y + ((this.height * 11 | 0) / 20 | 0) | 0), jr$d2i((this.width - 16 | 0) * fill), 4);
        for (let i = 0; i < this.slots.length; i++) {
            let at = 2 + 4 * i | 0;
            ;
            let left = x + this.bounds[at] | 0;
            ;
            let top = y + this.bounds[at + 1] | 0;
            ;
            let w = this.bounds[at + 2];
            ;
            let h = this.bounds[at + 3];
            ;
            GDSettingsDialog.box(graphics, left, top, w, h, (this.selected_ == (i + 1 | 0) ? accent : GDWeaponHud.DISABLED));
            GDSettingsDialog.text(graphics, (this.slots.get(i).locked ? "-" : Integer.toString((i + 1 | 0))), (left + (w / 2 | 0) - 4 | 0), (top + (h / 2 | 0) | 0), (this.selected_ == (i + 1 | 0) ? GDWeaponHud.PANEL : GDWeaponHud.TEXT));
        }
        graphics.setColor(color);
    }
}
//inner= member=true isStatic=static
GDWeaponHud.Slot = class Slot extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.name = "";
        this.magazine = 0;
        this.capacity = 0;
        this.reserve = 0;
        this.locked = false;
    }
};
GDWeaponHud.EMPTY = new GDWeaponHud(0, 0, false);
GDWeaponHud.PANEL = 0x142231;
GDWeaponHud.TEXT = 0xf3f6ff;
GDWeaponHud.ACTIVE = 0x52dcff;
GDWeaponHud.LOW = 0xff9455;
GDWeaponHud.DISABLED = 0x405063;
GDWeaponHud.FLASH_MILLIS = 120;
