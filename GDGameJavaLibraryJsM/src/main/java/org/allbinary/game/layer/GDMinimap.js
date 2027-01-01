/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Graphics
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDGameLayer
import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Projects live layer positions into a fixed map or a player-relative radar. 
export class GDMinimap extends Object {
    constructor() {
        super(...arguments);
        this.dots = new ArrayList();
        this.pixels = [];
        this.used = 0;
        this.count = 0;
        this.width = 0;
        this.height = 0;
        this.shiftX = 0;
        this.shiftY = 0;
        this.follow = false;
        this.round = false;
        this.rotate = false;
        this.sweep = 0.0;
        this.speed = 0.0;
        this.focusX = 0.0;
        this.focusY = 0.0;
        this.angle = 0.0;
        this.radiusX = 0.0;
        this.radiusY = 0.0;
        this.scaleX = 0.0;
        this.scaleY = 0.0;
    }
    begin(map, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) {
        this.used = 0;
        this.width = map.gdObject.width;
        this.height = map.gdObject.height;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = (this.sweep + Number(elapsed) * speed * 0.001) % 360;
        this.focusX = left + areaWidth / 2;
        this.focusY = top + areaHeight / 2;
        this.angle = 0;
        this.radiusX = Math.max(1, this.width / 2.0 - padding);
        this.radiusY = Math.max(1, this.height / 2.0 - padding);
        this.scaleX = this.radiusX / Math.max(1, (follow ? range : areaWidth / 2));
        this.scaleY = this.radiusY / Math.max(1, (follow ? range : areaHeight / 2));
    }
    focus(candidates) {
        if (!this.follow || candidates.size() == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let target = candidates.get(0);
        ;
        this.focusX = target.gdObject.CenterX() + this.shiftX - target.viewOriginX | 0;
        this.focusY = target.gdObject.CenterY() + this.shiftY - target.viewOriginY | 0;
        if (this.rotate) {
            this.angle = -target.gdObject.Angle$overload2();
        }
    }
    //@Throws(Exception.constructor)
    mark(layers, color, shape, size, edge, rotateMarker) {
        let rgb = GDRichText.rgb(color);
        ;
        let cos = Math.cos(Math.toRadians(this.angle));
        ;
        let sin = Math.sin(Math.toRadians(this.angle));
        ;
        for (let i = 0; i < layers.size(); i++) {
            let layer = layers.get(i);
            ;
            if (layer.isDestroyed()) {
                continue;
            }
            let dx = (layer.gdObject.CenterX() + this.shiftX - layer.viewOriginX | 0) - this.focusX;
            ;
            let dy = (layer.gdObject.CenterY() + this.shiftY - layer.viewOriginY | 0) - this.focusY;
            ;
            let x = (dx * cos - dy * sin) * this.scaleX;
            ;
            let y = (dy * cos + dx * sin) * this.scaleY;
            ;
            let distance = (this.round ? Math.hypot(x / this.radiusX, y / this.radiusY) : Math.max(Math.abs(x / this.radiusX), Math.abs(y / this.radiusY)));
            ;
            if (distance > 1) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (this.used == this.dots.length) {
                this.dots.add(new Array(6).fill(0));
            }
            let dot = this.dots.get(((this.used = this.used + 1 | 0) - 1 | 0));
            ;
            dot[0] = jr$l2i(jr$d2l(Math.round(x)));
            dot[1] = jr$l2i(jr$d2l(Math.round(y)));
            dot[2] = rgb;
            dot[3] = Math.max(1, jr$l2i(jr$d2l(Math.round(size / 2))));
            dot[4] = (("Square" === shape) ? 4 : (("Triangle" === shape) ? 3 : (("Star" === shape) ? 10 : (("Diamond" === shape) ? 8 : 0))));
            dot[5] = jr$d2i(this.angle) + ((rotateMarker ? layer.gdObject.Angle$overload2() : 0)) | 0;
        }
    }
    finish() {
        this.count = this.used;
    }
    line(x1, y1, x2, y2, rgb) {
        let length = Math.max(1, Math.max((Math.abs((x2 - x1 | 0)) | 0), (Math.abs((y2 - y1 | 0)) | 0)));
        ;
        for (let i = 0; i <= length; i = i + 1 | 0) {
            let x = x1 + Math.round(jr$fround(jr$fround(jr$fround((x2 - x1) | 0) * jr$fround(i)) / jr$fround(length))) | 0;
            ;
            let y = y1 + Math.round(jr$fround(jr$fround(jr$fround((y2 - y1) | 0) * jr$fround(i)) / jr$fround(length))) | 0;
            ;
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                this.pixels[jr$imul(y, this.width) + x] = -16777216 | rgb;
            }
        }
    }
    paint(graphics, left, top) {
        if (this.width <= 0 || this.height <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.pixels.length != jr$imul(this.width, this.height)) {
            this.pixels = new Array(jr$imul(this.width, this.height)).fill(0);
        }
        else {
            Arrays.fill(this.pixels, 0);
        }
        let cx = (this.width / 2 | 0);
        ;
        let cy = (this.height / 2 | 0);
        ;
        if (this.speed != 0) {
            this.line(cx, cy, (cx + jr$d2i(this.radiusX * Math.cos(Math.toRadians(this.sweep))) | 0), (cy + jr$d2i(this.radiusY * Math.sin(Math.toRadians(this.sweep))) | 0), 0x55bb99);
        }
        for (let i = 0; i < this.count; i++) {
            let dot = this.dots.get(i);
            ;
            let x = cx + dot[0] | 0;
            ;
            let y = cy + dot[1] | 0;
            ;
            let r = dot[3];
            ;
            if (dot[4] == 0 || dot[4] == 4) {
                for (let row = -r | 0; row <= r; row = row + 1 | 0) {
                    let extent = (dot[4] == 4 ? r : jr$d2i(Math.sqrt((jr$imul(r, r) - jr$imul(row, row) | 0))));
                    ;
                    this.line((x - extent | 0), (y + row | 0), (x + extent | 0), (y + row | 0), dot[2]);
                }
            }
            else {
                let sides = (dot[4] == 8 ? 4 : dot[4]);
                ;
                let previousX = x;
                ;
                let previousY = y;
                ;
                for (let point = 0; point <= sides; point = point + 1 | 0) {
                    let angle = Math.toRadians(dot[5] + point * 360.0 / sides);
                    ;
                    let radius = (sides == 10 && point % 2 == 1 ? (r / 2 | 0) : r);
                    ;
                    let nextX = x + jr$l2i(jr$d2l(Math.round(radius * Math.cos(angle)))) | 0;
                    ;
                    let nextY = y + jr$l2i(jr$d2l(Math.round(radius * Math.sin(angle)))) | 0;
                    ;
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    }
}
GDMinimap.NONE = new GDMinimap();
