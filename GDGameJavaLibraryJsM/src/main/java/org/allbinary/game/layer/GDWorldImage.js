/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { System } from '../../../../java/lang/System.js';
import { Math } from '../../../../java/lang/Math.js';
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics
import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Source } from './Source.js';
//sameFolderImports - not GWT import - same folder const Source
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Unscaled single-frame scene images, projected around the sprite center. 
export class GDWorldImage extends Object {
    static install(loader) {
        GDWorldImage.loader = loader;
    }
    //@Throws(Exception.constructor)
    static load(resource) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDWorldImage.loader.load(resource);
        ;
    }
    static panelCoordinate(position, span, sourceSpan, start, end, tiled) {
        let first = Math.max(0, Math.min(start, Math.min(sourceSpan, span)));
        ;
        let last = Math.max(0, Math.min(end, (Math.min(sourceSpan, span) - first | 0)));
        ;
        if (position < first) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return position;
        }
        if (position >= (span - last | 0)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return sourceSpan - (span - position) | 0;
        }
        let center = sourceSpan - first - last | 0;
        ;
        if (center <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return Math.min(first, (sourceSpan - 1 | 0));
            ;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return first + ((tiled ? jr$rem((position - first) | 0, center) : jr$div(jr$imul((position - first), center), (span - first - last) | 0))) | 0;
    }
    static tint(pixel, tint) {
        if (tint == -1) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return pixel;
        }
        let alpha = ((pixel >>> 24) * (tint >>> 24) / 255 | 0);
        ;
        let red = ((pixel >> 16 & 255) * (tint >> 16 & 255) / 255 | 0);
        ;
        let green = ((pixel >> 8 & 255) * (tint >> 8 & 255) / 255 | 0);
        ;
        let blue = ((pixel & 255) * (tint & 255) / 255 | 0);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return alpha << 24 | red << 16 | green << 8 | blue;
    }
    //@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
    setFrame(pixels) {
        if (pixels.length != jr$imul(this.width, this.height)) {
            throw new IllegalArgumentException("Incorrect frame dimensions");
        }
        if (this.original.length != pixels.length) {
            this.original = new Array(pixels.length).fill(0);
        }
        System.arraycopy(pixels, 0, this.original, 0, pixels.length);
        this.suppliedFrame = true;
        this.lastAngle = -1;
    }
    constructor(...args) {
        const index = args.length === 1 && typeof args[0] === 'string' ? 0 : args.length === 1 && args[0] instanceof Image ? 1 : args.length === 1 && (args[0] == null || typeof args[0] === 'string') ? 0 : args.length === 1 && (args[0] == null || args[0] instanceof Image) ? 1 : args.length === 1 ? 0 : -1;
        super();
        this.original = [];
        this.suppliedFrame = false;
        this.rotated = [];
        this.lastWidth = 0;
        this.lastHeight = 0;
        this.lastAngle = -1;
        this.panelPixels = [];
        this.panelWidth = 0;
        this.panelHeight = 0;
        this.panelBorders = [];
        this.tiledPanel = false;
        this.lastAlpha = 255;
        this.translucent = [];
        this.repeated = [];
        this.lastTint = -1;
        if (index === 0) {
            this.constructor$GDWorldImage$0(args[0]);
        }
        else if (index === 1) {
            this.constructor$GDWorldImage$1(args[0]);
        }
    }
    constructor$GDWorldImage$0(resource) {
        this.source = GDWorldImage.load(resource);
        this.width = this.source.getWidth();
        this.height = this.source.getHeight();
    }
    getSource() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.source;
    }
    constructor$GDWorldImage$1(image) {
        this.source = image;
        this.width = image.getWidth();
        this.height = image.getHeight();
    }
    filter(type, amount, color) {
        let pixels = new Array(jr$imul(this.width, this.height)).fill(0);
        ;
        let result = new Array(pixels.length).fill(0);
        ;
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height);
        let size = Math.max(1, Math.min(amount, Math.max(this.width, this.height)));
        ;
        let pixelate = (type === "Pixelate");
        ;
        for (let y = 0; y < this.height; y++) {
            for (let x = 0; x < this.width; x++) {
                let index = jr$imul(y, this.width) + x | 0;
                ;
                if (pixelate) {
                    let sx = Math.min((this.width - 1 | 0), (jr$imul(jr$div(x, size), size) + (size / 2 | 0) | 0));
                    ;
                    let sy = Math.min((this.height - 1 | 0), (jr$imul(jr$div(y, size), size) + (size / 2 | 0) | 0));
                    ;
                    result[index] = pixels[jr$imul(sy, this.width) + sx];
                }
                else {
                    result[index] = pixels[index];
                    if ((pixels[index] >>> 24) > 0) {
                        continue;
                    }
                    for (let row = Math.max(0, (y - size | 0)); row <= Math.min((this.height - 1 | 0), (y + size | 0)); row = row + 1 | 0) {
                        for (let col = Math.max(0, (x - size | 0)); col <= Math.min((this.width - 1 | 0), (x + size | 0)); col = col + 1 | 0) {
                            if ((jr$imul((col - x), (col - x)) + jr$imul((row - y), (row - y)) | 0) <= jr$imul(size, size) && (pixels[jr$imul(row, this.width) + col] >>> 24) > 0) {
                                result[index] = color;
                                break;
                            }
                        }
                        if (result[index] == color) {
                            break;
                        }
                    }
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return new GDWorldImage(Image.createRGBImage(result, this.width, this.height, true));
    }
    panel(graphics, x, y, w, h, borders, tiled) {
        if (w <= 0 || h <= 0 || jr$lmul(w, h) > 4194304) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders != borders || this.tiledPanel != tiled) {
            if (this.original.length == 0) {
                this.original = new Array(jr$imul(this.width, this.height)).fill(0);
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
            }
            if (this.panelPixels.length != jr$imul(w, h)) {
                this.panelPixels = new Array(jr$imul(w, h)).fill(0);
            }
            for (let row = 0; row < h; row++) {
                let sy = GDWorldImage.panelCoordinate(row, h, this.height, borders[1], borders[3], tiled);
                ;
                for (let col = 0; col < w; col++) {
                    let sx = GDWorldImage.panelCoordinate(col, w, this.width, borders[0], borders[2], tiled);
                    ;
                    this.panelPixels[jr$imul(row, w) + col] = this.original[jr$imul(sy, this.width) + sx];
                }
            }
            this.panelWidth = w;
            this.panelHeight = h;
            this.panelBorders = borders;
            this.tiledPanel = tiled;
        }
        graphics.drawRGB(this.panelPixels, 0, w, x, y, w, h, true);
    }
    tileImage(opacity) {
        if (opacity >= 255) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            let tinted = new Array(jr$imul(this.width, this.height)).fill(0);
            ;
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height);
            for (let i = 0; i < tinted.length; i++) {
                let alpha = (((tinted[i] >>> 24) * opacity | 0) / 255 | 0);
                ;
                tinted[i] = (tinted[i] & 0xffffff) | (alpha << 24);
            }
            this.translucent = [
                Image.createRGBImage(tinted, this.width, this.height, true)
            ];
            this.lastAlpha = opacity;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.translucent[0];
    }
    repeatedTile() {
        if (this.repeated.length == 0) {
            let width = jr$imul(jr$div(256, this.width), this.width);
            ;
            let height = jr$imul(jr$div(256, this.height), this.height);
            ;
            let sourcePixels = new Array(jr$imul(this.width, this.height)).fill(0);
            ;
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height);
            let pixels = new Array(jr$imul(width, height)).fill(0);
            ;
            for (let y = 0; y < height; y++) {
                for (let x = 0; x < width; x = x + this.width | 0) {
                    System.arraycopy(sourcePixels, jr$imul((jr$rem(y, this.height)), this.width), pixels, (jr$imul(y, width) + x | 0), this.width);
                }
            }
            this.repeated = [
                Image.createRGBImage(pixels, width, height, true)
            ];
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.repeated[0];
    }
    tile(graphics, x, y, w, h, offsetX, offsetY, opacity) {
        if (opacity <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let repeat = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && jr$lmul(w, h) > jr$lmul(256, 256);
        ;
        let tile = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity)));
        ;
        let tileWidth = tile.getWidth();
        ;
        let tileHeight = tile.getHeight();
        ;
        let left = Math.max(x, graphics.getClipX());
        ;
        let top = Math.max(y, graphics.getClipY());
        ;
        let right = Math.min((x + w | 0), (graphics.getClipX() + graphics.getClipWidth() | 0));
        ;
        let bottom = Math.min((y + h | 0), (graphics.getClipY() + graphics.getClipHeight() | 0));
        ;
        for (let row = top; row < bottom;) {
            let sy = Math.floorMod((row - y + offsetY | 0), tileHeight);
            ;
            let rows = Math.min((tileHeight - sy | 0), (bottom - row | 0));
            ;
            for (let col = left; col < right;) {
                let sx = Math.floorMod((col - x + offsetX | 0), tileWidth);
                ;
                let columns = Math.min((tileWidth - sx | 0), (right - col | 0));
                ;
                if (this.suppliedFrame) {
                    graphics.drawRGB(this.original, (jr$imul(sy, tileWidth) + sx | 0), tileWidth, col, row, columns, rows, true);
                }
                else {
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP);
                }
                col = col + columns | 0;
            }
            row = row + rows | 0;
        }
    }
    region(graphics, x, y, maskX, maskY, maskWidth, maskHeight) {
        let left = Math.max(x, maskX);
        ;
        let top = Math.max(y, maskY);
        ;
        let right = Math.min((x + this.width | 0), (maskX + maskWidth | 0));
        ;
        let bottom = Math.min((y + this.height | 0), (maskY + maskHeight | 0));
        ;
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source, (left - x | 0), (top - y | 0), (right - left | 0), (bottom - top | 0), 0, left, top, Graphics.LEFT | Graphics.TOP);
        }
    }
    draw(...args) {
        if (args.length === 7 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number' && typeof args[6] === 'number')
            return this.draw$overload2(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
        if (args.length === 6 && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number')
            return this.draw$overload1(args[0], args[1], args[2], args[3], args[4], args[5]);
        throw new TypeError('No matching overload: draw');
    }
    draw$overload1(graphics, x, y, angle, w, h) {
        this.draw$overload2(graphics, x, y, angle, w, h, -1);
    }
    //@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
    draw$overload2(graphics, x, y, angle, w, h, tint) {
        if (w <= 0 || h <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let heading = Math.floorMod(angle, 360);
        ;
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == -1) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.suppliedFrame && ((tint == -1 && heading == 0 && w == this.width && h == this.height) || jr$lmul(w, h) > 1048576)) {
            let left = Math.max(x, graphics.getClipX());
            ;
            let top = Math.max(y, graphics.getClipY());
            ;
            let right = Math.min((x + this.width | 0), (graphics.getClipX() + graphics.getClipWidth() | 0));
            ;
            let bottom = Math.min((y + this.height | 0), (graphics.getClipY() + graphics.getClipHeight() | 0));
            ;
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source, (left - x | 0), (top - y | 0), (right - left | 0), (bottom - top | 0), 0, left, top, Graphics.LEFT | Graphics.TOP);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let columns = (heading == 0 ? w : jr$d2i(Math.ceil(Math.hypot(w, h))));
        ;
        let rows = (heading == 0 ? h : columns);
        ;
        let drawX = x + ((w - columns | 0) / 2 | 0) | 0;
        ;
        let drawY = y + ((h - rows | 0) / 2 | 0) | 0;
        ;
        if ((drawX + columns | 0) <= graphics.getClipX() || (drawY + rows | 0) <= graphics.getClipY() || drawX >= (graphics.getClipX() + graphics.getClipWidth() | 0) || drawY >= (graphics.getClipY() + graphics.getClipHeight() | 0)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.original.length == 0) {
            this.original = new Array(jr$imul(this.width, this.height)).fill(0);
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height);
        }
        if (this.rotated.length != jr$imul(columns, rows)) {
            this.rotated = new Array(jr$imul(columns, rows)).fill(0);
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            let cos = Math.cos(Math.toRadians(heading));
            ;
            let sin = Math.sin(Math.toRadians(heading));
            ;
            for (let row = 0; row < rows; row++) {
                let dy = row + 0.5 - rows * 0.5;
                ;
                for (let col = 0; col < columns; col++) {
                    let dx = col + 0.5 - columns * 0.5;
                    ;
                    let sx = jr$d2i(Math.floor(this.width * 0.5 + (cos * dx + sin * dy) * this.width / w));
                    ;
                    let sy = jr$d2i(Math.floor(this.height * 0.5 + (-sin * dx + cos * dy) * this.height / h));
                    ;
                    this.rotated[jr$imul(row, columns) + col] = (sx < 0 || sy < 0 || sx >= this.width || sy >= this.height ? 0 : GDWorldImage.tint(this.original[jr$imul(sy, this.width) + sx], tint));
                }
            }
            this.lastWidth = w;
            this.lastHeight = h;
            this.lastAngle = heading;
            this.lastTint = tint;
        }
        graphics.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true);
    }
}
//inner= member=true isStatic=static
GDWorldImage.Source = class Source extends Object {
    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
    //@Throws(Exception.constructor)
    load(resource) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Image.createImage("/" + resource);
        ;
    }
};
GDWorldImage.loader = new GDWorldImage.Source();
