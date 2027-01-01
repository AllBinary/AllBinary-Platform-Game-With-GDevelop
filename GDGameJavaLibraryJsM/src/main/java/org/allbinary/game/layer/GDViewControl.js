/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { System } from '../../../../java/lang/System.js';
import { Math } from '../../../../java/lang/Math.js';
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Graphics
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$srep(a, b, c) { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
// Screen controls and outline for a primitive drawing object. 
export class GDViewControl extends Object {
    constructor() {
        super(...arguments);
        this.width = 0;
        this.size = 0;
        this.color = 0;
        this.trackHeight = 0;
        this.low = 0.0;
        this.high = 0.0;
        this.spacing = 0.0;
        this.value_ = 0.0;
        this.checkbox_ = false;
        this.checked_ = false;
        this.readOnly = false;
        this.topAligned = false;
        this.border = false;
        this.left = 0;
        this.top = 0;
        this.right = 0;
        this.bottom = 0;
        this.outline = 0;
        this.thickness = 1;
        this.drawBorder = false;
        this.pixels = [];
        this.lineColor = 0;
        this.filledWidth = -1;
    }
    meter(width, height, maximum, value) {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || jr$imul(width, height) > 4194304) {
            throw new IllegalArgumentException("Invalid continuous bar dimensions");
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value);
        this.readOnly = true;
        this.topAligned = true;
    }
    maximum() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.high;
    }
    isMeter() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.topAligned;
    }
    parseColor(tint) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDRichText.rgb(jr$srep(tint, " ", ""));
        ;
    }
    slider(length, height, thumb, tint, minimum, maximum, interval, initial) {
        this.width = Math.max(1, length);
        this.trackHeight = Math.max(1, height);
        this.size = Math.max(1, thumb);
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue(initial);
    }
    checkbox(side, tint, initial) {
        this.checkbox_ = true;
        this.color = tint;
        this.size = side;
        this.checked_ = initial;
    }
    setChecked(value) {
        this.checked_ = value;
    }
    setReadOnly(readOnly) {
        this.readOnly = readOnly;
    }
    checked() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.checked_;
    }
    setValue(next) {
        this.value_ = Math.min(this.high, Math.max(this.low, next));
    }
    setMaximum(maximum) {
        this.high = Math.max(this.low, maximum);
        this.setValue(this.value_);
    }
    value() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.value_;
    }
    contains(x, y) {
        if (this.readOnly) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        if (this.checkbox_) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return !this.border && x >= ((-this.size | 0) / 2 | 0) && x <= (this.width + (this.size / 2 | 0) | 0) && (Math.abs(y) | 0) <= this.size;
    }
    input(x, press) {
        if (this.readOnly) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.checkbox_) {
            if (press) {
                this.checked_ = !this.checked_;
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let offset = x * (this.high - this.low) / this.width;
        ;
        if (this.spacing > 0) {
            let ticks = jr$d2l(Math.round(offset / this.spacing));
            ;
            let inverse = 1.0 / this.spacing;
            ;
            this.setValue(this.low + ((inverse == Math.rint(inverse) ? Number(ticks) / inverse : Number(ticks) * this.spacing)));
        }
        else {
            this.setValue(this.low + offset);
        }
    }
    rectangle(x1, y1, x2, y2, tint) {
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }
    beginFrame() {
        this.drawBorder = false;
    }
    paintMeter(graphics, x, y) {
        let filled = (this.high > this.low ? jr$l2i(jr$d2l(Math.round(this.width * (this.value_ - this.low) / (this.high - this.low)))) : 0);
        ;
        let length = jr$imul(this.width, this.trackHeight);
        ;
        if (length != this.pixels.length || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels.length != length) {
                this.pixels = new Array(length).fill(0);
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            let paint = -16777216 | this.color;
            ;
            for (let column = 0; column < this.width; column++) {
                this.pixels[column] = (column < filled ? paint : 0x609ba9b8);
            }
            for (let offset = this.width; offset < length; offset = offset + this.width | 0) {
                System.arraycopy(this.pixels, 0, this.pixels, offset, this.width);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, (this.topAligned ? y : (y - (this.trackHeight / 2 | 0) | 0)), this.width, this.trackHeight, true);
    }
    edge(graphics, x, y, width, height) {
        let left = Math.max(x, graphics.getClipX());
        ;
        let top = Math.max(y, graphics.getClipY());
        ;
        let right = Math.min((x + width | 0), (graphics.getClipX() + graphics.getClipWidth() | 0));
        ;
        let bottom = Math.min((y + height | 0), (graphics.getClipY() + graphics.getClipHeight() | 0));
        ;
        if (left >= right || top >= bottom) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let length = jr$imul((right - left), (bottom - top));
        ;
        if (length > this.pixels.length || this.lineColor != this.color) {
            this.pixels = new Array(length).fill(0);
            this.lineColor = this.color;
            Arrays.fill(this.pixels, -16777216 | this.color);
        }
        graphics.drawRGB(this.pixels, 0, (right - left | 0), left, top, (right - left | 0), (bottom - top | 0), true);
    }
    paint(graphics, x, y) {
        if (this.border) {
            if (this.drawBorder) {
                let width = this.right - this.left | 0;
                ;
                let height = this.bottom - this.top | 0;
                ;
                this.edge(graphics, (x + this.left | 0), (y + this.top | 0), width, this.thickness);
                this.edge(graphics, (x + this.left | 0), (y + this.bottom - this.thickness | 0), width, this.thickness);
                this.edge(graphics, (x + this.left | 0), (y + this.top | 0), this.thickness, height);
                this.edge(graphics, (x + this.right - this.thickness | 0), (y + this.top | 0), this.thickness, height);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.readOnly && !this.checkbox_ && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let radius = (this.size / 2 | 0);
        ;
        let width = (this.checkbox_ ? this.size : (this.width + this.size | 0));
        ;
        if (width <= 0 || this.size <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.pixels.length != jr$imul(width, this.size)) {
            this.pixels = new Array(jr$imul(width, this.size)).fill(0);
        }
        let thumb = radius + ((this.high > this.low ? jr$l2i(jr$d2l(Math.round(this.width * (this.value_ - this.low) / (this.high - this.low)))) : 0)) | 0;
        ;
        let ink = -16777216 | this.color;
        ;
        for (let row = 0; row < this.size; row++) {
            for (let column = 0; column < width; column++) {
                let pixel = 0;
                ;
                if (this.checkbox_) {
                    let edge = row < 2 || column < 2 || row >= (this.size - 2 | 0) || column >= (this.size - 2 | 0);
                    ;
                    let tick = (Math.abs((row + Math.abs((column - (this.size / 3 | 0) | 0)) - ((this.size * 2 | 0) / 3 | 0) | 0)) | 0) <= 1 && column >= (this.size / 6 | 0) && column < ((this.size * 5 | 0) / 6 | 0);
                    ;
                    pixel = (edge || (this.checked_ && !tick) ? ink : -1);
                }
                else {
                    let dx = column - thumb | 0;
                    ;
                    let dy = row - radius | 0;
                    ;
                    if ((jr$imul(dx, dx) + jr$imul(dy, dy) | 0) <= jr$imul(radius, radius)) {
                        pixel = ink;
                    }
                    else if (column >= radius && column < (width - radius | 0) && row >= (radius - (this.trackHeight / 2 | 0) | 0) && row < (radius - (this.trackHeight / 2 | 0) + this.trackHeight | 0)) {
                        pixel = (column < thumb ? ink : -6575688);
                    }
                }
                this.pixels[jr$imul(row, width) + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels, 0, width, (this.checkbox_ ? x : (x - radius | 0)), (this.checkbox_ ? y : (y - radius | 0)), width, this.size, true);
    }
}
GDViewControl.EMPTY = new GDViewControl();
