/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Grid and map buttons use the authored tile order, including snake layouts. 
export class GDLevelSelector extends Object {
    constructor(...args) {
        super();
        this.stars = [];
        this.unlocked = 0;
        this.chosen = 0;
        this.page = 0;
        if (args.length === 0) {
            this.constructor$GDLevelSelector$0();
        }
        else if (args.length === 5) {
            this.constructor$GDLevelSelector$1(args[0], args[1], args[2], args[3], args[4]);
        }
    }
    constructor$GDLevelSelector$0() {
        this.positions = [];
        this.total = 0;
        this.slots = 0;
        this.atlas = [];
        this.showStars = false;
    }
    constructor$GDLevelSelector$1(resource, count, available, showStars, positions) {
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = (positions.length / 2 | 0) - 3;
        this.showStars = showStars;
        this.atlas = [
            GDWorldImage.load(resource)
        ];
    }
    setStars(values) {
        this.stars = values;
    }
    goToLevel(level) {
        if (this.slots > 0) {
            this.page = jr$div(Math.max(0, (Math.min(level, this.total) - 1 | 0)), this.slots);
        }
    }
    click(x, y) {
        for (let i = 0; i < (this.slots + 2 | 0); i++) {
            let dx = x - this.positions[i * 2] | 0;
            ;
            let dy = y - this.positions[i * 2 + 1] | 0;
            ;
            let size = (i < this.slots ? 96 : 64);
            ;
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                this.page = Math.max(0, (this.page - 1 | 0));
            }
            else if (i > this.slots) {
                if (jr$imul((this.page + 1), this.slots) < this.total) {
                    this.page = this.page + 1 | 0;
                }
            }
            else {
                let level = jr$imul(this.page, this.slots) + i + 1 | 0;
                ;
                if (level <= this.unlocked && level <= this.total) {
                    this.chosen = level;
                }
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
    }
    region(graphics, index, width, height, x, y) {
        graphics.drawRegion(this.atlas[0], index % 10 * 96, ((index / 10 | 0) * 96 | 0), width, height, 0, x, y, Graphics.TOP | Graphics.LEFT);
    }
    paint(graphics, x, y) {
        for (let i = 0; i < this.slots; i++) {
            let level = jr$imul(this.page, this.slots) + i + 1 | 0;
            ;
            if (level > this.total) {
                break;
            }
            let left = x + this.positions[2 * i] | 0;
            ;
            let top = y + this.positions[2 * i + 1] | 0;
            ;
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
            if (this.showStars) {
                let score = (level <= this.stars.length && ((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(this.stars[level - 1]) ? jr$d2i(jr$num(this.stars[level - 1])) : 0);
                ;
                this.region(graphics, (this.total + 1 + Math.max(0, Math.min(3, score)) | 0), 91, 35, (left + 2 | 0), (top + 98 | 0));
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, (this.total + 7 + this.page | 0), 96, 40, (x + this.positions[this.positions.length - 2] | 0), (y + this.positions[this.positions.length - 1] | 0));
            for (let i = 0; i < 2; i++) {
                let offset = 2 * (this.slots + i) | 0;
                ;
                this.region(graphics, (this.total + 5 + i | 0), 64, 64, (x + this.positions[offset] | 0), (y + this.positions[offset + 1] | 0));
            }
        }
    }
}
GDLevelSelector.NONE = new GDLevelSelector();
