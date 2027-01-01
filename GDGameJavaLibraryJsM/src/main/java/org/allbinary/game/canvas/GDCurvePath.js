/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const GDGameLayer
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Track } from './Track.js';
//sameFolderImports - not GWT import - same folder const Track
//import { Motion } from './Motion.js';
//sameFolderImports - not GWT import - same folder const Motion
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$nfe(a) { const e = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null() { throw new TypeError('null'); }
function jr$pd(a) { if (a === null || a === undefined)
    jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m)
    return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
export class GDCurvePath extends Object {
    constructor() {
        super(...arguments);
        this.paths = new HashMap();
        this.motions = new WeakHashMap();
    }
    create(name, svg) {
        let track = new GDCurvePath.Track();
        ;
        track.parse(svg);
        this.paths.put(name, track);
    }
    endpoint(name, horizontal) {
        if (!this.paths.containsKey(name)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let track = this.paths.get(name);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (horizontal ? track.x : track.y);
    }
    scale(name, x, y) {
        let result = new GDCurvePath.Track();
        ;
        for (const point of this.paths.get(name).points) {
            result.add(x * point[0], y * point[1]);
        }
        this.paths.put(name, result);
    }
    assign(owner, name, repeat) {
        this.motions.put(owner, new GDCurvePath.Motion(this.paths.get(name), owner, repeat));
    }
    position(owner, offset) {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner).offset = offset;
        }
    }
    accelerate(owner, target, amount) {
        if (!this.motions.containsKey(owner)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let motion = this.motions.get(owner);
        ;
        motion.target = target;
        motion.acceleration = Math.abs(amount);
    }
    speed(owner) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.motions.containsKey(owner) ? this.motions.get(owner).speed : 0);
    }
    angle(owner) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.motions.containsKey(owner) ? this.motions.get(owner).angle : 0);
    }
    //@Throws(Exception.constructor)
    step(layer, delta) {
        if (!this.motions.containsKey(layer)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let motion = this.motions.get(layer);
        ;
        let change = motion.acceleration * Number(delta) / 1000.0;
        ;
        motion.speed += Math.max(-change, Math.min(change, motion.target - motion.speed));
        let track = motion.track;
        ;
        motion.offset += motion.speed * Number(delta) / 1000.0;
        if (motion.repeat) {
            motion.offset -= Math.floor(motion.offset / track.length) * track.length;
        }
        else {
            motion.offset = Math.max(0, Math.min(track.length, motion.offset));
        }
        let high = track.points.length - 1 | 0;
        ;
        let low = 0;
        ;
        while ((high - low | 0) > 1) {
            let middle = ((high + low | 0) / 2 | 0);
            ;
            if (track.points.get(middle)[2] < motion.offset) {
                low = middle;
            }
            else {
                high = middle;
            }
        }
        let a = track.points.get(low);
        ;
        let b = track.points.get(high);
        ;
        let t = (motion.offset - a[2]) / Math.max(0.000001, b[2] - a[2]);
        ;
        motion.angle = Math.toDegrees(Math.atan2(b[1] - a[1], b[0] - a[0])) + ((motion.speed < 0 ? 180 : 0));
        if (motion.angle < 0) {
            motion.angle += 360;
        }
        layer.gdObject.setX$overload2(jr$l2i(jr$d2l(Math.round(motion.x + a[0] + (b[0] - a[0]) * t))));
        layer.gdObject.setY$overload2(jr$l2i(jr$d2l(Math.round(motion.y + a[1] + (b[1] - a[1]) * t))));
        layer.updatePosition();
    }
}
//inner= member=true isStatic=static
GDCurvePath.Track = class Track extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.points = new ArrayList();
        this.length = 0.0;
        this.x = 0.0;
        this.y = 0.0;
        this.cx = 0.0;
        this.cy = 0.0;
    }
    add(x, y) {
        if (!this.points.isEmpty()) {
            this.length += Math.hypot(x - this.x, y - this.y);
        }
        this.x = x;
        this.y = y;
        this.points.add([x, y, this.length]);
    }
    cubic(a, b, c, d, e, f) {
        let startX = this.x;
        ;
        let startY = this.y;
        ;
        for (let i = 1; i <= 48; i++) {
            let t = i / 48.0;
            ;
            let u = 1 - t;
            ;
            this.add(u * u * u * startX + 3 * u * u * t * a + 3 * u * t * t * c + t * t * t * e, u * u * u * startY + 3 * u * u * t * b + 3 * u * t * t * d + t * t * t * f);
        }
        this.cx = c;
        this.cy = d;
    }
    parse(svg) {
        let index = 0;
        ;
        let mode = 'M';
        ;
        let values = new Array(6).fill(0);
        ;
        let count = 0;
        ;
        while (index < svg.length) {
            let first = svg[index];
            ;
            if (/[\t-\r\x1c-\x20\u1680\u2000-\u2006\u2008-\u200a\u2028\u2029\u205f\u3000]/.test(first) || first == ',') {
                index = index + 1 | 0;
                continue;
            }
            if (/\p{L}/u.test(first)) {
                mode = first;
                index = index + 1 | 0;
                if (mode == 'z' || mode == 'Z') {
                    this.add(this.points.get(0)[0], this.points.get(0)[1]);
                }
                continue;
            }
            let start = index;
            ;
            if (first == '-' || first == '+') {
                index = index + 1 | 0;
            }
            while (index < svg.length && /\p{Nd}/u.test(svg[index])) {
                index = index + 1 | 0;
            }
            if (index < svg.length && svg[index] == '.') {
                index = index + 1 | 0;
                while (index < svg.length && /\p{Nd}/u.test(svg[index])) {
                    index = index + 1 | 0;
                }
            }
            let base = (/\p{Ll}/u.test(mode) ? ((count % 2 == 0 ? this.x : this.y)) : 0);
            ;
            values[count++] = base + jr$pd(svg.substring(start, index));
            switch ((mode).toUpperCase()) {
                case 'M':
                case 'L': {
                    if (count == 2) {
                        this.add(values[0], values[1]);
                        count = 0;
                    }
                    break;
                }
                case 'C': {
                    if (count == 6) {
                        this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                        count = 0;
                    }
                    break;
                }
                case 'S': {
                    if (count == 4) {
                        this.cubic(2 * this.x - this.cx, 2 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                        count = 0;
                    }
                    break;
                }
                default: {
                    throw new IllegalArgumentException("Unsupported SVG command " + mode);
                }
            }
        }
        if (count != 0 || this.length == 0) {
            throw new IllegalArgumentException("Incomplete SVG path");
        }
    }
};
//inner= member=true isStatic=static
GDCurvePath.Motion = class Motion extends Object {
    constructor(track, layer, repeat) {
        super();
        this.speed = 0.0;
        this.target = 0.0;
        this.acceleration = 0.0;
        this.offset = 0.0;
        this.angle = 0.0;
        this.track = track;
        this.x = layer.getXP() - track.points.get(0)[0];
        this.y = layer.getYP() - track.points.get(0)[1];
        this.repeat = repeat;
    }
};
