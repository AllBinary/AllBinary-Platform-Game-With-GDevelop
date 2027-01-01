/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmax(a, b) { return a >= b ? a : b; }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$nfe(a) { const e = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null() { throw new TypeError('null'); }
function jr$pd(a) { if (a === null || a === undefined)
    jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m)
    return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// State transitions for built-in sprite button effects with a single idle frame. 
export class GDButtonEffect extends Object {
    constructor(...args) {
        super();
        this.mode = "";
        this.state = "";
        this.target_ = "";
        this.easing = "";
        this.start = 0;
        this.duration = 0;
        this.from = 0.0;
        this.to = 0.0;
        this.value_ = 0.0;
        this.color_ = 0xffffff;
        this.fromColor = 0;
        this.toColor = 0;
        this.source = [];
        this.output = [];
        this.width = 0;
        this.height = 0;
        this.drawWidth = 0;
        this.drawHeight = 0;
        this.thickness = 0;
        this.edge = 0;
        this.outlined = false;
        this.outline = [];
        if (args.length === 0) {
            this.constructor$GDButtonEffect$0();
        }
        else if (args.length === 4) {
            this.constructor$GDButtonEffect$1(args[0], args[1], args[2], args[3]);
        }
    }
    constructor$GDButtonEffect$0() {
    }
    constructor$GDButtonEffect$1(mode, asset, thickness, outline) {
        this.mode = mode;
        this.thickness = thickness;
        if (!(outline.length === 0)) {
            this.edge = GDRichText.rgb(outline);
        }
        if (mode.endsWith("ButtonAnimationName") || mode.endsWith("ButtonAngleTween")) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let image = GDWorldImage.load(asset);
        ;
        this.width = image.getWidth();
        this.height = image.getHeight();
        this.source = new Array(jr$imul(this.width, this.height)).fill(0);
        image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height);
    }
    target() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.target_;
    }
    value() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.value_;
    }
    color() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.color_;
    }
    ease(t) {
        if (("easeOutQuad" === this.easing)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return t * (2 - t);
        }
        if (("easeInOutQuad" === this.easing)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return (t < 0.5 ? 2 * t * t : 1 - 2 * (1 - t) * (1 - t));
        }
        if (("easeOutBounce" === this.easing)) {
            if (t < 1 / 2.75) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return 7.5625 * t * t;
            }
            let shift = (t < 2 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            ;
            let bump = t - shift / 2.75;
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return t;
    }
    //@Throws(Exception.constructor)
    update(layer, next, requested, now, easing, millis) {
        let changed = !(next === this.state);
        ;
        if (changed) {
            this.duration = ((this.state.length === 0) ? 0 : millis);
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.target_ = requested;
            if (this.mode.endsWith("ButtonAnimationName")) {
                if (!(requested.length === 0) && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            if (this.mode.endsWith("ButtonColorTintTween")) {
                this.fromColor = this.color_;
                this.toColor = GDRichText.rgb(requested);
            }
            else if (!this.mode.endsWith("ButtonObjectEffects")) {
                this.from = this.value_;
                this.to = jr$pd(requested);
            }
        }
        else if (this.duration == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let elapsed = jr$lmax(0, jr$lsub(now, this.start));
        ;
        if (elapsed >= this.duration) {
            this.duration = 0;
        }
        let progress = (this.duration == 0 ? 1 : this.ease(Number(elapsed) / Number(this.duration)));
        ;
        this.value_ = this.from + (this.to - this.from) * progress;
        if (this.mode.endsWith("ButtonAngleTween")) {
            layer.gdObject.setAngle$overload2((jr$l2i(jr$d2l(Math.round(this.value_))) << 16 >> 16), layer);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.mode.endsWith("ButtonScaleTween")) {
            layer.gdObject.scaleX = jr$fround(this.value_);
            layer.gdObject.scaleY = jr$fround(this.value_);
        }
        if (this.mode.endsWith("ButtonColorTintTween")) {
            this.color_ = 0;
            for (let shift = 0; shift <= 16; shift = shift + 8 | 0) {
                let a = (this.fromColor >>> shift) & 255;
                ;
                let b = (this.toColor >>> shift) & 255;
                ;
                this.color_ = this.color_ | (jr$l2i(jr$d2l(Math.round(a + (b - a | 0) * progress))) << shift);
            }
        }
        this.rasterize(layer);
    }
    rasterize(layer) {
        if (this.source.length == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let scale = this.mode.endsWith("ButtonScaleTween");
        ;
        this.drawWidth = Math.max(1, (scale ? jr$l2i(jr$d2l(Math.round(this.width * this.value_))) : layer.gdObject.width));
        this.drawHeight = Math.max(1, (scale ? jr$l2i(jr$d2l(Math.round(this.height * this.value_))) : layer.gdObject.height));
        let count = jr$imul(this.drawWidth, this.drawHeight);
        ;
        if (this.output.length < count) {
            this.output = new Array(count).fill(0);
        }
        let grey = ("BlackAndWhite" === this.target_);
        ;
        let brightness = (this.mode.endsWith("ButtonObjectEffectTween") ? this.value_ : 1);
        ;
        let red = (this.color_ >> 16 & 255) * brightness / 255;
        ;
        let green = (this.color_ >> 8 & 255) * brightness / 255;
        ;
        let blue = (this.color_ & 255) * brightness / 255;
        ;
        for (let y = 0; y < this.drawHeight; y++) {
            let row = jr$imul((jr$div(jr$imul(y, this.height), this.drawHeight)), this.width);
            ;
            for (let x = 0; x < this.drawWidth; x++) {
                let px = this.source[row + jr$div(jr$imul(x, this.width), this.drawWidth)];
                ;
                let r = Math.min(255, jr$d2i((px >> 16 & 255) * red));
                ;
                let g = Math.min(255, jr$d2i((px >> 8 & 255) * green));
                ;
                let b = Math.min(255, jr$d2i((px & 255) * blue));
                ;
                let rgb = (grey ? ((((r * 299 + g * 587 + b * 114 | 0) / 1000 | 0)) * 0x010101 | 0) : r << 16 | g << 8 | b);
                ;
                this.output[jr$imul(y, this.drawWidth) + x] = (px & -16777216) | rgb;
            }
        }
        this.outlined = ("Outline" === this.target_);
        if (this.outlined) {
            if (this.outline.length != count) {
                this.outline = new Array(count).fill(0);
            }
            for (let i = 0; i < count; i++) {
                this.outline[i] = (this.output[i] & -16777216) | this.edge;
            }
        }
    }
    paint(graphics, x, y) {
        if (this.output.length == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        if (this.outlined) {
            for (let step = 0; step < 16; step++) {
                let dx = jr$l2i(jr$d2l(Math.round(this.thickness * Math.cos(step * Math.PI / 8))));
                ;
                let dy = jr$l2i(jr$d2l(Math.round(this.thickness * Math.sin(step * Math.PI / 8))));
                ;
                graphics.drawRGB(this.outline, 0, this.drawWidth, (x + dx | 0), (y + dy | 0), this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
}
GDButtonEffect.EMPTY = new GDButtonEffect();
