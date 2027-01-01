/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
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
// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
export class GDBitmapText extends Object {
    buttonOutline(thickness, color) {
        if (this == GDBitmapText.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let edge = (thickness > 0 && !(color.length === 0) ? GDRichText.rgb(color) : 0);
        ;
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }
    constructor(...args) {
        super();
        this.glyphs = new HashMap();
        this.lineHeight = 0;
        this.wrap = 0;
        this.atlasWidth = 0;
        this.scale = 0.0;
        this.atlas = [];
        this.pixels = [];
        this.mask = [];
        this.width_ = 0;
        this.height_ = 0;
        this.tint_ = 0;
        this.text_ = "";
        this.recolor = true;
        this.outlined = "";
        this.buttonThickness = 0;
        this.buttonColor = 0;
        this.buttonPixels = [];
        if (args.length === 0) {
            this.constructor$GDBitmapText$0();
        }
        else if (args.length === 6) {
            this.constructor$GDBitmapText$1(args[0], args[1], args[2], args[3], args[4], args[5]);
        }
    }
    constructor$GDBitmapText$0() {
    }
    constructor$GDBitmapText$1(asset, metrics, scale, wrap, tint, initial) {
        let image = GDWorldImage.load(asset);
        ;
        this.atlasWidth = image.getWidth();
        this.atlas = new Array(jr$imul(this.atlasWidth, image.getHeight())).fill(0);
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
        this.scale = scale;
        this.wrap = wrap;
        this.tint_ = tint;
        let fields = jr$split(metrics, ",");
        ;
        this.lineHeight = Integer.parseInt(fields[0]);
        for (let i = 1; (i + 7 | 0) < fields.length; i = i + 8 | 0) {
            let glyph = new Array(7).fill(0);
            ;
            for (let k = 0; k < 7; k++) {
                glyph[k] = Integer.parseInt(fields[i + k + 1]);
            }
            this.glyphs.put(Integer.parseInt(fields[i]), glyph);
        }
        let value = new StringBuilder();
        ;
        if (!(initial.length === 0)) {
            for (const code of jr$split(initial, ",")) {
                value.append(String.fromCharCode(Integer.parseInt(code)));
            }
        }
        this.setText(value.toString());
    }
    text() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.text_;
    }
    tint() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.tint_;
    }
    width() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.width_;
    }
    height() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.height_;
    }
    setTint(color) {
        if (this != GDBitmapText.EMPTY && this.tint_ != color) {
            this.tint_ = color;
            this.recolor = true;
        }
    }
    wordWidth(start) {
        let length = 0;
        ;
        for (let i = start; i < this.text_.length && !/[\t-\r\x1c-\x20\u1680\u2000-\u2006\u2008-\u200a\u2028\u2029\u205f\u3000]/.test(this.text_[i]); i = i + 1 | 0) {
            let glyph = this.glyphs.get(this.text_[i].charCodeAt(0));
            ;
            if (glyph !=
                null) {
                length = length + glyph[6] | 0;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return length;
    }
    colorGlyphs(symbols, rgb) {
        this.outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "");
        for (let i = 0; i < symbols.length; i++) {
            let glyph = this.glyphs.get(symbols[i].charCodeAt(0));
            ;
            if (glyph ==
                null) {
                continue;
            }
            for (let y = 0; y < glyph[3]; y++) {
                let start = jr$imul((glyph[1] + y), this.atlasWidth) + glyph[0] | 0;
                ;
                for (let x = 0; x < glyph[2]; x++) {
                    this.atlas[start + x] = (this.atlas[start + x] & -16777216) | (rgb & 0xffffff);
                }
            }
        }
    }
    setText(value) {
        if (this == GDBitmapText.EMPTY || (this.text_ === value)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.text_ = value;
        let maxWidth = 0;
        ;
        for (let pass = 0; pass < 2; pass++) {
            let x = 0;
            ;
            let y = 0;
            ;
            for (let i = 0; i < value.length; i++) {
                let letter = value[i];
                ;
                if (letter == '\n') {
                    x = 0;
                    y = y + this.lineHeight | 0;
                    continue;
                }
                let glyph = this.glyphs.get(letter.charCodeAt(0));
                ;
                if (glyph ==
                    null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && /[\t-\r\x1c-\x20\u1680\u2000-\u2006\u2008-\u200a\u2028\u2029\u205f\u3000]/.test(value[(i - 1 | 0)]) && (x + this.wordWidth(i) | 0) * this.scale > this.wrap) {
                    x = 0;
                    y = y + this.lineHeight | 0;
                }
                if (pass == 1) {
                    if (this.outlined.indexOf(letter) >= 0) {
                        this.outline(glyph, (x + glyph[4] | 0), (y + glyph[5] | 0));
                    }
                    this.drawGlyph(glyph, (x + glyph[4] | 0), (y + glyph[5] | 0));
                }
                maxWidth = Math.max(maxWidth, (x + glyph[4] + glyph[2] | 0));
                x = x + glyph[6] | 0;
            }
            if (pass == 0) {
                this.width_ = Math.max(1, jr$d2i(Math.ceil(maxWidth * this.scale)));
                this.height_ = Math.max(1, jr$d2i(Math.ceil((y + this.lineHeight | 0) * this.scale)));
                this.mask = new Array(jr$imul(this.width_, this.height_)).fill(0);
                this.pixels = new Array(this.mask.length).fill(0);
            }
        }
        this.recolor = true;
    }
    drawGlyph(glyph, dx, dy) {
        let left = jr$l2i(jr$d2l(Math.round(dx * this.scale)));
        ;
        let top = jr$l2i(jr$d2l(Math.round(dy * this.scale)));
        ;
        for (let y = 0; y < glyph[3] * this.scale && (top + y | 0) < this.height_; y = y + 1 | 0) {
            if ((top + y | 0) < 0) {
                continue;
            }
            for (let x = 0; x < glyph[2] * this.scale && (left + x | 0) < this.width_; x = x + 1 | 0) {
                if ((left + x | 0) < 0) {
                    continue;
                }
                let pixel = this.atlas[jr$imul((glyph[1] + jr$d2i(y / this.scale)), this.atlasWidth) + glyph[0] + jr$d2i(x / this.scale)];
                ;
                if ((pixel >>> 24) != 0) {
                    this.mask[jr$imul((top + y), this.width_) + left + x] = pixel;
                }
            }
        }
    }
    outline(glyph, dx, dy) {
        let left = jr$d2i(dx * this.scale);
        ;
        let top = jr$d2i(dy * this.scale);
        ;
        for (let y = 0; y < glyph[3] * this.scale; y++) {
            for (let x = 0; x < glyph[2] * this.scale; x++) {
                let pixel = this.atlas[jr$imul((glyph[1] + jr$d2i(y / this.scale)), this.atlasWidth) + glyph[0] + jr$d2i(x / this.scale)];
                ;
                if ((pixel >>> 24) < 128) {
                    continue;
                }
                for (let row = Math.max(0, (top + y - 1 | 0)); row <= Math.min((this.height_ - 1 | 0), (top + y + 1 | 0)); row = row + 1 | 0) {
                    for (let col = Math.max(0, (left + x - 1 | 0)); col <= Math.min((this.width_ - 1 | 0), (left + x + 1 | 0)); col = col + 1 | 0) {
                        let index = jr$imul(row, this.width_) + col | 0;
                        ;
                        if (this.mask[index] == 0) {
                            this.mask[index] = -14671840;
                        }
                    }
                }
            }
        }
    }
    paint(graphics, x, y) {
        if (this.pixels.length == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels.length != this.mask.length) {
                this.buttonPixels = new Array(this.mask.length).fill(0);
            }
            for (let i = 0; i < this.mask.length; i++) {
                let pixel = this.mask[i];
                ;
                if (this.buttonThickness > 0) {
                    this.buttonPixels[i] = (pixel & -16777216) | (this.buttonColor & 0xffffff);
                }
                let red = (((pixel >>> 16) & 255) * ((this.tint_ >>> 16) & 255) / 255 | 0);
                ;
                let green = (((pixel >>> 8) & 255) * ((this.tint_ >>> 8) & 255) / 255 | 0);
                ;
                let blue = ((pixel & 255) * (this.tint_ & 255) / 255 | 0);
                ;
                this.pixels[i] = (pixel & -16777216) | (red << 16) | (green << 8) | blue;
            }
            this.recolor = false;
        }
        if (this.buttonThickness > 0) {
            for (let step = 0; step < 16; step++) {
                let dx = jr$l2i(jr$d2l(Math.round(this.buttonThickness * Math.cos(step * Math.PI / 8))));
                ;
                let dy = jr$l2i(jr$d2l(Math.round(this.buttonThickness * Math.sin(step * Math.PI / 8))));
                ;
                graphics.drawRGB(this.buttonPixels, 0, this.width_, (x + dx | 0), (y + dy | 0), this.width_, this.height_, true);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width_, x, y, this.width_, this.height_, true);
    }
}
GDBitmapText.EMPTY = new GDBitmapText();
